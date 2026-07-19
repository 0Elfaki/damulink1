import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/profile.dart';
import 'supabase_service.dart';

class ProfileRepository {
  final _client = SupabaseService.client;

  Future<Profile?> getCurrentProfile() async {
    final userId = SupabaseService.currentUser?.id;
    if (userId == null) return null;
    final row = await _client
        .from('profiles')
        .select()
        .eq('id', userId)
        .maybeSingle();
    if (row == null) return null;
    return Profile.fromMap(row);
  }

  Future<void> updateProfile(Profile profile) async {
    await _client.from('profiles').update(profile.toMap()).eq('id', profile.id);
  }

  /// Uploads an avatar image to the `avatars` storage bucket under
  /// `<userId>/avatar.jpg`, then saves the public URL to the profile row.
  /// Returns the new public URL.
  Future<String> uploadAvatar(File imageFile) async {
    final userId = SupabaseService.currentUser?.id;
    if (userId == null) throw Exception('Not signed in');

    final path = '$userId/avatar.jpg';
    await _client.storage.from('avatars').upload(
          path,
          imageFile,
          fileOptions: const FileOptions(upsert: true, contentType: 'image/jpeg'),
        );

    // Cache-bust so the new image shows immediately instead of a stale
    // cached copy at the same URL.
    final publicUrl =
        '${_client.storage.from('avatars').getPublicUrl(path)}?t=${DateTime.now().millisecondsSinceEpoch}';

    await _client.from('profiles').update({'avatar_url': publicUrl}).eq('id', userId);
    return publicUrl;
  }
}
