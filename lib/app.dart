import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// import 'package:easy_localization/easy_localization.dart';

/// 테마 타입 열거형
enum ThemeType {
  light,
  dark,
  system,
}

/// 언어 타입 열거형
enum LanguageType {
  korean,
  english,
}

/// 테마 타입 확장 메서드
extension ThemeTypeExtension on ThemeType {
  ThemeMode get themeMode {
    switch (this) {
      case ThemeType.light:
        return ThemeMode.light;
      case ThemeType.dark:
        return ThemeMode.dark;
      case ThemeType.system:
        return ThemeMode.system;
    }
  }
  
  String get displayName {
    switch (this) {
      case ThemeType.light:
        return '라이트 모드';
      case ThemeType.dark:
        return '다크 모드';
      case ThemeType.system:
        return '시스템 설정';
    }
  }
}

/// 언어 타입 확장 메서드
extension LanguageTypeExtension on LanguageType {
  String get code {
    switch (this) {
      case LanguageType.korean:
        return 'ko';
      case LanguageType.english:
        return 'en';
    }
  }
  
  String get displayName {
    switch (this) {
      case LanguageType.korean:
        return '한국어';
      case LanguageType.english:
        return 'English';
    }
  }
  
  String get nativeName {
    switch (this) {
      case LanguageType.korean:
        return '한국어';
      case LanguageType.english:
        return 'English';
    }
  }
}

/// 다국어 텍스트 관리 클래스
class AppLocalizations {
  static LanguageType _currentLanguage = LanguageType.korean;
  
  static LanguageType get currentLanguage => _currentLanguage;
  
  static void setLanguage(LanguageType language) {
    debugPrint('AppLocalizations.setLanguage called with: ${language.name}');
    _currentLanguage = language;
    debugPrint('AppLocalizations._currentLanguage set to: ${_currentLanguage.name}');
  }
  
  static bool isKorean() => _currentLanguage == LanguageType.korean;
  static bool isEnglish() => _currentLanguage == LanguageType.english;
  
  // App 인스턴스를 통한 언어 상태 접근
  static LanguageType getCurrentLanguage(BuildContext context) {
    final appState = context.findAncestorStateOfType<_AppState>();
    return appState?.currentLanguageType ?? LanguageType.korean;
  }
  
  // 홈 페이지 텍스트
  static String get homeTitle => _currentLanguage == LanguageType.korean ? '홈' : 'Home';
  static String get counterText => _currentLanguage == LanguageType.korean 
      ? 'You have pushed the button this many times:' 
      : 'You have pushed the button this many times:';
  static String get incrementButton => _currentLanguage == LanguageType.korean ? '카운터 증가' : 'Increment Counter';
  static String get dialogTest => _currentLanguage == LanguageType.korean ? '다이얼로그 테스트' : 'Dialog Test';
  static String get showSnackbar => _currentLanguage == LanguageType.korean ? 'Snackbar 보이기' : 'Show Snackbar';
  static String get confirmDialog => _currentLanguage == LanguageType.korean ? 'Confirm 다이얼로그' : 'Confirm Dialog';
  static String get messageDialog => _currentLanguage == LanguageType.korean ? 'Message 다이얼로그' : 'Message Dialog';
  static String get appStatus => _currentLanguage == LanguageType.korean ? 'App Status' : 'App Status';
  
  // 설정 페이지 텍스트
  static String get settings => _currentLanguage == LanguageType.korean ? '설정' : 'Settings';
  static String get themeSettings => _currentLanguage == LanguageType.korean ? '테마 설정' : 'Theme Settings';
  static String get currentTheme => _currentLanguage == LanguageType.korean ? '현재 테마' : 'Current Theme';
  static String get appInfo => _currentLanguage == LanguageType.korean ? '앱 정보' : 'App Information';
  static String get appVersion => _currentLanguage == LanguageType.korean ? '앱 버전' : 'App Version';
  static String get currentThemeMode => _currentLanguage == LanguageType.korean ? '현재 테마 모드' : 'Current Theme Mode';
  static String get themeStatus => _currentLanguage == LanguageType.korean ? '테마 상태' : 'Theme Status';
  static String get languageSettings => _currentLanguage == LanguageType.korean ? '언어 설정' : 'Language Settings';
  
