// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class ThemeChanger with ChangeNotifier {

  bool _darkTheme = false;
  bool _customTeheme = false;

  late ThemeData _currentTheme;

  ThemeChanger( int theme ) {
    switch ( theme ) {
      case 1: // light
        _darkTheme = false;
        _customTeheme = false;
        _currentTheme = ThemeData.light().copyWith(
          colorScheme: ThemeData.dark().colorScheme.copyWith(secondary: Colors.pink),
        );
      break;

      case 2: // dark
        _darkTheme = true;
        _customTeheme = false;
        _currentTheme = ThemeData.dark().copyWith(
          colorScheme: ThemeData.dark().colorScheme.copyWith(secondary: Colors.pink),
        );
      break;
      
      case 3: // dark
        _darkTheme = false;
        _customTeheme = true;
      break;

      default:
        _darkTheme = false;
        _customTeheme = false;
        _currentTheme = ThemeData.light();
    }
  }

  bool get darkTheme => _darkTheme;
  bool get customTheme => _customTeheme;
  ThemeData get currentTheme => _currentTheme;

  set darkTheme( bool value ) {
    _customTeheme = false;
    _darkTheme = value;

    if ( value ) {
      _currentTheme =ThemeData.dark().copyWith(
          colorScheme: ThemeData.dark().colorScheme.copyWith(secondary: Colors.pink),
        );;
    }else {
      _currentTheme = ThemeData.light().copyWith(
          colorScheme: ThemeData.dark().colorScheme.copyWith(secondary: Colors.pink),
        );
    }

    notifyListeners();
  }

  set customTheme( bool value ) {
    _customTeheme = value;
    _darkTheme = false;

    if ( value ) {
      _currentTheme = _currentTheme = ThemeData.dark().copyWith(
/*           * primaryColorLight
          * colorScheme.secondary
          * scaffoldBackgroundColor
          * textTheme.bodyLarge?.color */

          colorScheme: ThemeData.dark().colorScheme.copyWith(secondary: Color(0xff48A0EB)),
          primaryColorLight: Colors.white,
          scaffoldBackgroundColor: Color(0xff16202B),
          textTheme: TextTheme(
            bodyLarge: TextStyle( color: Colors.white )
          ),
          // textTheme.body1.color
          
        );
    }else {
      _currentTheme = ThemeData.light();
    }

    notifyListeners();
  }


}
