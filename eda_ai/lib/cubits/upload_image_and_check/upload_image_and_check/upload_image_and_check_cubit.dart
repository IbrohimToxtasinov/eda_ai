import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:eda_ai/data/repositories/upload_image_and_check_repository.dart';
import 'package:eda_ai/models/app_response.dart';
import 'package:eda_ai/services/get_it/get_it.dart';
import 'package:meta/meta.dart';

part 'upload_image_and_check_state.dart';

class UploadImageAndCheckCubit extends Cubit<UploadImageAndCheckState> {
  UploadImageAndCheckCubit() : super(UploadImageAndCheckInitial());

  uploadImageAndCheck({
    required File imageFile,
    required String comment,
  }) async {
    emit(UploadImageAndCheckLoading());
    AppResponse appResponse = await getIt
        .get<UploadImageAndCheckRepository>()
        .uploadImageAndCheck(
          imageFile: imageFile,
      comment: comment,
        );
    if (appResponse.errorMessage.isEmpty) {
      emit(UploadImageAndCheckSuccess());
    } else {
      emit(UploadImageAndCheckFailure(errorMessage: appResponse.errorMessage));
    }
  }
}