  // 다이얼로그 텍스트
  static String get snackbarMessage => _currentLanguage == LanguageType.korean ? 'Snackbar 메시지입니다!' : 'This is a Snackbar message!';
  static String get close => _currentLanguage == LanguageType.korean ? '닫기' : 'Close';
  static String get confirm => _currentLanguage == LanguageType.korean ? '확인' : 'Confirm';
  static String get cancel => _currentLanguage == LanguageType.korean ? '취소' : 'Cancel';
  static String get confirmTitle => _currentLanguage == LanguageType.korean ? '확인' : 'Confirm';
  static String get confirmMessage => _currentLanguage == LanguageType.korean ? '정말로 이 작업을 수행하시겠습니까?' : 'Are you sure you want to perform this action?';
  static String get messageTitle => _currentLanguage == LanguageType.korean ? '메시지' : 'Message';
  static String get messageContent => _currentLanguage == LanguageType.korean ? '이것은 정보 메시지입니다.' : 'This is an information message.';
  
  // 드로어 메뉴 텍스트
  static String get appName => _currentLanguage == LanguageType.korean ? 'CrazyB Base App' : 'CrazyB Base App';
  static String get help => _currentLanguage == LanguageType.korean ? '도움말' : 'Help';
  static String get lightMode => _currentLanguage == LanguageType.korean ? '라이트 모드' : 'Light Mode';
  static String get darkMode => _currentLanguage == LanguageType.korean ? '다크 모드' : 'Dark Mode';
  
  // 상태 텍스트
  static String get active => _currentLanguage == LanguageType.korean ? 'Active' : 'Active';
  static String get inactive => _currentLanguage == LanguageType.korean ? 'Inactive' : 'Inactive';
  static String get foreground => _currentLanguage == LanguageType.korean ? 'Foreground' : 'Foreground';
  static String get theme => _currentLanguage == LanguageType.korean ? 'Theme' : 'Theme';
  static String get mode => _currentLanguage == LanguageType.korean ? 'Mode' : 'Mode';
  static String get dark => _currentLanguage == LanguageType.korean ? 'Dark' : 'Dark';
  static String get light => _currentLanguage == LanguageType.korean ? 'Light' : 'Light';
  
  // 현재 언어 표시용
  static String get currentLanguageLabel => _currentLanguage == LanguageType.korean ? '현재 언어' : 'Current Language';
}

/// 테마 관련 확장 메서드
extension ThemeContextExtension on BuildContext {
  ThemeType get themeType {
    final brightness = Theme.of(this).brightness;
    return brightness == Brightness.dark ? ThemeType.dark : ThemeType.light;
  }
  
  bool get isDarkMode => themeType == ThemeType.dark;
  bool get isLightMode => themeType == ThemeType.light;
}

/// 앱의 메인 위젯
/// 내비게이션, 라이프사이클, 테마 관리 등 앱 레벨 통제를 담당
class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> with WidgetsBindingObserver {
  // 글로벌 네비게이터 키 - 다이얼로그/푸시 응답/토스트성 내비게이션을 어디서든 트리거 가능
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  
  // 앱 포그라운드/백그라운드 상태 관리
  bool _isForeground = true;
  
  // 테마 타입 관리
  ThemeType _themeType = ThemeType.system;
  
  // 언어 타입 관리
  LanguageType _languageType = LanguageType.korean;
  
  @override
  void initState() {
    super.initState();
    // 라이프사이클 옵저버 등록
    WidgetsBinding.instance.addObserver(this);
  }
  
