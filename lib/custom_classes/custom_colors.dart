import 'package:flutter/material.dart';

const Color colPrimary = Color(0xFF60C1BA);
const Color colPrimaryLight = Color(0xFFAAF4EE);
const Color colPrimaryDark = Color(0xFF192221);
const Color colSecondary = Color(0xFFFFB87F);
const Color colSecondaryLight = Color(0xFFFFD4B2);
const Color colSecondaryDark = Color(0xFF372F29);
const Color colSecDarkLighterFade = Color.fromARGB(255, 85, 70, 58);

double colSecDarkR = colSecondaryDark.r;
double colSecDarkG = colSecondaryDark.g;
double colSecDarkB = colSecondaryDark.b;

double colSecDarkLigR = colSecDarkLighterFade.r;
double colSecDarkLigG = colSecDarkLighterFade.g;
double colSecDarkLigB = colSecDarkLighterFade.b;

int colSecDarkMidR = ((colSecDarkR + colSecDarkLigR) / 2).round();
int colSecDarkMidG = ((colSecDarkG + colSecDarkLigG) / 2).round();
int colSecDarkMidB = ((colSecDarkB + colSecDarkLigB) / 2).round();
