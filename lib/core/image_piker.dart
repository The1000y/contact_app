// import 'dart:io';

// import 'package:device_info_plus/device_info_plus.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:permission_handler/permission_handler.dart';

// class MyImagePiker {
//   static Future<File?> galleryPicker() async {
//     PermissionStatus state;
//     if (Platform.isAndroid) {
//       final androidInfo = await DeviceInfoPlugin().androidInfo;
//       if (androidInfo.version.sdkInt <= 32) {
//         state = await Permission.storage.request();
//       } else {
//         state = await Permission.photos.request();
//       }
//     } else {
//       state = await Permission.photos.request();
//     }
//     if (state.isGranted) {
//       final image = await ImagePicker().pickImage(source: ImageSource.gallery);
//       if (image != null) {
//         return File(image.path);
//       }
//       return null;
//     }
//     return null;
//   }
// }

import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class MyImagePicker {
  static Future<File?> getImageFromGallery() async {
    PermissionStatus status;
    if (Platform.isAndroid) {
      var androidInfo = await DeviceInfoPlugin().androidInfo;
      if (androidInfo.version.sdkInt <= 32) {
        status = await Permission.storage.request();
      } else {
        status = await Permission.photos.request();
      }
    } else {
      status = await Permission.storage.request();
    }
    if (status.isGranted) {
      var image = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (image != null) {
        return File(image.path);
      } else {
        return null;
      }
    }
    return null;
  }
}
