/// Kontrak bersama PhotoService (Studi Kasus 1: Galeri Foto - P13)
/// Dikerjakan oleh Mahasiswa C (Galih - Form & Dokumentasi)

import '../models/photo.dart';

abstract class PhotoService {
  Stream<List<Photo>> streamPhotos();

  Future<List<Photo>> getPhotos({String? keyword});

  Future<Photo> createPhoto({
    required String title,
    String? description,
    required dynamic image,
  });

  Future<Photo> updatePhoto({
    required Photo photo,
    required String title,
    String? description,
    dynamic newImage,
  });

  Future<void> deletePhoto(Photo photo);
}