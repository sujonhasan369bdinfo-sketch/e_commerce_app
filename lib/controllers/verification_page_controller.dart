import 'dart:async';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class VerificationController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    startTimer();
  }


  // Reactive state

  RxBool enableResend = false.obs;
  RxInt secondsRemaining = 30.obs;
  Timer? timer;

  void startTimer() {
    timer?.cancel();
    enableResend.value = false;
    secondsRemaining.value = 30;
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (secondsRemaining.value > 0) {
        secondsRemaining.value--;
      } else {
        enableResend.value = true;
        timer.cancel();
      }
    });
  }


}
class ImagePickerController extends GetxController {
  RxString imagePath = ''.obs;

  Future getImage() async {
    final ImagePicker picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      imagePath.value = image.path.toString();
    }
  }
}
