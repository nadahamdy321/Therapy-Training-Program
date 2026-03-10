// import 'dart:io';
// import 'package:general/src/core/index.dart';
// import 'package:general/src/features/room/presentation/room_controller.dart';
// import 'package:general/src/features/setting/setting.dart';
// import 'package:general/zego/zego_uikit_prebuilt_live_audio_room/src/core/core_managers.dart';
// import 'package:general/zego/zego_uikit_prebuilt_live_audio_room/zego_uikit_prebuilt_live_audio_room.dart';
//
// class ConstantsManager {
//   const ConstantsManager._();
//
//   static bool isShowBanner = false;
//   static bool isShowHostAgency = true;
//   static bool isShowLuckyBox = true;
//   static bool isShowCpExtension = true;
//   static bool isShowReels = false;
//   static String devicePlatform = '';
//
//
//   static List<String> paymentMethodImage = [
//     AssetsManager.stripe,
//     AssetsManager.cashApp,
//     AssetsManager.zelle,
//     AssetsManager.googlePlay,
//     AssetsManager.appStore,
//     AssetsManager.usdt,
//   ];
//
//   static List<String> paymentMethodTitles = [
//     StringManager.stripe.tr(),
//     StringManager.cashApp.tr(),
//     StringManager.zelle.tr(),
//     StringManager.googlePlay.tr(),
//     StringManager.appStore.tr(),
//     StringManager.usdt.tr(),
//   ];
//
//   static List<String> settingsTitles = [
//     StringManager.aboutUs.tr(),
//     StringManager.blockList.tr(),
//     StringManager.switchAccount.tr(),
//     StringManager.privacyPolicy.tr(),
//     StringManager.vipPrivilege.tr(),
//     StringManager.logOut.tr(),
//   ];
//
//   static List<String> accountSettingsTitles = [
//     StringManager.whatsapp.tr(),
//     StringManager.huawei.tr(),
//     StringManager.googleAccount.tr(),
//     if (Platform.isIOS) StringManager.appleId.tr(),
//   ];
//   static List<String> accountSettingIcon = [
//     AssetsManager.phoneSetting,
//     AssetsManager.googleIcon,
//     AssetsManager.googleIcon,
//     if (Platform.isIOS) AssetsManager.appleIcon,
//   ];
//
//   static List<Function()> settingsOnTaps = [
//     () {
//       navKey.currentContext!.pushNamedRoute(Routes.accountSettingPage);
//     },
//     () {
//       navKey.currentContext!
//           .pushNamedRoute(Routes.languageScreen, arguments: false);
//     },
//     () {
//       navKey.currentContext!.pushNamedRoute(Routes.deleteAccountPage);
//     }
//   ];
//
//   static List<Function()> settingsOnTaps2({BuildContext? context}) => [
//         () {
//           navKey.currentContext!.pushNamedRoute(Routes.aboutUsPage);
//         },
//         () {
//           navKey.currentContext!.pushNamedRoute(Routes.blockList);
//         },
//         () {
//           navKey.currentContext!.pushNamedRoute(Routes.privacyPolicyPage);
//         },
//         () {
//           navKey.currentContext!.pushNamedRoute(Routes.privacyScreen);
//         },
//         () {
//           showDialog(
//             context: context!,
//             builder: (_) => AnimatedDialog(
//               title: StringManager.logOut.tr(),
//               description: StringManager.logOutDescribe.tr(),
//               onTap: () {
//                 if (RoomScreenData.inRoom) {
//                   ZegoLiveAudioRoomManagers().uninitPluginAndManagers();
//
//                   ZegoUIKitPrebuiltLiveAudioRoomController()
//                       .private
//                       .uninitByPrebuilt();
//                   ZegoUIKitPrebuiltLiveAudioRoomController()
//                       .seat
//                       .private
//                       .uninitByPrebuilt();
//                   ZegoUIKitPrebuiltLiveAudioRoomController()
//                       .room
//                       .private
//                       .uninitByPrebuilt();
//                   ZegoUIKitPrebuiltLiveAudioRoomController()
//                       .user
//                       .private
//                       .uninitByPrebuilt();
//                   ZegoUIKitPrebuiltLiveAudioRoomController()
//                       .audioVideo
//                       .private
//                       .uninitByPrebuilt();
//                   Methods().exitFromRoom(
//                     RoomScreenData.room.ownerId.toString(),
//                     RoomScreenData.room.id!,
//                     navKey.currentState!.context,
//                   );
//                   Future.delayed(const Duration(milliseconds: 300), () {
//                     di<LogOutBloc>().add(const LogOutEvent());
//                   });
//                 }
//                 else{
//                   di<LogOutBloc>().add(const LogOutEvent());
//                 }
//
//               },
//             ),
//           );
//         },
//       ];
// }
