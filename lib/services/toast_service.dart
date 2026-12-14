import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

class ToastService {
  static void showSuccess(BuildContext context, String message) {
    toastification.show(
      context: context,
      type: ToastificationType.success,
      style: ToastificationStyle.flatColored,
      title: const Text('Success'),
      description: Text(message),
      alignment: Alignment.topCenter,
      icon: const Icon(Icons.check_circle, color: Color(0xFF1B5E20)),
      autoCloseDuration: const Duration(seconds: 3),
      borderRadius: BorderRadius.circular(12),
      showProgressBar: false,
      closeButton: const ToastCloseButton(showType: CloseButtonShowType.none),
    );
  }

  static void showError(BuildContext context, String message) {
    toastification.show(
      context: context,
      type: ToastificationType.error,
      style: ToastificationStyle.flatColored,
      title: const Text('Error'),
      description: Text(message),
      alignment: Alignment.topCenter,
      icon: Icon(Icons.error_outline, color: Colors.red.shade900),
      autoCloseDuration: const Duration(seconds: 4),
      borderRadius: BorderRadius.circular(12),
      showProgressBar: false,
    );
  }

  static void showInfo(BuildContext context, String message) {
    toastification.show(
      context: context,
      type: ToastificationType.info,
      style: ToastificationStyle.flatColored,
      title: const Text('Info'),
      description: Text(message),
      alignment: Alignment.topCenter,
      icon: Icon(Icons.info_outline, color: Colors.blue.shade900),
      autoCloseDuration: const Duration(seconds: 3),
      borderRadius: BorderRadius.circular(12),
      showProgressBar: false,
    );
  }
}
