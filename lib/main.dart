import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// import 'package:easy_localization/easy_localization.dart';
import 'app.dart';

/// 앱의 엔트리포인트
/// 플랫폼 준비와 1회성 초기화만 담당
void main() async {
  // Flutter 바인딩 초기화
  WidgetsFlutterBinding.ensureInitialized();
  
  // 시스템 UI 오버레이 스타일 설정
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  
  // 화면 방향 고정 (세로 모드)
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  
  // EasyLocalization 초기화 (글로벌 크로스컷팅 레이어)
  // await EasyLocalization.ensureInitialized();
  
  // 앱 환경설정 초기화
  // await AppPreferences.init();
  
  // DI 컨테이너 초기화
  // await DependencyInjection.init();
  
  // 모든 초기화가 완료된 후 앱 실행
  runApp(const App());
}
