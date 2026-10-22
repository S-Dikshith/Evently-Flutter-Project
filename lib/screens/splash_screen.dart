import 'package:flutter/material.dart';
import '../services/app_storage.dart';
import 'home_screen.dart';
import '../theme/app_theme.dart';

class SplashScreen extends StatefulWidget{final AppStorage storage;const SplashScreen({super.key,required this.storage});@override State<SplashScreen> createState()=>_SplashScreenState();}
class _SplashScreenState extends State<SplashScreen>{@override void initState(){super.initState();Future.delayed(const Duration(milliseconds:900),(){if(mounted)Navigator.pushReplacement(context,MaterialPageRoute(builder:(_)=>HomeScreen(storage:widget.storage)));});} @override Widget build(BuildContext context)=>Scaffold(body:Center(child:Column(mainAxisSize:MainAxisSize.min,children:[Container(width:76,height:76,decoration:BoxDecoration(color:AppTheme.ink,borderRadius:BorderRadius.circular(22)),child:const Icon(Icons.auto_awesome_rounded,color:AppTheme.accent,size:40)),const SizedBox(height:20),const Text('evently',style:TextStyle(fontSize:38,fontWeight:FontWeight.w900,letterSpacing:-1,color:AppTheme.ink)),const SizedBox(height:6),const Text('plan. celebrate. remember.',style:TextStyle(color:AppTheme.muted))])));}
