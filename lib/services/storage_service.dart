import 'dart:io';
import 'dart:typed_data';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

/// 이미지 품질
enum ImageQuality {
  low(25),
  medium(50),
  high(75),
  original(100);

  const ImageQuality(this.quality);
  final int quality;
}

/// Firebase Storage 서비스
class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final ImagePicker _imagePicker = ImagePicker();

  /// 이미지 업로드 (파일)
  Future<String> uploadImage(
    String path,
    File file, {
    Map<String, String>? metadata,
  }) async {
    final ref = _storage.ref().child(path);

    if (metadata != null) {
      await ref.putFile(file, SettableMetadata(customMetadata: metadata));
    } else {
      await ref.putFile(file);
    }

    return await ref.getDownloadURL();
  }

  /// 이미지 업로드 (바이트)
  Future<String> uploadImageBytes(
    String path,
    Uint8List bytes, {
    Map<String, String>? metadata,
  }) async {
    final ref = _storage.ref().child(path);

    if (metadata != null) {
      await ref.putData(bytes, SettableMetadata(customMetadata: metadata));
    } else {
      await ref.putData(bytes);
    }

    return await ref.getDownloadURL();
  }

  /// 이미지 삭제
  Future<void> deleteImage(String path) async {
    final ref = _storage.ref().child(path);
    await ref.delete();
  }

  /// 이미지 다운로드 URL 가져오기
  Future<String> getDownloadURL(String path) async {
    final ref = _storage.ref().child(path);
    return await ref.getDownloadURL();
  }

  /// 이미지 메타데이터 가져오기
  Future<FullMetadata> getMetadata(String path) async {
    final ref = _storage.ref().child(path);
    return await ref.getMetadata();
  }

  /// 이미지 업로드 진행률 스트림
  Stream<TaskSnapshot> uploadImageWithProgress(
    String path,
    File file, {
    Map<String, String>? metadata,
  }) {
    final ref = _storage.ref().child(path);

    UploadTask uploadTask;
    if (metadata != null) {
      uploadTask = ref.putFile(
        file,
        SettableMetadata(customMetadata: metadata),
      );
    } else {
      uploadTask = ref.putFile(file);
    }

    return uploadTask.snapshotEvents;
  }

  /// 이미지 업로드 진행률 스트림 (바이트)
  Stream<TaskSnapshot> uploadImageBytesWithProgress(
    String path,
    Uint8List bytes, {
    Map<String, String>? metadata,
  }) {
    final ref = _storage.ref().child(path);

    UploadTask uploadTask;
    if (metadata != null) {
      uploadTask = ref.putData(
        bytes,
        SettableMetadata(customMetadata: metadata),
      );
    } else {
      uploadTask = ref.putData(bytes);
    }

    return uploadTask.snapshotEvents;
  }

  /// 체크인 이미지 경로 생성
  String generateCheckinImagePath(
    String uid,
    String checkinId, {
    String? extension,
  }) {
    final ext = extension ?? 'jpg';
    final date = DateTime.now();
    final year = date.year.toString().padLeft(4, '0');
    final month = date.month.toString().padLeft(2, '0');

    return 'checkins/$uid/$year/$month/$checkinId.$ext';
  }

  /// 체크인 썸네일 경로 생성
  String generateCheckinThumbPath(
    String uid,
    String checkinId, {
    String? extension,
  }) {
    final ext = extension ?? 'jpg';
    final date = DateTime.now();
    final year = date.year.toString().padLeft(4, '0');
    final month = date.month.toString().padLeft(2, '0');

    return 'checkins/$uid/$year/$month/${checkinId}_thumb.$ext';
  }

  /// 프로필 이미지 경로 생성
  String generateProfileImagePath(String uid, {String? extension}) {
    final ext = extension ?? 'jpg';
    return 'profiles/$uid/profile.$ext';
  }

  /// 이미지 선택 (카메라)
  Future<XFile?> pickImageFromCamera({
    ImageQuality quality = ImageQuality.medium,
  }) async {
    return await _imagePicker.pickImage(
      source: ImageSource.camera,
      imageQuality: quality.quality,
    );
  }

  /// 이미지 선택 (갤러리)
  Future<XFile?> pickImageFromGallery({
    ImageQuality quality = ImageQuality.medium,
  }) async {
    return await _imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: quality.quality,
    );
  }
}

/// StorageService Provider
final storageServiceProvider = Provider<StorageService>((ref) {
  return StorageService();
});

