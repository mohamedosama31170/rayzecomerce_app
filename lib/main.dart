import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rayz_ecommerce/Core/utils/app_router.dart';
import 'package:rayz_ecommerce/Core/utils/app_theme.dart';
import 'package:rayz_ecommerce/generated/l10n.dart';
 
 

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(const Rayzecomerce());
}

class Rayzecomerce extends StatelessWidget {
  const Rayzecomerce({super.key});

  
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(440, 956),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp.router(
        //useInheritedMediaQuery: true,
        debugShowCheckedModeBanner: false,
        locale: Locale('ar'),
        localizationsDelegates: [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: S.delegate.supportedLocales,
        routerConfig: AppRouter.router,
        title: 'Rayz',
        theme: AppTheme.getLightTheme(),
      ),
    ); 
      }
    }