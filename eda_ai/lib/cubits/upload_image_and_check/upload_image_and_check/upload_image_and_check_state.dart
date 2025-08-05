part of 'upload_image_and_check_cubit.dart';

@immutable
sealed class UploadImageAndCheckState {}

final class UploadImageAndCheckInitial extends UploadImageAndCheckState {}

/// Upload Image And Check states
final class UploadImageAndCheckLoading extends UploadImageAndCheckState {}

final class UploadImageAndCheckSuccess extends UploadImageAndCheckState {}

final class UploadImageAndCheckFailure extends UploadImageAndCheckState {
  final String errorMessage;

  UploadImageAndCheckFailure({required this.errorMessage});
}
