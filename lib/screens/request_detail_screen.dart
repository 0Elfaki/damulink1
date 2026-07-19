import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../constants/colors.dart';
import '../models/blood_request.dart';
import '../services/blood_request_repository.dart';
import '../services/supabase_service.dart';

class RequestDetailScreen extends StatefulWidget {
  const RequestDetailScreen({super.key});

  @override
  State<RequestDetailScreen> createState() => _RequestDetailScreenState();
}

class _RequestDetailScreenState extends State<RequestDetailScreen> {
  final _repository = BloodRequestRepository();
  BloodRequest? _request;
  List<RequestResponse> _responses = [];
  RequestResponse? _myResponse;
  bool _isLoading = true;
  bool _isActing = false;
  String? _requestId;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_requestId == null) {
      final args = ModalRoute.of(context)?.settings.arguments as Map?;
      _requestId = args?['requestId'] as String?;
      if (_requestId != null) _load();
    }
  }

  Future<void> _load() async {
    if (_requestId == null) return;
    setState(() => _isLoading = true);
    final results = await Future.wait([
      _repository.getRequestById(_requestId!),
      _repository.getResponsesForRequest(_requestId!),
      _repository.getMyResponseForRequest(_requestId!),
    ]);
    if (mounted) {
      setState(() {
        _request = results[0] as BloodRequest?;
        _responses = results[1] as List<RequestResponse>;
        _myResponse = results[2] as RequestResponse?;
        _isLoading = false;
      });
    }
  }

  bool get _isRequester =>
      _request != null && _request!.requesterId == SupabaseService.currentUser?.id;

  Future<void> _offerToDonate() async {
    if (_requestId == null) return;
    setState(() => _isActing = true);
    try {
      await _repository.offerToDonate(_requestId!);
      await _load();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("You've offered to donate. The requester has been notified!")),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Something went wrong. Please try again.')),
        );
      }
    } finally {
      if (mounted) setState(() => _isActing = false);
    }
  }

  Future<void> _acceptDonor(RequestResponse response) async {
    setState(() => _isActing = true);
    try {
      await _repository.acceptResponse(response.id);
      await _repository.markFulfilled(_requestId!);
      await _load();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Something went wrong. Please try again.')),
        );
      }
    } finally {
      if (mounted) setState(() => _isActing = false);
    }
  }

  Color _urgencyColor(String level) {
    switch (level) {
      case 'Emergency':
        return AppColors.critical;
      case 'Urgent':
        return AppColors.warning;
      default:
        return AppColors.success;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Request Details',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
        centerTitle: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: AppColors.primary))
          : _request == null
              ? const Center(child: Text('Request not found.', style: TextStyle(color: AppColors.textSecondary)))
              : RefreshIndicator(
                  onRefresh: _load,
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            gradient: AppColors.heroGradient,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    _request!.urgency == 'Emergency' ? Icons.warning_amber_rounded : Icons.bloodtype,
                                    color: AppColors.white,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    _request!.urgency.toUpperCase(),
                                    style: const TextStyle(color: AppColors.white, fontWeight: FontWeight.bold, fontSize: 14),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Text(
                                '${_request!.bloodType} blood needed'
                                '${_request!.hospital.isNotEmpty ? ' at ${_request!.hospital}' : ''}',
                                style: const TextStyle(color: AppColors.white, fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                              if (_request!.notes.isNotEmpty) ...[
                                const SizedBox(height: 8),
                                Text(_request!.notes, style: const TextStyle(color: AppColors.white, fontSize: 13)),
                              ],
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  _buildStat('${_request!.unitsNeeded}', 'Units'),
                                  const SizedBox(width: 16),
                                  _buildStat(_request!.status == 'open' ? 'Open' : 'Fulfilled', 'Status'),
                                  const SizedBox(width: 16),
                                  _buildStat(DateFormat.MMMd().format(_request!.createdAt), 'Posted'),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        if (!_isRequester && _request!.status == 'open') ...[
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: (_isActing || _myResponse != null) ? null : _offerToDonate,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              child: Text(
                                _myResponse != null
                                    ? (_myResponse!.status == 'accepted' ? "YOU'VE BEEN ACCEPTED!" : "OFFER SENT — WAITING")
                                    : 'I CAN DONATE',
                                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.white),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                        ],
                        Text(
                          _isRequester ? 'Donors who offered to help' : 'Other donors who offered',
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                        ),
                        const SizedBox(height: 12),
                        if (_responses.isEmpty)
                          const Text('No responses yet.', style: TextStyle(color: AppColors.textSecondary))
                        else
                          ..._responses.map((response) => _buildResponseCard(response)),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
    );
  }

  Widget _buildStat(String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(color: AppColors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(8)),
        child: Column(
          children: [
            Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.white)),
            Text(label, style: const TextStyle(fontSize: 11, color: AppColors.white)),
          ],
        ),
      ),
    );
  }

  Widget _buildResponseCard(RequestResponse response) {
    final isAccepted = response.status == 'accepted';
    return Container(
      padding: const EdgeInsets.all(14),
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: isAccepted ? Border.all(color: AppColors.success, width: 2) : null,
        boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 4, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(color: AppColors.lightPink, shape: BoxShape.circle),
            child: Center(
              child: Text(
                (response.donorName?.isNotEmpty == true ? response.donorName![0] : '?').toUpperCase(),
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primary),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  response.donorName ?? 'A donor',
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                ),
                Text(
                  isAccepted ? 'Accepted' : 'Offered to help',
                  style: TextStyle(fontSize: 12, color: isAccepted ? AppColors.success : AppColors.textSecondary),
                ),
              ],
            ),
          ),
          if (_isRequester && !isAccepted && _request!.status == 'open')
            ElevatedButton(
              onPressed: _isActing ? null : () => _acceptDonor(response),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text('ACCEPT', style: TextStyle(fontSize: 11, color: AppColors.white, fontWeight: FontWeight.bold)),
            )
          else if (isAccepted)
            const Icon(Icons.check_circle, color: AppColors.success),
        ],
      ),
    );
  }
}