  @override
  void dispose() {
    // 라이프사이클 옵저버 해제
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
  
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    
    setState(() {
      _isForeground = state == AppLifecycleState.resumed;
    });
    
    // 앱 상태 변경에 따른 처리
    switch (state) {
      case AppLifecycleState.resumed:
        _onAppResumed();
        break;
      case AppLifecycleState.paused:
        _onAppPaused();
        break;
      case AppLifecycleState.detached:
        _onAppDetached();
        break;
      case AppLifecycleState.inactive:
        _onAppInactive();
        break;
      case AppLifecycleState.hidden:
        _onAppHidden();
        break;
    }
  }
  
  void _onAppResumed() {
    // 앱이 포그라운드로 돌아왔을 때 처리
    debugPrint('App resumed');
  }
  
  void _onAppPaused() {
    // 앱이 백그라운드로 갔을 때 처리
    debugPrint('App paused');
  }
  
  void _onAppDetached() {
    // 앱이 완전히 종료될 때 처리
    debugPrint('App detached');
  }
  
  void _onAppInactive() {
    // 앱이 비활성 상태일 때 처리 (전화 수신 등)
    debugPrint('App inactive');
  }
  
  void _onAppHidden() {
    // 앱이 숨겨졌을 때 처리
    debugPrint('App hidden');
  }
  
  /// 테마 타입 변경
  void changeThemeType(ThemeType type) {
    setState(() {
      _themeType = type;
    });
  }
  
  /// 다크 모드 토글
  void toggleDarkMode() {
    setState(() {
      _themeType = _themeType == ThemeType.dark ? ThemeType.light : ThemeType.dark;
    });
  }
  
  /// 시스템 테마 모드로 변경
  void setSystemTheme() {
    setState(() {
      _themeType = ThemeType.system;
    });
  }
  
  /// 언어 타입 변경
  void changeLanguageType(LanguageType type) {
    debugPrint('App.changeLanguageType called with: ${type.name}');
    setState(() {
      _languageType = type;
      AppLocalizations.setLanguage(type);
      debugPrint('Language changed to: ${_languageType.name}');
    });
    
    // 설정 페이지가 있다면 강제로 업데이트
    final settingsPageState = navigatorKey.currentState?.context.findAncestorStateOfType<_SettingsPageState>();
    if (settingsPageState != null) {
      debugPrint('Found SettingsPageState, calling setState');
      settingsPageState.setState(() {});
    } else {
      debugPrint('SettingsPageState not found');
    }
  }
  
  /// 현재 언어 타입 getter
  LanguageType get currentLanguageType => _languageType;
  
  @override
  Widget build(BuildContext context) {
    // 언어 상태를 참조하여 AppLocalizations 업데이트
    AppLocalizations.setLanguage(_languageType);
    
    return MaterialApp(
      // 글로벌 네비게이터 키 설정
      navigatorKey: navigatorKey,
      
      // 앱 제목
      title: 'CrazyB Base App',
      
      // 디버그 배너 제거
      debugShowCheckedModeBanner: false,
      
      // 테마 설정
      theme: _buildLightTheme(),
      darkTheme: _buildDarkTheme(),
      themeMode: _themeType.themeMode,
      
      // 로컬라이제이션 설정 (EasyLocalization)
      // locale: context.locale,
      // localizationsDelegates: context.localizationDelegates,
      // supportedLocales: context.supportedLocales,
      
      // 홈 화면
      home: const MainTabPage(),
      
      // 라우트 설정
      onGenerateRoute: _onGenerateRoute,
      
      // 알 수 없는 라우트 처리
      onUnknownRoute: _onUnknownRoute,
    );
  }
  
