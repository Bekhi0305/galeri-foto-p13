
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/photo.dart';

class PhotoService {
  final SupabaseClient _client = Supabase.instance.client;

  static const String _table = 'photos';
  static const String _bucket = 'photos';

  // Mengubah data Supabase menjadi objek Photo
  Photo _fromMap(Map<String, dynamic> map) {
    return Photo(
      id: (map['id'] as num).toInt(),
      title: (map['title'] ?? '') as String,
      description: map['description'] as String?,
      imageUrl: (map['image_url'] ?? '') as String,
      imagePath: (map['image_path'] ?? '') as String,
      createdAt: DateTime.parse(map['created_at'].toString()),
    );
  }

  // Mengambil data foto secara realtime
  Stream<List<Photo>> streamPhotos() {
    return _client
        .from(_table)
        .stream(primaryKey: ['id'])
        .order('created_at', ascending: false)
        .map((rows) => rows.map(_fromMap).toList());
  }

  // Mengambil dan mencari foto berdasarkan judul
  Future<List<Photo>> getPhotos({String? keyword}) async {
    try {
      var query = _client.from(_table).select();

      if (keyword != null && keyword.trim().isNotEmpty) {
        query = query.ilike('title', '%${keyword.trim()}%');
      }

      final rows = await query.order(
        'created_at',
        ascending: false,
      );

      return (rows as List)
          .map((row) => _fromMap(Map<String, dynamic>.from(row)))
          .toList();
    } catch (e) {
      throw Exception('Gagal mengambil daftar foto: $e');
    }
  }

  // Menambahkan foto baru
  Future<Photo> createPhoto({
    required String title,
    String? description,
    required XFile image,
  }) async {
    try {
      final bytes = await image.readAsBytes();

      final ext = image.name.contains('.')
          ? image.name.split('.').last
          : 'jpg';

      final filePath =
          '${DateTime.now().millisecondsSinceEpoch}.$ext';

      await _client.storage.from(_bucket).uploadBinary(
        filePath,
        bytes,
      );

      final imageUrl =
      _client.storage.from(_bucket).getPublicUrl(filePath);

      final inserted = await _client
          .from(_table)
          .insert({
        'title': title,
        'description': description,
        'image_url': imageUrl,
        'image_path': filePath,
      })
          .select()
          .single();

      return _fromMap(Map<String, dynamic>.from(inserted));
    } catch (e) {
      throw Exception('Gagal menambahkan foto: $e');
    }
  }

  // Memperbarui data foto
  Future<Photo> updatePhoto({
    required Photo photo,
    required String title,
    String? description,
    XFile? newImage,
  }) async {
    try {
      String imageUrl = photo.imageUrl;
      String imagePath = photo.imagePath;
      String? oldImagePath;

      if (newImage != null) {
        final bytes = await newImage.readAsBytes();

        final ext = newImage.name.contains('.')
            ? newImage.name.split('.').last
            : 'jpg';

        final newPath =
            '${DateTime.now().millisecondsSinceEpoch}.$ext';

        await _client.storage.from(_bucket).uploadBinary(
          newPath,
          bytes,
        );

        imageUrl =
            _client.storage.from(_bucket).getPublicUrl(newPath);

        oldImagePath = photo.imagePath;
        imagePath = newPath;
      }

      final updated = await _client
          .from(_table)
          .update({
        'title': title,
        'description': description,
        'image_url': imageUrl,
        'image_path': imagePath,
      })
          .eq('id', photo.id)
          .select()
          .single();

      // Hapus gambar lama setelah data berhasil diperbarui
      if (oldImagePath != null && oldImagePath.isNotEmpty) {
        await _client.storage.from(_bucket).remove([oldImagePath]);
      }

      return _fromMap(Map<String, dynamic>.from(updated));
    } catch (e) {
      throw Exception('Gagal memperbarui foto: $e');
    }
  }

  // Menghapus foto
  Future<void> deletePhoto(Photo photo) async {
    try {
      await _client.from(_table).delete().eq('id', photo.id);

      if (photo.imagePath.isNotEmpty) {
        await _client.storage.from(_bucket).remove([
          photo.imagePath,
        ]);
      }
    } catch (e) {
      throw Exception('Gagal menghapus foto: $e');
    }
  }
}
