import 'package:flutter/material.dart';

class AppTheme {
  static const ink=Color(0xFF172033), accent=Color(0xFFE46F55), cream=Color(0xFFF8F6F1), muted=Color(0xFF687386), line=Color(0xFFE3E0D9);
  static ThemeData get light=>ThemeData(useMaterial3:true,scaffoldBackgroundColor:cream,colorScheme:ColorScheme.fromSeed(seedColor:accent,brightness:Brightness.light),fontFamily:'sans',appBarTheme:const AppBarTheme(backgroundColor:cream,foregroundColor:ink,elevation:0,centerTitle:false),inputDecorationTheme:InputDecorationTheme(filled:true,fillColor:Colors.white,border:OutlineInputBorder(borderRadius:BorderRadius.all(Radius.circular(14)),borderSide:BorderSide(color:line)),enabledBorder:OutlineInputBorder(borderRadius:BorderRadius.all(Radius.circular(14)),borderSide:BorderSide(color:line)),focusedBorder:OutlineInputBorder(borderRadius:BorderRadius.all(Radius.circular(14)),borderSide:BorderSide(color:accent,width:1.5)),contentPadding:EdgeInsets.symmetric(horizontal:16,vertical:15)));
}