  /// 라이트 테마 빌드
  ThemeData _buildLightTheme() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.deepPurple,
        brightness: Brightness.light,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 1,
      ),
    );
  }
  
  /// 다크 테마 빌드
  ThemeData _buildDarkTheme() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.deepPurple,
        brightness: Brightness.dark,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 1,
      ),
    );
  }
  
  /// 라우트 생성
  Route<dynamic>? _onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(
          builder: (context) => const MainTabPage(),
        );
      default:
        return null;
    }
  }
  
  /// 알 수 없는 라우트 처리
  Route<dynamic> _onUnknownRoute(RouteSettings settings) {
    return MaterialPageRoute(
      builder: (context) => Scaffold(
        appBar: AppBar(title: const Text('Page Not Found')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.grey),
              const SizedBox(height: 16),
              Text(
                'Page not found: ${settings.name}',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => navigatorKey.currentState?.pop(),
                child: const Text('Go Back'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 메인 탭 페이지
class MainTabPage extends StatefulWidget {
  const MainTabPage({super.key});

  @override
  State<MainTabPage> createState() => _MainTabPageState();
}

class _MainTabPageState extends State<MainTabPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const SettingsPage(),
  ];

  /// 현재 인덱스 getter
  int get currentIndex => _currentIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: '홈',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: '설정',
          ),
        ],
      ),
    );
  }
}

/// 홈 페이지
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _counter = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  /// Snackbar 보이기
  void _showSnackbar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(AppLocalizations.snackbarMessage),
        duration: const Duration(seconds: 2),
        action: SnackBarAction(
          label: AppLocalizations.close,
          onPressed: () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          },
        ),
      ),
    );
  }

  /// Confirm 다이얼로그 보이기
  void _showConfirmDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(AppLocalizations.confirmTitle),
          content: Text(AppLocalizations.confirmMessage),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(false);
              },
              child: Text(AppLocalizations.cancel),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(true);
                _showSnackbar(); // 확인 시 Snackbar 표시
              },
              child: Text(AppLocalizations.confirm),
            ),
          ],
        );
      },
    ).then((result) {
      if (result == true) {
        // 확인 버튼을 눌렀을 때의 처리
        debugPrint('사용자가 확인했습니다.');
      }
    });
  }

  /// Message 다이얼로그 보이기
  void _showMessageDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(AppLocalizations.messageTitle),
          content: Text(AppLocalizations.messageContent),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(AppLocalizations.confirm),
            ),
          ],
        );
      },
    );
  }

  /// 햄버거 메뉴 열기
  void _openDrawer() {
    _scaffoldKey.currentState?.openDrawer();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: _openDrawer,
          tooltip: '메뉴 열기',
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      drawer: _buildDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            
            // 카운터 섹션
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text(AppLocalizations.counterText),
                    const SizedBox(height: 8),
                    Text(
                      '$_counter',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: _incrementCounter,
                      icon: const Icon(Icons.add),
                      label: Text(AppLocalizations.incrementButton),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // 다이얼로그 버튼들
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppLocalizations.dialogTest,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    
                    // Snackbar 버튼
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _showSnackbar,
                        icon: const Icon(Icons.message),
                        label: Text(AppLocalizations.showSnackbar),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(context).colorScheme.primary,
                          foregroundColor: Theme.of(context).colorScheme.onPrimary,
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 12),
                    
                    // Confirm 다이얼로그 버튼
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _showConfirmDialog,
                        icon: const Icon(Icons.help_outline),
                        label: Text(AppLocalizations.confirmDialog),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(context).colorScheme.secondary,
                          foregroundColor: Theme.of(context).colorScheme.onSecondary,
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 12),
                    
                    // Message 다이얼로그 버튼
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _showMessageDialog,
                        icon: const Icon(Icons.info_outline),
                        label: Text(AppLocalizations.messageDialog),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(context).colorScheme.tertiary,
                          foregroundColor: Theme.of(context).colorScheme.onTertiary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // 앱 상태 정보 표시
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppLocalizations.appStatus,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      '${AppLocalizations.foreground}: ${_AppState.navigatorKey.currentState != null ? AppLocalizations.active : AppLocalizations.inactive}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${AppLocalizations.theme}: ${context.themeType.displayName}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    Text(
                      '${AppLocalizations.mode}: ${context.isDarkMode ? AppLocalizations.dark : AppLocalizations.light}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 드로어 메뉴 빌드
  Widget _buildDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CircleAvatar(
                  radius: 30,
                  child: Icon(Icons.person, size: 40),
                ),
                const SizedBox(height: 16),
                Text(
                  'CrazyB Base App',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
                ),
                Text(
                  'v1.0.0',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onPrimary.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),
          
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('홈'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('설정'),
            onTap: () {
              Navigator.pop(context);
              // 설정 탭으로 이동
              final mainTabState = context.findAncestorStateOfType<_MainTabPageState>();
              if (mainTabState != null) {
                mainTabState.setState(() {
                  mainTabState._currentIndex = 1;
                });
              }
            },
          ),
          
          const Divider(),
          
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('앱 정보'),
            onTap: () {
              Navigator.pop(context);
              _showMessageDialog();
            },
          ),
          
          ListTile(
            leading: const Icon(Icons.help),
            title: const Text('도움말'),
            onTap: () {
              Navigator.pop(context);
              _showSnackbar();
            },
          ),
          
          const Divider(),
          
          ListTile(
            leading: Icon(
              context.isDarkMode ? Icons.light_mode : Icons.dark_mode,
            ),
            title: Text(context.isDarkMode ? '라이트 모드' : '다크 모드'),
            onTap: () {
              Navigator.pop(context);
              final appState = context.findAncestorStateOfType<_AppState>();
              appState?.toggleDarkMode();
            },
          ),
        ],
      ),
    );
  }
}

/// 설정 페이지
class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  /// 햄버거 메뉴 열기
  void _openDrawer() {
    _scaffoldKey.currentState?.openDrawer();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    debugPrint('SettingsPage didChangeDependencies called');
    // App의 언어 상태가 변경될 때마다 설정 페이지도 업데이트
    final appState = context.findAncestorStateOfType<_AppState>();
    if (appState != null) {
      debugPrint('AppState found, calling setState');
      setState(() {});
    } else {
      debugPrint('AppState not found in didChangeDependencies');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: _openDrawer,
          tooltip: '메뉴 열기',
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      drawer: _buildDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Text(
              AppLocalizations.settings,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 30),
            
            // 언어 설정 섹션
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppLocalizations.languageSettings,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    
                    // 현재 언어 정보
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surfaceVariant,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.language,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                AppLocalizations.currentLanguageLabel,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              Builder(
                                builder: (context) {
                                  final appState = context.findAncestorStateOfType<_AppState>();
                                  final currentLang = appState?.currentLanguageType ?? LanguageType.korean;
                                  debugPrint('Current language in UI: ${currentLang.name}');
                                  return Text(
                                    currentLang.nativeName,
                                    style: Theme.of(context).textTheme.titleMedium,
                                  );
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // 언어 선택 버튼들
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: LanguageType.values.map((LanguageType type) {
                        return ElevatedButton.icon(
                          onPressed: () {
                            debugPrint('Language button pressed: ${type.name}');
                            final appState = context.findAncestorStateOfType<_AppState>();
                            if (appState != null) {
                              debugPrint('Changing language to: ${type.name}');
                              appState.changeLanguageType(type);
                            } else {
                              debugPrint('AppState not found');
                            }
                          },
                          icon: Icon(
                            type == LanguageType.korean
                                ? Icons.flag
                                : Icons.flag_outlined,
                          ),
                          label: Text(type.nativeName),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: () {
                              final appState = context.findAncestorStateOfType<_AppState>();
                              final currentLang = appState?.currentLanguageType ?? LanguageType.korean;
                              debugPrint('Button style check: current=${currentLang.name}, button=${type.name}');
                              return currentLang == type
                                  ? Theme.of(context).colorScheme.primary
                                  : Theme.of(context).colorScheme.surfaceVariant;
                            }(),
                            foregroundColor: () {
                              final appState = context.findAncestorStateOfType<_AppState>();
                              final currentLang = appState?.currentLanguageType ?? LanguageType.korean;
                              return currentLang == type
                                  ? Theme.of(context).colorScheme.onPrimary
                                  : Theme.of(context).colorScheme.onSurfaceVariant;
                            }(),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // 테마 설정 섹션
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppLocalizations.themeSettings,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    
                    // 현재 테마 정보
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surfaceVariant,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            context.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                AppLocalizations.currentTheme,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              Text(
                                context.themeType.displayName,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // 테마 선택 버튼들
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: ThemeType.values.map((ThemeType type) {
                        return ElevatedButton.icon(
                          onPressed: () {
                            final appState = context.findAncestorStateOfType<_AppState>();
                            appState?.changeThemeType(type);
                          },
                          icon: Icon(
                            type == ThemeType.light
                                ? Icons.light_mode
                                : type == ThemeType.dark
                                    ? Icons.dark_mode
                                    : Icons.brightness_auto,
                          ),
                          label: Text(type.displayName),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: context.themeType == type
                                ? Theme.of(context).colorScheme.primary
                                : Theme.of(context).colorScheme.surfaceVariant,
                            foregroundColor: context.themeType == type
                                ? Theme.of(context).colorScheme.onPrimary
                                : Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // 앱 정보 섹션
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppLocalizations.appInfo,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    
                    ListTile(
                      leading: const Icon(Icons.info_outline),
                      title: Text(AppLocalizations.appVersion),
                      subtitle: const Text('1.0.0'),
                      contentPadding: EdgeInsets.zero,
                    ),
                    
                    ListTile(
                      leading: const Icon(Icons.brightness_6),
                      title: Text(AppLocalizations.currentThemeMode),
                      subtitle: Text(context.themeType.displayName),
                      contentPadding: EdgeInsets.zero,
                    ),
                    
                    ListTile(
                      leading: const Icon(Icons.palette),
                      title: Text(AppLocalizations.themeStatus),
                      subtitle: Text(context.isDarkMode ? AppLocalizations.darkMode : AppLocalizations.lightMode),
                      contentPadding: EdgeInsets.zero,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 드로어 메뉴 빌드
  Widget _buildDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CircleAvatar(
                  radius: 30,
                  child: Icon(Icons.person, size: 40),
                ),
                const SizedBox(height: 16),
                Text(
                  'CrazyB Base App',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
                ),
                Text(
                  'v1.0.0',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onPrimary.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),
          
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('홈'),
            onTap: () {
              Navigator.pop(context);
              // 홈 탭으로 이동
              final mainTabState = context.findAncestorStateOfType<_MainTabPageState>();
              if (mainTabState != null) {
                mainTabState.setState(() {
                  mainTabState._currentIndex = 0;
                });
              }
            },
          ),
          
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('설정'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          
          const Divider(),
          
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('앱 정보'),
            onTap: () {
              Navigator.pop(context);
              _showMessageDialog();
            },
          ),
          
          ListTile(
            leading: const Icon(Icons.help),
            title: const Text('도움말'),
            onTap: () {
              Navigator.pop(context);
              _showSnackbar();
            },
          ),
          
          const Divider(),
          
          ListTile(
            leading: Icon(
              context.isDarkMode ? Icons.light_mode : Icons.dark_mode,
            ),
            title: Text(context.isDarkMode ? '라이트 모드' : '다크 모드'),
            onTap: () {
              Navigator.pop(context);
              final appState = context.findAncestorStateOfType<_AppState>();
              appState?.toggleDarkMode();
            },
          ),
        ],
      ),
    );
  }

  /// Snackbar 보이기
  void _showSnackbar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Snackbar 메시지입니다!'),
        duration: const Duration(seconds: 2),
        action: SnackBarAction(
          label: '닫기',
          onPressed: () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          },
        ),
      ),
    );
  }

  /// Message 다이얼로그 보이기
  void _showMessageDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('메시지'),
          content: const Text('이것은 정보 메시지입니다.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('확인'),
            ),
          ],
        );
      },
    );
  }
}
