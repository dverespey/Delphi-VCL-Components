unit AMSMarqueeControl_TLB;

// ************************************************************************ //
// WARNING                                                                    
// -------                                                                    
// The types declared in this file were generated from data read from a       
// Type Library. If this type library is explicitly or indirectly (via        
// another type library referring to this type library) re-imported, or the   
// 'Refresh' command of the Type Library Editor activated while editing the   
// Type Library, the contents of this file will be regenerated and all        
// manual modifications will be lost.                                         
// ************************************************************************ //

// PASTLWTR : 1.2
// File generated on 10/4/2006 1:15:02 PM from Type Library described below.

// ************************************************************************  //
// Type Lib: C:\Program Files\Adaptive Micro Systems\Alpha Marquee Control\AMSMarqueeControl.ocx (1)
// LIBID: {3DCBD043-E862-11D3-855F-006008B7A398}
// LCID: 0
// Helpfile: 
// HelpString: AMS Marquee Control
// DepndLst: 
//   (1) v2.0 stdole, (C:\WINDOWS\system32\STDOLE2.TLB)
// ************************************************************************ //
{$TYPEDADDRESS OFF} // Unit must be compiled without type-checked pointers. 
{$WARN SYMBOL_PLATFORM OFF}
{$WRITEABLECONST ON}
{$VARPROPSETTER ON}
interface

uses Windows, ActiveX, Classes, Graphics, OleCtrls, OleServer, StdVCL, Variants;
  


// *********************************************************************//
// GUIDS declared in the TypeLibrary. Following prefixes are used:        
//   Type Libraries     : LIBID_xxxx                                      
//   CoClasses          : CLASS_xxxx                                      
//   DISPInterfaces     : DIID_xxxx                                       
//   Non-DISP interfaces: IID_xxxx                                        
// *********************************************************************//
const
  // TypeLibrary Major and minor versions
  AMSMarqueeControlMajorVersion = 4;
  AMSMarqueeControlMinorVersion = 0;

  LIBID_AMSMarqueeControl: TGUID = '{3DCBD043-E862-11D3-855F-006008B7A398}';

  IID__Marquee: TGUID = '{56FAFEDD-9A03-4680-9729-F84F8A8F477D}';
  DIID___Marquee: TGUID = '{E2D05CFC-6D9C-4A7C-8D12-38395CAA10C6}';
  IID__ppgCommunication: TGUID = '{61195E7B-436C-45DB-82D5-5BA63D61C36C}';
  CLASS_ppgCommunication: TGUID = '{3DCBD052-E862-11D3-855F-006008B7A398}';
  IID__ppgAbout: TGUID = '{EE4DEF6B-1430-4260-B7E0-5EE68ED861EB}';
  CLASS_ppgAbout: TGUID = '{3DCBD055-E862-11D3-855F-006008B7A398}';
  IID__ppgMarquee: TGUID = '{D216CA7D-451A-4887-BF54-D91C04D5E473}';
  CLASS_ppgMarquee: TGUID = '{3DCBD057-E862-11D3-855F-006008B7A398}';
  CLASS_Marquee: TGUID = '{3DCBD045-E862-11D3-855F-006008B7A398}';

// *********************************************************************//
// Declaration of Enumerations defined in Type Library                    
// *********************************************************************//
// Constants for enum amsFlashEnum
type
  amsFlashEnum = TOleEnum;
const
  amsFlashOff = $00000000;
  amsFlashOn = $00000001;

// Constants for enum amsStateEnum
type
  amsStateEnum = TOleEnum;
const
  amsStateTemplate = $00000000;
  amsStateTextString = $00000001;
  amsStateAlarm = $00000002;

// Constants for enum amsColorsEnum
type
  amsColorsEnum = TOleEnum;
const
  amsColorAutoColor = $00000000;
  amsColorRed = $00000001;
  amsColorGreen = $00000002;
  amsColorAmber = $00000003;
  amsColorDimRed = $00000004;
  amsColorDimGreen = $00000005;
  amsColorBrown = $00000006;
  amsColorOrange = $00000007;
  amsColorYellow = $00000008;
  amsColorRainbow1 = $00000009;
  amsColorRainbow2 = $0000000A;
  amsColorMix = $0000000B;

// Constants for enum amsFontEnum
type
  amsFontEnum = TOleEnum;
const
  amsFontS5 = $00000000;
  amsFontS7 = $00000001;
  amsFontF7 = $00000002;
  amsFontS10 = $00000003;
  amsFontFFull = $00000004;
  amsFontSFull = $00000005;

// Constants for enum amsSpeedEnum
type
  amsSpeedEnum = TOleEnum;
const
  amsSpeed1 = $00000001;
  amsSpeed2 = $00000002;
  amsSpeed3 = $00000003;
  amsSpeed4 = $00000004;
  amsSpeed5 = $00000005;

// Constants for enum amsPositionEnum
type
  amsPositionEnum = TOleEnum;
const
  amsPositionFill = $00000000;
  amsPositionTop = $00000001;
  amsPositionMiddle = $00000002;
  amsPositionBottom = $00000003;

// Constants for enum amsModeEnum
type
  amsModeEnum = TOleEnum;
const
  amsModeAutoMode = $00000000;
  amsModeRotate = $00000001;
  amsModeHold = $00000002;
  amsModeFlash = $00000003;
  amsModeRollUp = $00000004;
  amsModeRollDown = $00000005;
  amsModeRollLeft = $00000006;
  amsModeRollRight = $00000007;
  amsModeWipeUp = $00000008;
  amsModeWipeDown = $00000009;
  amsModeWipeLeft = $0000000A;
  amsModeWipeRight = $0000000B;
  amsModeScroll = $0000000C;
  amsModeRollIn = $0000000D;
  amsModeRollOut = $0000000E;
  amsModeWipeIn = $0000000F;
  amsModeWipeOut = $00000010;
  amsModeCompressedRotate = $00000011;

// Constants for enum amsSpecialEnum
type
  amsSpecialEnum = TOleEnum;
const
  amsSpecialTwinkle = $00000000;
  amsSpecialSparkle = $00000001;
  amsSpecialSnow = $00000002;
  amsSpecialInterlock = $00000003;
  amsSpecialSwitch = $00000004;
  amsSpecialSlide = $00000005;
  amsSpecialSpray = $00000006;
  amsSpecialStarburst = $00000007;

type

// *********************************************************************//
// Forward declaration of types defined in TypeLibrary                    
// *********************************************************************//
  _Marquee = interface;
  _MarqueeDisp = dispinterface;
  __Marquee = dispinterface;
  _ppgCommunication = interface;
  _ppgCommunicationDisp = dispinterface;
  _ppgAbout = interface;
  _ppgAboutDisp = dispinterface;
  _ppgMarquee = interface;
  _ppgMarqueeDisp = dispinterface;

// *********************************************************************//
// Declaration of CoClasses defined in Type Library                       
// (NOTE: Here we map each CoClass to its Default Interface)              
// *********************************************************************//
  ppgCommunication = _ppgCommunication;
  ppgAbout = _ppgAbout;
  ppgMarquee = _ppgMarquee;
  Marquee = _Marquee;


// *********************************************************************//
// Declaration of structures, unions and aliases.                         
// *********************************************************************//
  amsAlarmType = packed record
    tKey: WideString;
    tAscii: WideString;
  end;


// *********************************************************************//
// Interface: _Marquee
// Flags:     (4560) Hidden Dual NonExtensible OleAutomation Dispatchable
// GUID:      {56FAFEDD-9A03-4680-9729-F84F8A8F477D}
// *********************************************************************//
  _Marquee = interface(IDispatch)
    ['{56FAFEDD-9A03-4680-9729-F84F8A8F477D}']
    procedure GhostMethod__Marquee_28_1; safecall;
    procedure GhostMethod__Marquee_32_2; safecall;
    procedure GhostMethod__Marquee_36_3; safecall;
    procedure GhostMethod__Marquee_40_4; safecall;
    procedure GhostMethod__Marquee_44_5; safecall;
    procedure GhostMethod__Marquee_48_6; safecall;
    procedure GhostMethod__Marquee_52_7; safecall;
    procedure GhostMethod__Marquee_56_8; safecall;
    procedure GhostMethod__Marquee_60_9; safecall;
    procedure GhostMethod__Marquee_64_10; safecall;
    procedure GhostMethod__Marquee_68_11; safecall;
    procedure GhostMethod__Marquee_72_12; safecall;
    procedure GhostMethod__Marquee_76_13; safecall;
    procedure GhostMethod__Marquee_80_14; safecall;
    procedure GhostMethod__Marquee_84_15; safecall;
    procedure GhostMethod__Marquee_88_16; safecall;
    procedure GhostMethod__Marquee_92_17; safecall;
    procedure GhostMethod__Marquee_96_18; safecall;
    procedure GhostMethod__Marquee_100_19; safecall;
    procedure GhostMethod__Marquee_104_20; safecall;
    procedure GhostMethod__Marquee_108_21; safecall;
    procedure GhostMethod__Marquee_112_22; safecall;
    procedure GhostMethod__Marquee_116_23; safecall;
    procedure GhostMethod__Marquee_120_24; safecall;
    procedure GhostMethod__Marquee_124_25; safecall;
    procedure GhostMethod__Marquee_128_26; safecall;
    procedure GhostMethod__Marquee_132_27; safecall;
    procedure GhostMethod__Marquee_136_28; safecall;
    procedure GhostMethod__Marquee_140_29; safecall;
    procedure GhostMethod__Marquee_144_30; safecall;
    procedure GhostMethod__Marquee_148_31; safecall;
    procedure GhostMethod__Marquee_152_32; safecall;
    procedure GhostMethod__Marquee_156_33; safecall;
    procedure GhostMethod__Marquee_160_34; safecall;
    procedure GhostMethod__Marquee_164_35; safecall;
    procedure GhostMethod__Marquee_168_36; safecall;
    procedure GhostMethod__Marquee_172_37; safecall;
    procedure GhostMethod__Marquee_176_38; safecall;
    procedure GhostMethod__Marquee_180_39; safecall;
    procedure GhostMethod__Marquee_184_40; safecall;
    procedure GhostMethod__Marquee_188_41; safecall;
    procedure GhostMethod__Marquee_192_42; safecall;
    procedure GhostMethod__Marquee_196_43; safecall;
    procedure GhostMethod__Marquee_200_44; safecall;
    procedure GhostMethod__Marquee_204_45; safecall;
    procedure GhostMethod__Marquee_208_46; safecall;
    procedure GhostMethod__Marquee_212_47; safecall;
    procedure GhostMethod__Marquee_216_48; safecall;
    procedure GhostMethod__Marquee_220_49; safecall;
    procedure GhostMethod__Marquee_224_50; safecall;
    procedure GhostMethod__Marquee_228_51; safecall;
    procedure GhostMethod__Marquee_232_52; safecall;
    procedure GhostMethod__Marquee_236_53; safecall;
    procedure GhostMethod__Marquee_240_54; safecall;
    procedure GhostMethod__Marquee_244_55; safecall;
    procedure GhostMethod__Marquee_248_56; safecall;
    procedure GhostMethod__Marquee_252_57; safecall;
    procedure GhostMethod__Marquee_256_58; safecall;
    procedure GhostMethod__Marquee_260_59; safecall;
    procedure GhostMethod__Marquee_264_60; safecall;
    procedure GhostMethod__Marquee_268_61; safecall;
    procedure GhostMethod__Marquee_272_62; safecall;
    procedure GhostMethod__Marquee_276_63; safecall;
    procedure GhostMethod__Marquee_280_64; safecall;
    procedure GhostMethod__Marquee_284_65; safecall;
    procedure GhostMethod__Marquee_288_66; safecall;
    procedure GhostMethod__Marquee_292_67; safecall;
    procedure GhostMethod__Marquee_296_68; safecall;
    procedure GhostMethod__Marquee_300_69; safecall;
    procedure GhostMethod__Marquee_304_70; safecall;
    procedure GhostMethod__Marquee_308_71; safecall;
    procedure GhostMethod__Marquee_312_72; safecall;
    procedure GhostMethod__Marquee_316_73; safecall;
    procedure GhostMethod__Marquee_320_74; safecall;
    procedure GhostMethod__Marquee_324_75; safecall;
    procedure GhostMethod__Marquee_328_76; safecall;
    procedure GhostMethod__Marquee_332_77; safecall;
    procedure GhostMethod__Marquee_336_78; safecall;
    procedure GhostMethod__Marquee_340_79; safecall;
    procedure GhostMethod__Marquee_344_80; safecall;
    procedure GhostMethod__Marquee_348_81; safecall;
    procedure GhostMethod__Marquee_352_82; safecall;
    procedure GhostMethod__Marquee_356_83; safecall;
    procedure GhostMethod__Marquee_360_84; safecall;
    procedure GhostMethod__Marquee_364_85; safecall;
    procedure GhostMethod__Marquee_368_86; safecall;
    procedure GhostMethod__Marquee_372_87; safecall;
    procedure GhostMethod__Marquee_376_88; safecall;
    procedure GhostMethod__Marquee_380_89; safecall;
    procedure GhostMethod__Marquee_384_90; safecall;
    procedure GhostMethod__Marquee_388_91; safecall;
    procedure GhostMethod__Marquee_392_92; safecall;
    procedure GhostMethod__Marquee_396_93; safecall;
    procedure GhostMethod__Marquee_400_94; safecall;
    procedure GhostMethod__Marquee_404_95; safecall;
    procedure GhostMethod__Marquee_408_96; safecall;
    procedure GhostMethod__Marquee_412_97; safecall;
    procedure GhostMethod__Marquee_416_98; safecall;
    procedure GhostMethod__Marquee_420_99; safecall;
    procedure GhostMethod__Marquee_424_100; safecall;
    procedure GhostMethod__Marquee_428_101; safecall;
    procedure GhostMethod__Marquee_432_102; safecall;
    procedure GhostMethod__Marquee_436_103; safecall;
    procedure GhostMethod__Marquee_440_104; safecall;
    procedure GhostMethod__Marquee_444_105; safecall;
    procedure GhostMethod__Marquee_448_106; safecall;
    procedure GhostMethod__Marquee_452_107; safecall;
    procedure GhostMethod__Marquee_456_108; safecall;
    procedure GhostMethod__Marquee_460_109; safecall;
    procedure GhostMethod__Marquee_464_110; safecall;
    procedure GhostMethod__Marquee_468_111; safecall;
    procedure GhostMethod__Marquee_472_112; safecall;
    procedure GhostMethod__Marquee_476_113; safecall;
    procedure GhostMethod__Marquee_480_114; safecall;
    procedure GhostMethod__Marquee_484_115; safecall;
    procedure GhostMethod__Marquee_488_116; safecall;
    procedure GhostMethod__Marquee_492_117; safecall;
    procedure GhostMethod__Marquee_496_118; safecall;
    procedure GhostMethod__Marquee_500_119; safecall;
    procedure GhostMethod__Marquee_504_120; safecall;
    procedure GhostMethod__Marquee_508_121; safecall;
    procedure GhostMethod__Marquee_512_122; safecall;
    procedure GhostMethod__Marquee_516_123; safecall;
    procedure GhostMethod__Marquee_520_124; safecall;
    procedure GhostMethod__Marquee_524_125; safecall;
    procedure GhostMethod__Marquee_528_126; safecall;
    procedure GhostMethod__Marquee_532_127; safecall;
    procedure GhostMethod__Marquee_536_128; safecall;
    procedure GhostMethod__Marquee_540_129; safecall;
    procedure GhostMethod__Marquee_544_130; safecall;
    procedure GhostMethod__Marquee_548_131; safecall;
    procedure GhostMethod__Marquee_552_132; safecall;
    procedure GhostMethod__Marquee_556_133; safecall;
    procedure GhostMethod__Marquee_560_134; safecall;
    procedure GhostMethod__Marquee_564_135; safecall;
    procedure GhostMethod__Marquee_568_136; safecall;
    procedure GhostMethod__Marquee_572_137; safecall;
    procedure GhostMethod__Marquee_576_138; safecall;
    procedure GhostMethod__Marquee_580_139; safecall;
    procedure GhostMethod__Marquee_584_140; safecall;
    procedure GhostMethod__Marquee_588_141; safecall;
    procedure GhostMethod__Marquee_592_142; safecall;
    procedure GhostMethod__Marquee_596_143; safecall;
    procedure GhostMethod__Marquee_600_144; safecall;
    procedure GhostMethod__Marquee_604_145; safecall;
    procedure GhostMethod__Marquee_608_146; safecall;
    procedure GhostMethod__Marquee_612_147; safecall;
    procedure GhostMethod__Marquee_616_148; safecall;
    procedure GhostMethod__Marquee_620_149; safecall;
    procedure GhostMethod__Marquee_624_150; safecall;
    procedure GhostMethod__Marquee_628_151; safecall;
    procedure GhostMethod__Marquee_632_152; safecall;
    procedure GhostMethod__Marquee_636_153; safecall;
    procedure GhostMethod__Marquee_640_154; safecall;
    procedure GhostMethod__Marquee_644_155; safecall;
    procedure GhostMethod__Marquee_648_156; safecall;
    procedure GhostMethod__Marquee_652_157; safecall;
    procedure GhostMethod__Marquee_656_158; safecall;
    procedure GhostMethod__Marquee_660_159; safecall;
    procedure GhostMethod__Marquee_664_160; safecall;
    procedure GhostMethod__Marquee_668_161; safecall;
    procedure GhostMethod__Marquee_672_162; safecall;
    procedure GhostMethod__Marquee_676_163; safecall;
    procedure GhostMethod__Marquee_680_164; safecall;
    procedure GhostMethod__Marquee_684_165; safecall;
    procedure GhostMethod__Marquee_688_166; safecall;
    procedure GhostMethod__Marquee_692_167; safecall;
    procedure GhostMethod__Marquee_696_168; safecall;
    procedure GhostMethod__Marquee_700_169; safecall;
    procedure GhostMethod__Marquee_704_170; safecall;
    procedure GhostMethod__Marquee_708_171; safecall;
    procedure GhostMethod__Marquee_712_172; safecall;
    procedure GhostMethod__Marquee_716_173; safecall;
    procedure GhostMethod__Marquee_720_174; safecall;
    procedure GhostMethod__Marquee_724_175; safecall;
    procedure GhostMethod__Marquee_728_176; safecall;
    procedure GhostMethod__Marquee_732_177; safecall;
    procedure GhostMethod__Marquee_736_178; safecall;
    procedure GhostMethod__Marquee_740_179; safecall;
    procedure GhostMethod__Marquee_744_180; safecall;
    procedure GhostMethod__Marquee_748_181; safecall;
    procedure GhostMethod__Marquee_752_182; safecall;
    procedure GhostMethod__Marquee_756_183; safecall;
    procedure GhostMethod__Marquee_760_184; safecall;
    procedure GhostMethod__Marquee_764_185; safecall;
    procedure GhostMethod__Marquee_768_186; safecall;
    procedure GhostMethod__Marquee_772_187; safecall;
    procedure GhostMethod__Marquee_776_188; safecall;
    procedure GhostMethod__Marquee_780_189; safecall;
    procedure GhostMethod__Marquee_784_190; safecall;
    procedure GhostMethod__Marquee_788_191; safecall;
    procedure GhostMethod__Marquee_792_192; safecall;
    procedure GhostMethod__Marquee_796_193; safecall;
    procedure GhostMethod__Marquee_800_194; safecall;
    procedure GhostMethod__Marquee_804_195; safecall;
    procedure GhostMethod__Marquee_808_196; safecall;
    procedure GhostMethod__Marquee_812_197; safecall;
    procedure GhostMethod__Marquee_816_198; safecall;
    procedure GhostMethod__Marquee_820_199; safecall;
    procedure GhostMethod__Marquee_824_200; safecall;
    procedure GhostMethod__Marquee_828_201; safecall;
    procedure GhostMethod__Marquee_832_202; safecall;
    procedure GhostMethod__Marquee_836_203; safecall;
    procedure GhostMethod__Marquee_840_204; safecall;
    procedure GhostMethod__Marquee_844_205; safecall;
    procedure GhostMethod__Marquee_848_206; safecall;
    procedure GhostMethod__Marquee_852_207; safecall;
    procedure GhostMethod__Marquee_856_208; safecall;
    procedure GhostMethod__Marquee_860_209; safecall;
    procedure GhostMethod__Marquee_864_210; safecall;
    procedure GhostMethod__Marquee_868_211; safecall;
    procedure GhostMethod__Marquee_872_212; safecall;
    procedure GhostMethod__Marquee_876_213; safecall;
    procedure GhostMethod__Marquee_880_214; safecall;
    procedure GhostMethod__Marquee_884_215; safecall;
    procedure GhostMethod__Marquee_888_216; safecall;
    procedure GhostMethod__Marquee_892_217; safecall;
    procedure GhostMethod__Marquee_896_218; safecall;
    procedure GhostMethod__Marquee_900_219; safecall;
    procedure GhostMethod__Marquee_904_220; safecall;
    procedure GhostMethod__Marquee_908_221; safecall;
    procedure GhostMethod__Marquee_912_222; safecall;
    procedure GhostMethod__Marquee_916_223; safecall;
    procedure GhostMethod__Marquee_920_224; safecall;
    procedure GhostMethod__Marquee_924_225; safecall;
    procedure GhostMethod__Marquee_928_226; safecall;
    procedure GhostMethod__Marquee_932_227; safecall;
    procedure GhostMethod__Marquee_936_228; safecall;
    procedure GhostMethod__Marquee_940_229; safecall;
    procedure GhostMethod__Marquee_944_230; safecall;
    procedure GhostMethod__Marquee_948_231; safecall;
    procedure GhostMethod__Marquee_952_232; safecall;
    procedure GhostMethod__Marquee_956_233; safecall;
    procedure GhostMethod__Marquee_960_234; safecall;
    procedure GhostMethod__Marquee_964_235; safecall;
    procedure GhostMethod__Marquee_968_236; safecall;
    procedure GhostMethod__Marquee_972_237; safecall;
    procedure GhostMethod__Marquee_976_238; safecall;
    procedure GhostMethod__Marquee_980_239; safecall;
    procedure GhostMethod__Marquee_984_240; safecall;
    procedure GhostMethod__Marquee_988_241; safecall;
    procedure GhostMethod__Marquee_992_242; safecall;
    procedure GhostMethod__Marquee_996_243; safecall;
    procedure GhostMethod__Marquee_1000_244; safecall;
    procedure GhostMethod__Marquee_1004_245; safecall;
    procedure GhostMethod__Marquee_1008_246; safecall;
    procedure GhostMethod__Marquee_1012_247; safecall;
    procedure GhostMethod__Marquee_1016_248; safecall;
    procedure GhostMethod__Marquee_1020_249; safecall;
    procedure GhostMethod__Marquee_1024_250; safecall;
    procedure GhostMethod__Marquee_1028_251; safecall;
    procedure GhostMethod__Marquee_1032_252; safecall;
    procedure GhostMethod__Marquee_1036_253; safecall;
    procedure GhostMethod__Marquee_1040_254; safecall;
    procedure GhostMethod__Marquee_1044_255; safecall;
    procedure GhostMethod__Marquee_1048_256; safecall;
    procedure GhostMethod__Marquee_1052_257; safecall;
    procedure GhostMethod__Marquee_1056_258; safecall;
    procedure GhostMethod__Marquee_1060_259; safecall;
    procedure GhostMethod__Marquee_1064_260; safecall;
    procedure GhostMethod__Marquee_1068_261; safecall;
    procedure GhostMethod__Marquee_1072_262; safecall;
    procedure GhostMethod__Marquee_1076_263; safecall;
    procedure GhostMethod__Marquee_1080_264; safecall;
    procedure GhostMethod__Marquee_1084_265; safecall;
    procedure GhostMethod__Marquee_1088_266; safecall;
    procedure GhostMethod__Marquee_1092_267; safecall;
    procedure GhostMethod__Marquee_1096_268; safecall;
    procedure GhostMethod__Marquee_1100_269; safecall;
    procedure GhostMethod__Marquee_1104_270; safecall;
    procedure GhostMethod__Marquee_1108_271; safecall;
    procedure GhostMethod__Marquee_1112_272; safecall;
    procedure GhostMethod__Marquee_1116_273; safecall;
    procedure GhostMethod__Marquee_1120_274; safecall;
    procedure GhostMethod__Marquee_1124_275; safecall;
    procedure GhostMethod__Marquee_1128_276; safecall;
    procedure GhostMethod__Marquee_1132_277; safecall;
    procedure GhostMethod__Marquee_1136_278; safecall;
    procedure GhostMethod__Marquee_1140_279; safecall;
    procedure GhostMethod__Marquee_1144_280; safecall;
    procedure GhostMethod__Marquee_1148_281; safecall;
    procedure GhostMethod__Marquee_1152_282; safecall;
    procedure GhostMethod__Marquee_1156_283; safecall;
    procedure GhostMethod__Marquee_1160_284; safecall;
    procedure GhostMethod__Marquee_1164_285; safecall;
    procedure GhostMethod__Marquee_1168_286; safecall;
    procedure GhostMethod__Marquee_1172_287; safecall;
    procedure GhostMethod__Marquee_1176_288; safecall;
    procedure GhostMethod__Marquee_1180_289; safecall;
    procedure GhostMethod__Marquee_1184_290; safecall;
    procedure GhostMethod__Marquee_1188_291; safecall;
    procedure GhostMethod__Marquee_1192_292; safecall;
    procedure GhostMethod__Marquee_1196_293; safecall;
    procedure GhostMethod__Marquee_1200_294; safecall;
    procedure GhostMethod__Marquee_1204_295; safecall;
    procedure GhostMethod__Marquee_1208_296; safecall;
    procedure GhostMethod__Marquee_1212_297; safecall;
    procedure GhostMethod__Marquee_1216_298; safecall;
    procedure GhostMethod__Marquee_1220_299; safecall;
    procedure GhostMethod__Marquee_1224_300; safecall;
    procedure GhostMethod__Marquee_1228_301; safecall;
    procedure GhostMethod__Marquee_1232_302; safecall;
    procedure GhostMethod__Marquee_1236_303; safecall;
    procedure GhostMethod__Marquee_1240_304; safecall;
    procedure GhostMethod__Marquee_1244_305; safecall;
    procedure GhostMethod__Marquee_1248_306; safecall;
    procedure GhostMethod__Marquee_1252_307; safecall;
    procedure GhostMethod__Marquee_1256_308; safecall;
    procedure GhostMethod__Marquee_1260_309; safecall;
    procedure GhostMethod__Marquee_1264_310; safecall;
    procedure GhostMethod__Marquee_1268_311; safecall;
    procedure GhostMethod__Marquee_1272_312; safecall;
    procedure GhostMethod__Marquee_1276_313; safecall;
    procedure GhostMethod__Marquee_1280_314; safecall;
    procedure GhostMethod__Marquee_1284_315; safecall;
    procedure GhostMethod__Marquee_1288_316; safecall;
    procedure GhostMethod__Marquee_1292_317; safecall;
    procedure GhostMethod__Marquee_1296_318; safecall;
    procedure GhostMethod__Marquee_1300_319; safecall;
    procedure GhostMethod__Marquee_1304_320; safecall;
    procedure GhostMethod__Marquee_1308_321; safecall;
    procedure GhostMethod__Marquee_1312_322; safecall;
    procedure GhostMethod__Marquee_1316_323; safecall;
    procedure GhostMethod__Marquee_1320_324; safecall;
    procedure GhostMethod__Marquee_1324_325; safecall;
    procedure GhostMethod__Marquee_1328_326; safecall;
    procedure GhostMethod__Marquee_1332_327; safecall;
    procedure GhostMethod__Marquee_1336_328; safecall;
    procedure GhostMethod__Marquee_1340_329; safecall;
    procedure GhostMethod__Marquee_1344_330; safecall;
    procedure GhostMethod__Marquee_1348_331; safecall;
    procedure GhostMethod__Marquee_1352_332; safecall;
    procedure GhostMethod__Marquee_1356_333; safecall;
    procedure GhostMethod__Marquee_1360_334; safecall;
    procedure GhostMethod__Marquee_1364_335; safecall;
    procedure GhostMethod__Marquee_1368_336; safecall;
    procedure GhostMethod__Marquee_1372_337; safecall;
    procedure GhostMethod__Marquee_1376_338; safecall;
    procedure GhostMethod__Marquee_1380_339; safecall;
    procedure GhostMethod__Marquee_1384_340; safecall;
    procedure GhostMethod__Marquee_1388_341; safecall;
    procedure GhostMethod__Marquee_1392_342; safecall;
    procedure GhostMethod__Marquee_1396_343; safecall;
    procedure GhostMethod__Marquee_1400_344; safecall;
    procedure GhostMethod__Marquee_1404_345; safecall;
    procedure GhostMethod__Marquee_1408_346; safecall;
    procedure GhostMethod__Marquee_1412_347; safecall;
    procedure GhostMethod__Marquee_1416_348; safecall;
    procedure GhostMethod__Marquee_1420_349; safecall;
    procedure GhostMethod__Marquee_1424_350; safecall;
    procedure GhostMethod__Marquee_1428_351; safecall;
    procedure GhostMethod__Marquee_1432_352; safecall;
    procedure GhostMethod__Marquee_1436_353; safecall;
    procedure GhostMethod__Marquee_1440_354; safecall;
    procedure GhostMethod__Marquee_1444_355; safecall;
    procedure GhostMethod__Marquee_1448_356; safecall;
    procedure GhostMethod__Marquee_1452_357; safecall;
    procedure GhostMethod__Marquee_1456_358; safecall;
    procedure GhostMethod__Marquee_1460_359; safecall;
    procedure GhostMethod__Marquee_1464_360; safecall;
    procedure GhostMethod__Marquee_1468_361; safecall;
    procedure GhostMethod__Marquee_1472_362; safecall;
    procedure GhostMethod__Marquee_1476_363; safecall;
    procedure GhostMethod__Marquee_1480_364; safecall;
    procedure GhostMethod__Marquee_1484_365; safecall;
    procedure GhostMethod__Marquee_1488_366; safecall;
    procedure GhostMethod__Marquee_1492_367; safecall;
    procedure GhostMethod__Marquee_1496_368; safecall;
    procedure GhostMethod__Marquee_1500_369; safecall;
    procedure GhostMethod__Marquee_1504_370; safecall;
    procedure GhostMethod__Marquee_1508_371; safecall;
    procedure GhostMethod__Marquee_1512_372; safecall;
    procedure GhostMethod__Marquee_1516_373; safecall;
    procedure GhostMethod__Marquee_1520_374; safecall;
    procedure GhostMethod__Marquee_1524_375; safecall;
    procedure GhostMethod__Marquee_1528_376; safecall;
    procedure GhostMethod__Marquee_1532_377; safecall;
    procedure GhostMethod__Marquee_1536_378; safecall;
    procedure GhostMethod__Marquee_1540_379; safecall;
    procedure GhostMethod__Marquee_1544_380; safecall;
    procedure GhostMethod__Marquee_1548_381; safecall;
    procedure GhostMethod__Marquee_1552_382; safecall;
    procedure GhostMethod__Marquee_1556_383; safecall;
    procedure GhostMethod__Marquee_1560_384; safecall;
    procedure GhostMethod__Marquee_1564_385; safecall;
    procedure GhostMethod__Marquee_1568_386; safecall;
    procedure GhostMethod__Marquee_1572_387; safecall;
    procedure GhostMethod__Marquee_1576_388; safecall;
    procedure GhostMethod__Marquee_1580_389; safecall;
    procedure GhostMethod__Marquee_1584_390; safecall;
    procedure GhostMethod__Marquee_1588_391; safecall;
    procedure GhostMethod__Marquee_1592_392; safecall;
    procedure GhostMethod__Marquee_1596_393; safecall;
    procedure GhostMethod__Marquee_1600_394; safecall;
    procedure GhostMethod__Marquee_1604_395; safecall;
    procedure GhostMethod__Marquee_1608_396; safecall;
    procedure GhostMethod__Marquee_1612_397; safecall;
    procedure GhostMethod__Marquee_1616_398; safecall;
    procedure GhostMethod__Marquee_1620_399; safecall;
    procedure GhostMethod__Marquee_1624_400; safecall;
    procedure GhostMethod__Marquee_1628_401; safecall;
    procedure GhostMethod__Marquee_1632_402; safecall;
    procedure GhostMethod__Marquee_1636_403; safecall;
    procedure GhostMethod__Marquee_1640_404; safecall;
    procedure GhostMethod__Marquee_1644_405; safecall;
    procedure GhostMethod__Marquee_1648_406; safecall;
    procedure GhostMethod__Marquee_1652_407; safecall;
    procedure GhostMethod__Marquee_1656_408; safecall;
    procedure GhostMethod__Marquee_1660_409; safecall;
    procedure GhostMethod__Marquee_1664_410; safecall;
    procedure GhostMethod__Marquee_1668_411; safecall;
    procedure GhostMethod__Marquee_1672_412; safecall;
    procedure GhostMethod__Marquee_1676_413; safecall;
    procedure GhostMethod__Marquee_1680_414; safecall;
    procedure GhostMethod__Marquee_1684_415; safecall;
    procedure GhostMethod__Marquee_1688_416; safecall;
    procedure GhostMethod__Marquee_1692_417; safecall;
    procedure GhostMethod__Marquee_1696_418; safecall;
    procedure GhostMethod__Marquee_1700_419; safecall;
    procedure GhostMethod__Marquee_1704_420; safecall;
    procedure GhostMethod__Marquee_1708_421; safecall;
    procedure GhostMethod__Marquee_1712_422; safecall;
    procedure GhostMethod__Marquee_1716_423; safecall;
    procedure GhostMethod__Marquee_1720_424; safecall;
    procedure GhostMethod__Marquee_1724_425; safecall;
    procedure GhostMethod__Marquee_1728_426; safecall;
    procedure GhostMethod__Marquee_1732_427; safecall;
    procedure GhostMethod__Marquee_1736_428; safecall;
    procedure GhostMethod__Marquee_1740_429; safecall;
    procedure GhostMethod__Marquee_1744_430; safecall;
    procedure GhostMethod__Marquee_1748_431; safecall;
    procedure GhostMethod__Marquee_1752_432; safecall;
    procedure GhostMethod__Marquee_1756_433; safecall;
    procedure GhostMethod__Marquee_1760_434; safecall;
    procedure GhostMethod__Marquee_1764_435; safecall;
    procedure GhostMethod__Marquee_1768_436; safecall;
    procedure GhostMethod__Marquee_1772_437; safecall;
    procedure GhostMethod__Marquee_1776_438; safecall;
    procedure GhostMethod__Marquee_1780_439; safecall;
    procedure GhostMethod__Marquee_1784_440; safecall;
    procedure GhostMethod__Marquee_1788_441; safecall;
    procedure GhostMethod__Marquee_1792_442; safecall;
    procedure GhostMethod__Marquee_1796_443; safecall;
    procedure GhostMethod__Marquee_1800_444; safecall;
    procedure GhostMethod__Marquee_1804_445; safecall;
    procedure GhostMethod__Marquee_1808_446; safecall;
    procedure GhostMethod__Marquee_1812_447; safecall;
    procedure GhostMethod__Marquee_1816_448; safecall;
    procedure GhostMethod__Marquee_1820_449; safecall;
    procedure GhostMethod__Marquee_1824_450; safecall;
    procedure GhostMethod__Marquee_1828_451; safecall;
    procedure GhostMethod__Marquee_1832_452; safecall;
    procedure GhostMethod__Marquee_1836_453; safecall;
    procedure GhostMethod__Marquee_1840_454; safecall;
    procedure GhostMethod__Marquee_1844_455; safecall;
    procedure GhostMethod__Marquee_1848_456; safecall;
    procedure GhostMethod__Marquee_1852_457; safecall;
    procedure GhostMethod__Marquee_1856_458; safecall;
    procedure GhostMethod__Marquee_1860_459; safecall;
    procedure GhostMethod__Marquee_1864_460; safecall;
    procedure GhostMethod__Marquee_1868_461; safecall;
    procedure GhostMethod__Marquee_1872_462; safecall;
    procedure GhostMethod__Marquee_1876_463; safecall;
    procedure GhostMethod__Marquee_1880_464; safecall;
    procedure GhostMethod__Marquee_1884_465; safecall;
    procedure GhostMethod__Marquee_1888_466; safecall;
    procedure GhostMethod__Marquee_1892_467; safecall;
    procedure GhostMethod__Marquee_1896_468; safecall;
    procedure GhostMethod__Marquee_1900_469; safecall;
    procedure GhostMethod__Marquee_1904_470; safecall;
    procedure GhostMethod__Marquee_1908_471; safecall;
    procedure GhostMethod__Marquee_1912_472; safecall;
    procedure GhostMethod__Marquee_1916_473; safecall;
    procedure GhostMethod__Marquee_1920_474; safecall;
    procedure GhostMethod__Marquee_1924_475; safecall;
    procedure GhostMethod__Marquee_1928_476; safecall;
    procedure GhostMethod__Marquee_1932_477; safecall;
    procedure GhostMethod__Marquee_1936_478; safecall;
    procedure GhostMethod__Marquee_1940_479; safecall;
    procedure GhostMethod__Marquee_1944_480; safecall;
    procedure GhostMethod__Marquee_1948_481; safecall;
    procedure GhostMethod__Marquee_1952_482; safecall;
    function AlarmAdd: WordBool; safecall;
    function AlarmAcknowledge: WordBool; safecall;
    function AlarmAcknowledgeAll: WordBool; safecall;
    function ChangeMode(const p_tNewMode: WideString): WordBool; safecall;
    function Clear: WordBool; safecall;
    function Initialize(p_iStringSizeInBytes: Smallint): WordBool; safecall;
    function InitializeAdv(p_iStringSizeInBytes: Smallint; var p_fOpenCloseIPPort: WordBool): WordBool; safecall;
    function QuickDisplay(const p_tText: WideString; const p_tColor: WideString; 
                          const p_tFont: WideString; const p_tMode: WideString; 
                          const p_tSpecial: WideString; const p_tPosition: WideString): WordBool; safecall;
    function QuickDisplayAdv(const p_tText: WideString; const p_tColor: WideString; 
                             const p_tFont: WideString; const p_tDoublehigh: WideString; 
                             const p_tMode: WideString; const p_tSpecial: WideString; 
                             const p_tPosition: WideString): WordBool; safecall;
    function Reset: WordBool; safecall;
    function ResetCommunication: WordBool; safecall;
    function UpdateVariable(const p_tName: WideString; const p_tValue: WideString): WordBool; safecall;
    function UpdateVariableAdv(const p_tName: WideString; const p_tValue: WideString; 
                               const p_tColor: WideString; p_iFlash: Smallint): WordBool; safecall;
    function Get_MessageFile: WideString; safecall;
    procedure Set_MessageFile(const Param1: WideString); safecall;
    function Get_TemplateName: WideString; safecall;
    procedure Set_TemplateName(const Param1: WideString); safecall;
    function Get_StringName: WideString; safecall;
    procedure Set_StringName(const Param1: WideString); safecall;
    function Get_AlarmName: WideString; safecall;
    procedure Set_AlarmName(const Param1: WideString); safecall;
    function Get_MarqueeConnectMode: Byte; safecall;
    procedure Set_MarqueeConnectMode(Param1: Byte); safecall;
    function Get_MarqueeDisplayMode: Byte; safecall;
    procedure Set_MarqueeDisplayMode(Param1: Byte); safecall;
    function Get_MarqueeType: Byte; safecall;
    procedure Set_MarqueeType(Param1: Byte); safecall;
    function Get_MarqueeAddress: WideString; safecall;
    procedure Set_MarqueeAddress(const Param1: WideString); safecall;
    function Get_MarqueeLogFile: WideString; safecall;
    procedure Set_MarqueeLogFile(const Param1: WideString); safecall;
    function Get_SerialComPort: Byte; safecall;
    procedure Set_SerialComPort(Param1: Byte); safecall;
    function Get_SerialBaudRate: Integer; safecall;
    procedure Set_SerialBaudRate(Param1: Integer); safecall;
    function Get_SerialParity: WideString; safecall;
    procedure Set_SerialParity(const Param1: WideString); safecall;
    function Get_SerialDataBits: Byte; safecall;
    procedure Set_SerialDataBits(Param1: Byte); safecall;
    function Get_SerialStopBits: Byte; safecall;
    procedure Set_SerialStopBits(Param1: Byte); safecall;
    function Get_NetworkAddress: WideString; safecall;
    procedure Set_NetworkAddress(const Param1: WideString); safecall;
    function Get_NetworkPort: Smallint; safecall;
    procedure Set_NetworkPort(Param1: Smallint); safecall;
    function GetSocketState: WideString; safecall;
    property MessageFile: WideString read Get_MessageFile write Set_MessageFile;
    property TemplateName: WideString read Get_TemplateName write Set_TemplateName;
    property StringName: WideString read Get_StringName write Set_StringName;
    property AlarmName: WideString read Get_AlarmName write Set_AlarmName;
    property MarqueeConnectMode: Byte read Get_MarqueeConnectMode write Set_MarqueeConnectMode;
    property MarqueeDisplayMode: Byte read Get_MarqueeDisplayMode write Set_MarqueeDisplayMode;
    property MarqueeType: Byte read Get_MarqueeType write Set_MarqueeType;
    property MarqueeAddress: WideString read Get_MarqueeAddress write Set_MarqueeAddress;
    property MarqueeLogFile: WideString read Get_MarqueeLogFile write Set_MarqueeLogFile;
    property SerialComPort: Byte read Get_SerialComPort write Set_SerialComPort;
    property SerialBaudRate: Integer read Get_SerialBaudRate write Set_SerialBaudRate;
    property SerialParity: WideString read Get_SerialParity write Set_SerialParity;
    property SerialDataBits: Byte read Get_SerialDataBits write Set_SerialDataBits;
    property SerialStopBits: Byte read Get_SerialStopBits write Set_SerialStopBits;
    property NetworkAddress: WideString read Get_NetworkAddress write Set_NetworkAddress;
    property NetworkPort: Smallint read Get_NetworkPort write Set_NetworkPort;
  end;

// *********************************************************************//
// DispIntf:  _MarqueeDisp
// Flags:     (4560) Hidden Dual NonExtensible OleAutomation Dispatchable
// GUID:      {56FAFEDD-9A03-4680-9729-F84F8A8F477D}
// *********************************************************************//
  _MarqueeDisp = dispinterface
    ['{56FAFEDD-9A03-4680-9729-F84F8A8F477D}']
    procedure GhostMethod__Marquee_28_1; dispid 1610743808;
    procedure GhostMethod__Marquee_32_2; dispid 1610743809;
    procedure GhostMethod__Marquee_36_3; dispid 1610743810;
    procedure GhostMethod__Marquee_40_4; dispid 1610743811;
    procedure GhostMethod__Marquee_44_5; dispid 1610743812;
    procedure GhostMethod__Marquee_48_6; dispid 1610743813;
    procedure GhostMethod__Marquee_52_7; dispid 1610743814;
    procedure GhostMethod__Marquee_56_8; dispid 1610743815;
    procedure GhostMethod__Marquee_60_9; dispid 1610743816;
    procedure GhostMethod__Marquee_64_10; dispid 1610743817;
    procedure GhostMethod__Marquee_68_11; dispid 1610743818;
    procedure GhostMethod__Marquee_72_12; dispid 1610743819;
    procedure GhostMethod__Marquee_76_13; dispid 1610743820;
    procedure GhostMethod__Marquee_80_14; dispid 1610743821;
    procedure GhostMethod__Marquee_84_15; dispid 1610743822;
    procedure GhostMethod__Marquee_88_16; dispid 1610743823;
    procedure GhostMethod__Marquee_92_17; dispid 1610743824;
    procedure GhostMethod__Marquee_96_18; dispid 1610743825;
    procedure GhostMethod__Marquee_100_19; dispid 1610743826;
    procedure GhostMethod__Marquee_104_20; dispid 1610743827;
    procedure GhostMethod__Marquee_108_21; dispid 1610743828;
    procedure GhostMethod__Marquee_112_22; dispid 1610743829;
    procedure GhostMethod__Marquee_116_23; dispid 1610743830;
    procedure GhostMethod__Marquee_120_24; dispid 1610743831;
    procedure GhostMethod__Marquee_124_25; dispid 1610743832;
    procedure GhostMethod__Marquee_128_26; dispid 1610743833;
    procedure GhostMethod__Marquee_132_27; dispid 1610743834;
    procedure GhostMethod__Marquee_136_28; dispid 1610743835;
    procedure GhostMethod__Marquee_140_29; dispid 1610743836;
    procedure GhostMethod__Marquee_144_30; dispid 1610743837;
    procedure GhostMethod__Marquee_148_31; dispid 1610743838;
    procedure GhostMethod__Marquee_152_32; dispid 1610743839;
    procedure GhostMethod__Marquee_156_33; dispid 1610743840;
    procedure GhostMethod__Marquee_160_34; dispid 1610743841;
    procedure GhostMethod__Marquee_164_35; dispid 1610743842;
    procedure GhostMethod__Marquee_168_36; dispid 1610743843;
    procedure GhostMethod__Marquee_172_37; dispid 1610743844;
    procedure GhostMethod__Marquee_176_38; dispid 1610743845;
    procedure GhostMethod__Marquee_180_39; dispid 1610743846;
    procedure GhostMethod__Marquee_184_40; dispid 1610743847;
    procedure GhostMethod__Marquee_188_41; dispid 1610743848;
    procedure GhostMethod__Marquee_192_42; dispid 1610743849;
    procedure GhostMethod__Marquee_196_43; dispid 1610743850;
    procedure GhostMethod__Marquee_200_44; dispid 1610743851;
    procedure GhostMethod__Marquee_204_45; dispid 1610743852;
    procedure GhostMethod__Marquee_208_46; dispid 1610743853;
    procedure GhostMethod__Marquee_212_47; dispid 1610743854;
    procedure GhostMethod__Marquee_216_48; dispid 1610743855;
    procedure GhostMethod__Marquee_220_49; dispid 1610743856;
    procedure GhostMethod__Marquee_224_50; dispid 1610743857;
    procedure GhostMethod__Marquee_228_51; dispid 1610743858;
    procedure GhostMethod__Marquee_232_52; dispid 1610743859;
    procedure GhostMethod__Marquee_236_53; dispid 1610743860;
    procedure GhostMethod__Marquee_240_54; dispid 1610743861;
    procedure GhostMethod__Marquee_244_55; dispid 1610743862;
    procedure GhostMethod__Marquee_248_56; dispid 1610743863;
    procedure GhostMethod__Marquee_252_57; dispid 1610743864;
    procedure GhostMethod__Marquee_256_58; dispid 1610743865;
    procedure GhostMethod__Marquee_260_59; dispid 1610743866;
    procedure GhostMethod__Marquee_264_60; dispid 1610743867;
    procedure GhostMethod__Marquee_268_61; dispid 1610743868;
    procedure GhostMethod__Marquee_272_62; dispid 1610743869;
    procedure GhostMethod__Marquee_276_63; dispid 1610743870;
    procedure GhostMethod__Marquee_280_64; dispid 1610743871;
    procedure GhostMethod__Marquee_284_65; dispid 1610743872;
    procedure GhostMethod__Marquee_288_66; dispid 1610743873;
    procedure GhostMethod__Marquee_292_67; dispid 1610743874;
    procedure GhostMethod__Marquee_296_68; dispid 1610743875;
    procedure GhostMethod__Marquee_300_69; dispid 1610743876;
    procedure GhostMethod__Marquee_304_70; dispid 1610743877;
    procedure GhostMethod__Marquee_308_71; dispid 1610743878;
    procedure GhostMethod__Marquee_312_72; dispid 1610743879;
    procedure GhostMethod__Marquee_316_73; dispid 1610743880;
    procedure GhostMethod__Marquee_320_74; dispid 1610743881;
    procedure GhostMethod__Marquee_324_75; dispid 1610743882;
    procedure GhostMethod__Marquee_328_76; dispid 1610743883;
    procedure GhostMethod__Marquee_332_77; dispid 1610743884;
    procedure GhostMethod__Marquee_336_78; dispid 1610743885;
    procedure GhostMethod__Marquee_340_79; dispid 1610743886;
    procedure GhostMethod__Marquee_344_80; dispid 1610743887;
    procedure GhostMethod__Marquee_348_81; dispid 1610743888;
    procedure GhostMethod__Marquee_352_82; dispid 1610743889;
    procedure GhostMethod__Marquee_356_83; dispid 1610743890;
    procedure GhostMethod__Marquee_360_84; dispid 1610743891;
    procedure GhostMethod__Marquee_364_85; dispid 1610743892;
    procedure GhostMethod__Marquee_368_86; dispid 1610743893;
    procedure GhostMethod__Marquee_372_87; dispid 1610743894;
    procedure GhostMethod__Marquee_376_88; dispid 1610743895;
    procedure GhostMethod__Marquee_380_89; dispid 1610743896;
    procedure GhostMethod__Marquee_384_90; dispid 1610743897;
    procedure GhostMethod__Marquee_388_91; dispid 1610743898;
    procedure GhostMethod__Marquee_392_92; dispid 1610743899;
    procedure GhostMethod__Marquee_396_93; dispid 1610743900;
    procedure GhostMethod__Marquee_400_94; dispid 1610743901;
    procedure GhostMethod__Marquee_404_95; dispid 1610743902;
    procedure GhostMethod__Marquee_408_96; dispid 1610743903;
    procedure GhostMethod__Marquee_412_97; dispid 1610743904;
    procedure GhostMethod__Marquee_416_98; dispid 1610743905;
    procedure GhostMethod__Marquee_420_99; dispid 1610743906;
    procedure GhostMethod__Marquee_424_100; dispid 1610743907;
    procedure GhostMethod__Marquee_428_101; dispid 1610743908;
    procedure GhostMethod__Marquee_432_102; dispid 1610743909;
    procedure GhostMethod__Marquee_436_103; dispid 1610743910;
    procedure GhostMethod__Marquee_440_104; dispid 1610743911;
    procedure GhostMethod__Marquee_444_105; dispid 1610743912;
    procedure GhostMethod__Marquee_448_106; dispid 1610743913;
    procedure GhostMethod__Marquee_452_107; dispid 1610743914;
    procedure GhostMethod__Marquee_456_108; dispid 1610743915;
    procedure GhostMethod__Marquee_460_109; dispid 1610743916;
    procedure GhostMethod__Marquee_464_110; dispid 1610743917;
    procedure GhostMethod__Marquee_468_111; dispid 1610743918;
    procedure GhostMethod__Marquee_472_112; dispid 1610743919;
    procedure GhostMethod__Marquee_476_113; dispid 1610743920;
    procedure GhostMethod__Marquee_480_114; dispid 1610743921;
    procedure GhostMethod__Marquee_484_115; dispid 1610743922;
    procedure GhostMethod__Marquee_488_116; dispid 1610743923;
    procedure GhostMethod__Marquee_492_117; dispid 1610743924;
    procedure GhostMethod__Marquee_496_118; dispid 1610743925;
    procedure GhostMethod__Marquee_500_119; dispid 1610743926;
    procedure GhostMethod__Marquee_504_120; dispid 1610743927;
    procedure GhostMethod__Marquee_508_121; dispid 1610743928;
    procedure GhostMethod__Marquee_512_122; dispid 1610743929;
    procedure GhostMethod__Marquee_516_123; dispid 1610743930;
    procedure GhostMethod__Marquee_520_124; dispid 1610743931;
    procedure GhostMethod__Marquee_524_125; dispid 1610743932;
    procedure GhostMethod__Marquee_528_126; dispid 1610743933;
    procedure GhostMethod__Marquee_532_127; dispid 1610743934;
    procedure GhostMethod__Marquee_536_128; dispid 1610743935;
    procedure GhostMethod__Marquee_540_129; dispid 1610743936;
    procedure GhostMethod__Marquee_544_130; dispid 1610743937;
    procedure GhostMethod__Marquee_548_131; dispid 1610743938;
    procedure GhostMethod__Marquee_552_132; dispid 1610743939;
    procedure GhostMethod__Marquee_556_133; dispid 1610743940;
    procedure GhostMethod__Marquee_560_134; dispid 1610743941;
    procedure GhostMethod__Marquee_564_135; dispid 1610743942;
    procedure GhostMethod__Marquee_568_136; dispid 1610743943;
    procedure GhostMethod__Marquee_572_137; dispid 1610743944;
    procedure GhostMethod__Marquee_576_138; dispid 1610743945;
    procedure GhostMethod__Marquee_580_139; dispid 1610743946;
    procedure GhostMethod__Marquee_584_140; dispid 1610743947;
    procedure GhostMethod__Marquee_588_141; dispid 1610743948;
    procedure GhostMethod__Marquee_592_142; dispid 1610743949;
    procedure GhostMethod__Marquee_596_143; dispid 1610743950;
    procedure GhostMethod__Marquee_600_144; dispid 1610743951;
    procedure GhostMethod__Marquee_604_145; dispid 1610743952;
    procedure GhostMethod__Marquee_608_146; dispid 1610743953;
    procedure GhostMethod__Marquee_612_147; dispid 1610743954;
    procedure GhostMethod__Marquee_616_148; dispid 1610743955;
    procedure GhostMethod__Marquee_620_149; dispid 1610743956;
    procedure GhostMethod__Marquee_624_150; dispid 1610743957;
    procedure GhostMethod__Marquee_628_151; dispid 1610743958;
    procedure GhostMethod__Marquee_632_152; dispid 1610743959;
    procedure GhostMethod__Marquee_636_153; dispid 1610743960;
    procedure GhostMethod__Marquee_640_154; dispid 1610743961;
    procedure GhostMethod__Marquee_644_155; dispid 1610743962;
    procedure GhostMethod__Marquee_648_156; dispid 1610743963;
    procedure GhostMethod__Marquee_652_157; dispid 1610743964;
    procedure GhostMethod__Marquee_656_158; dispid 1610743965;
    procedure GhostMethod__Marquee_660_159; dispid 1610743966;
    procedure GhostMethod__Marquee_664_160; dispid 1610743967;
    procedure GhostMethod__Marquee_668_161; dispid 1610743968;
    procedure GhostMethod__Marquee_672_162; dispid 1610743969;
    procedure GhostMethod__Marquee_676_163; dispid 1610743970;
    procedure GhostMethod__Marquee_680_164; dispid 1610743971;
    procedure GhostMethod__Marquee_684_165; dispid 1610743972;
    procedure GhostMethod__Marquee_688_166; dispid 1610743973;
    procedure GhostMethod__Marquee_692_167; dispid 1610743974;
    procedure GhostMethod__Marquee_696_168; dispid 1610743975;
    procedure GhostMethod__Marquee_700_169; dispid 1610743976;
    procedure GhostMethod__Marquee_704_170; dispid 1610743977;
    procedure GhostMethod__Marquee_708_171; dispid 1610743978;
    procedure GhostMethod__Marquee_712_172; dispid 1610743979;
    procedure GhostMethod__Marquee_716_173; dispid 1610743980;
    procedure GhostMethod__Marquee_720_174; dispid 1610743981;
    procedure GhostMethod__Marquee_724_175; dispid 1610743982;
    procedure GhostMethod__Marquee_728_176; dispid 1610743983;
    procedure GhostMethod__Marquee_732_177; dispid 1610743984;
    procedure GhostMethod__Marquee_736_178; dispid 1610743985;
    procedure GhostMethod__Marquee_740_179; dispid 1610743986;
    procedure GhostMethod__Marquee_744_180; dispid 1610743987;
    procedure GhostMethod__Marquee_748_181; dispid 1610743988;
    procedure GhostMethod__Marquee_752_182; dispid 1610743989;
    procedure GhostMethod__Marquee_756_183; dispid 1610743990;
    procedure GhostMethod__Marquee_760_184; dispid 1610743991;
    procedure GhostMethod__Marquee_764_185; dispid 1610743992;
    procedure GhostMethod__Marquee_768_186; dispid 1610743993;
    procedure GhostMethod__Marquee_772_187; dispid 1610743994;
    procedure GhostMethod__Marquee_776_188; dispid 1610743995;
    procedure GhostMethod__Marquee_780_189; dispid 1610743996;
    procedure GhostMethod__Marquee_784_190; dispid 1610743997;
    procedure GhostMethod__Marquee_788_191; dispid 1610743998;
    procedure GhostMethod__Marquee_792_192; dispid 1610743999;
    procedure GhostMethod__Marquee_796_193; dispid 1610744000;
    procedure GhostMethod__Marquee_800_194; dispid 1610744001;
    procedure GhostMethod__Marquee_804_195; dispid 1610744002;
    procedure GhostMethod__Marquee_808_196; dispid 1610744003;
    procedure GhostMethod__Marquee_812_197; dispid 1610744004;
    procedure GhostMethod__Marquee_816_198; dispid 1610744005;
    procedure GhostMethod__Marquee_820_199; dispid 1610744006;
    procedure GhostMethod__Marquee_824_200; dispid 1610744007;
    procedure GhostMethod__Marquee_828_201; dispid 1610744008;
    procedure GhostMethod__Marquee_832_202; dispid 1610744009;
    procedure GhostMethod__Marquee_836_203; dispid 1610744010;
    procedure GhostMethod__Marquee_840_204; dispid 1610744011;
    procedure GhostMethod__Marquee_844_205; dispid 1610744012;
    procedure GhostMethod__Marquee_848_206; dispid 1610744013;
    procedure GhostMethod__Marquee_852_207; dispid 1610744014;
    procedure GhostMethod__Marquee_856_208; dispid 1610744015;
    procedure GhostMethod__Marquee_860_209; dispid 1610744016;
    procedure GhostMethod__Marquee_864_210; dispid 1610744017;
    procedure GhostMethod__Marquee_868_211; dispid 1610744018;
    procedure GhostMethod__Marquee_872_212; dispid 1610744019;
    procedure GhostMethod__Marquee_876_213; dispid 1610744020;
    procedure GhostMethod__Marquee_880_214; dispid 1610744021;
    procedure GhostMethod__Marquee_884_215; dispid 1610744022;
    procedure GhostMethod__Marquee_888_216; dispid 1610744023;
    procedure GhostMethod__Marquee_892_217; dispid 1610744024;
    procedure GhostMethod__Marquee_896_218; dispid 1610744025;
    procedure GhostMethod__Marquee_900_219; dispid 1610744026;
    procedure GhostMethod__Marquee_904_220; dispid 1610744027;
    procedure GhostMethod__Marquee_908_221; dispid 1610744028;
    procedure GhostMethod__Marquee_912_222; dispid 1610744029;
    procedure GhostMethod__Marquee_916_223; dispid 1610744030;
    procedure GhostMethod__Marquee_920_224; dispid 1610744031;
    procedure GhostMethod__Marquee_924_225; dispid 1610744032;
    procedure GhostMethod__Marquee_928_226; dispid 1610744033;
    procedure GhostMethod__Marquee_932_227; dispid 1610744034;
    procedure GhostMethod__Marquee_936_228; dispid 1610744035;
    procedure GhostMethod__Marquee_940_229; dispid 1610744036;
    procedure GhostMethod__Marquee_944_230; dispid 1610744037;
    procedure GhostMethod__Marquee_948_231; dispid 1610744038;
    procedure GhostMethod__Marquee_952_232; dispid 1610744039;
    procedure GhostMethod__Marquee_956_233; dispid 1610744040;
    procedure GhostMethod__Marquee_960_234; dispid 1610744041;
    procedure GhostMethod__Marquee_964_235; dispid 1610744042;
    procedure GhostMethod__Marquee_968_236; dispid 1610744043;
    procedure GhostMethod__Marquee_972_237; dispid 1610744044;
    procedure GhostMethod__Marquee_976_238; dispid 1610744045;
    procedure GhostMethod__Marquee_980_239; dispid 1610744046;
    procedure GhostMethod__Marquee_984_240; dispid 1610744047;
    procedure GhostMethod__Marquee_988_241; dispid 1610744048;
    procedure GhostMethod__Marquee_992_242; dispid 1610744049;
    procedure GhostMethod__Marquee_996_243; dispid 1610744050;
    procedure GhostMethod__Marquee_1000_244; dispid 1610744051;
    procedure GhostMethod__Marquee_1004_245; dispid 1610744052;
    procedure GhostMethod__Marquee_1008_246; dispid 1610744053;
    procedure GhostMethod__Marquee_1012_247; dispid 1610744054;
    procedure GhostMethod__Marquee_1016_248; dispid 1610744055;
    procedure GhostMethod__Marquee_1020_249; dispid 1610744056;
    procedure GhostMethod__Marquee_1024_250; dispid 1610744057;
    procedure GhostMethod__Marquee_1028_251; dispid 1610744058;
    procedure GhostMethod__Marquee_1032_252; dispid 1610744059;
    procedure GhostMethod__Marquee_1036_253; dispid 1610744060;
    procedure GhostMethod__Marquee_1040_254; dispid 1610744061;
    procedure GhostMethod__Marquee_1044_255; dispid 1610744062;
    procedure GhostMethod__Marquee_1048_256; dispid 1610744063;
    procedure GhostMethod__Marquee_1052_257; dispid 1610744064;
    procedure GhostMethod__Marquee_1056_258; dispid 1610744065;
    procedure GhostMethod__Marquee_1060_259; dispid 1610744066;
    procedure GhostMethod__Marquee_1064_260; dispid 1610744067;
    procedure GhostMethod__Marquee_1068_261; dispid 1610744068;
    procedure GhostMethod__Marquee_1072_262; dispid 1610744069;
    procedure GhostMethod__Marquee_1076_263; dispid 1610744070;
    procedure GhostMethod__Marquee_1080_264; dispid 1610744071;
    procedure GhostMethod__Marquee_1084_265; dispid 1610744072;
    procedure GhostMethod__Marquee_1088_266; dispid 1610744073;
    procedure GhostMethod__Marquee_1092_267; dispid 1610744074;
    procedure GhostMethod__Marquee_1096_268; dispid 1610744075;
    procedure GhostMethod__Marquee_1100_269; dispid 1610744076;
    procedure GhostMethod__Marquee_1104_270; dispid 1610744077;
    procedure GhostMethod__Marquee_1108_271; dispid 1610744078;
    procedure GhostMethod__Marquee_1112_272; dispid 1610744079;
    procedure GhostMethod__Marquee_1116_273; dispid 1610744080;
    procedure GhostMethod__Marquee_1120_274; dispid 1610744081;
    procedure GhostMethod__Marquee_1124_275; dispid 1610744082;
    procedure GhostMethod__Marquee_1128_276; dispid 1610744083;
    procedure GhostMethod__Marquee_1132_277; dispid 1610744084;
    procedure GhostMethod__Marquee_1136_278; dispid 1610744085;
    procedure GhostMethod__Marquee_1140_279; dispid 1610744086;
    procedure GhostMethod__Marquee_1144_280; dispid 1610744087;
    procedure GhostMethod__Marquee_1148_281; dispid 1610744088;
    procedure GhostMethod__Marquee_1152_282; dispid 1610744089;
    procedure GhostMethod__Marquee_1156_283; dispid 1610744090;
    procedure GhostMethod__Marquee_1160_284; dispid 1610744091;
    procedure GhostMethod__Marquee_1164_285; dispid 1610744092;
    procedure GhostMethod__Marquee_1168_286; dispid 1610744093;
    procedure GhostMethod__Marquee_1172_287; dispid 1610744094;
    procedure GhostMethod__Marquee_1176_288; dispid 1610744095;
    procedure GhostMethod__Marquee_1180_289; dispid 1610744096;
    procedure GhostMethod__Marquee_1184_290; dispid 1610744097;
    procedure GhostMethod__Marquee_1188_291; dispid 1610744098;
    procedure GhostMethod__Marquee_1192_292; dispid 1610744099;
    procedure GhostMethod__Marquee_1196_293; dispid 1610744100;
    procedure GhostMethod__Marquee_1200_294; dispid 1610744101;
    procedure GhostMethod__Marquee_1204_295; dispid 1610744102;
    procedure GhostMethod__Marquee_1208_296; dispid 1610744103;
    procedure GhostMethod__Marquee_1212_297; dispid 1610744104;
    procedure GhostMethod__Marquee_1216_298; dispid 1610744105;
    procedure GhostMethod__Marquee_1220_299; dispid 1610744106;
    procedure GhostMethod__Marquee_1224_300; dispid 1610744107;
    procedure GhostMethod__Marquee_1228_301; dispid 1610744108;
    procedure GhostMethod__Marquee_1232_302; dispid 1610744109;
    procedure GhostMethod__Marquee_1236_303; dispid 1610744110;
    procedure GhostMethod__Marquee_1240_304; dispid 1610744111;
    procedure GhostMethod__Marquee_1244_305; dispid 1610744112;
    procedure GhostMethod__Marquee_1248_306; dispid 1610744113;
    procedure GhostMethod__Marquee_1252_307; dispid 1610744114;
    procedure GhostMethod__Marquee_1256_308; dispid 1610744115;
    procedure GhostMethod__Marquee_1260_309; dispid 1610744116;
    procedure GhostMethod__Marquee_1264_310; dispid 1610744117;
    procedure GhostMethod__Marquee_1268_311; dispid 1610744118;
    procedure GhostMethod__Marquee_1272_312; dispid 1610744119;
    procedure GhostMethod__Marquee_1276_313; dispid 1610744120;
    procedure GhostMethod__Marquee_1280_314; dispid 1610744121;
    procedure GhostMethod__Marquee_1284_315; dispid 1610744122;
    procedure GhostMethod__Marquee_1288_316; dispid 1610744123;
    procedure GhostMethod__Marquee_1292_317; dispid 1610744124;
    procedure GhostMethod__Marquee_1296_318; dispid 1610744125;
    procedure GhostMethod__Marquee_1300_319; dispid 1610744126;
    procedure GhostMethod__Marquee_1304_320; dispid 1610744127;
    procedure GhostMethod__Marquee_1308_321; dispid 1610744128;
    procedure GhostMethod__Marquee_1312_322; dispid 1610744129;
    procedure GhostMethod__Marquee_1316_323; dispid 1610744130;
    procedure GhostMethod__Marquee_1320_324; dispid 1610744131;
    procedure GhostMethod__Marquee_1324_325; dispid 1610744132;
    procedure GhostMethod__Marquee_1328_326; dispid 1610744133;
    procedure GhostMethod__Marquee_1332_327; dispid 1610744134;
    procedure GhostMethod__Marquee_1336_328; dispid 1610744135;
    procedure GhostMethod__Marquee_1340_329; dispid 1610744136;
    procedure GhostMethod__Marquee_1344_330; dispid 1610744137;
    procedure GhostMethod__Marquee_1348_331; dispid 1610744138;
    procedure GhostMethod__Marquee_1352_332; dispid 1610744139;
    procedure GhostMethod__Marquee_1356_333; dispid 1610744140;
    procedure GhostMethod__Marquee_1360_334; dispid 1610744141;
    procedure GhostMethod__Marquee_1364_335; dispid 1610744142;
    procedure GhostMethod__Marquee_1368_336; dispid 1610744143;
    procedure GhostMethod__Marquee_1372_337; dispid 1610744144;
    procedure GhostMethod__Marquee_1376_338; dispid 1610744145;
    procedure GhostMethod__Marquee_1380_339; dispid 1610744146;
    procedure GhostMethod__Marquee_1384_340; dispid 1610744147;
    procedure GhostMethod__Marquee_1388_341; dispid 1610744148;
    procedure GhostMethod__Marquee_1392_342; dispid 1610744149;
    procedure GhostMethod__Marquee_1396_343; dispid 1610744150;
    procedure GhostMethod__Marquee_1400_344; dispid 1610744151;
    procedure GhostMethod__Marquee_1404_345; dispid 1610744152;
    procedure GhostMethod__Marquee_1408_346; dispid 1610744153;
    procedure GhostMethod__Marquee_1412_347; dispid 1610744154;
    procedure GhostMethod__Marquee_1416_348; dispid 1610744155;
    procedure GhostMethod__Marquee_1420_349; dispid 1610744156;
    procedure GhostMethod__Marquee_1424_350; dispid 1610744157;
    procedure GhostMethod__Marquee_1428_351; dispid 1610744158;
    procedure GhostMethod__Marquee_1432_352; dispid 1610744159;
    procedure GhostMethod__Marquee_1436_353; dispid 1610744160;
    procedure GhostMethod__Marquee_1440_354; dispid 1610744161;
    procedure GhostMethod__Marquee_1444_355; dispid 1610744162;
    procedure GhostMethod__Marquee_1448_356; dispid 1610744163;
    procedure GhostMethod__Marquee_1452_357; dispid 1610744164;
    procedure GhostMethod__Marquee_1456_358; dispid 1610744165;
    procedure GhostMethod__Marquee_1460_359; dispid 1610744166;
    procedure GhostMethod__Marquee_1464_360; dispid 1610744167;
    procedure GhostMethod__Marquee_1468_361; dispid 1610744168;
    procedure GhostMethod__Marquee_1472_362; dispid 1610744169;
    procedure GhostMethod__Marquee_1476_363; dispid 1610744170;
    procedure GhostMethod__Marquee_1480_364; dispid 1610744171;
    procedure GhostMethod__Marquee_1484_365; dispid 1610744172;
    procedure GhostMethod__Marquee_1488_366; dispid 1610744173;
    procedure GhostMethod__Marquee_1492_367; dispid 1610744174;
    procedure GhostMethod__Marquee_1496_368; dispid 1610744175;
    procedure GhostMethod__Marquee_1500_369; dispid 1610744176;
    procedure GhostMethod__Marquee_1504_370; dispid 1610744177;
    procedure GhostMethod__Marquee_1508_371; dispid 1610744178;
    procedure GhostMethod__Marquee_1512_372; dispid 1610744179;
    procedure GhostMethod__Marquee_1516_373; dispid 1610744180;
    procedure GhostMethod__Marquee_1520_374; dispid 1610744181;
    procedure GhostMethod__Marquee_1524_375; dispid 1610744182;
    procedure GhostMethod__Marquee_1528_376; dispid 1610744183;
    procedure GhostMethod__Marquee_1532_377; dispid 1610744184;
    procedure GhostMethod__Marquee_1536_378; dispid 1610744185;
    procedure GhostMethod__Marquee_1540_379; dispid 1610744186;
    procedure GhostMethod__Marquee_1544_380; dispid 1610744187;
    procedure GhostMethod__Marquee_1548_381; dispid 1610744188;
    procedure GhostMethod__Marquee_1552_382; dispid 1610744189;
    procedure GhostMethod__Marquee_1556_383; dispid 1610744190;
    procedure GhostMethod__Marquee_1560_384; dispid 1610744191;
    procedure GhostMethod__Marquee_1564_385; dispid 1610744192;
    procedure GhostMethod__Marquee_1568_386; dispid 1610744193;
    procedure GhostMethod__Marquee_1572_387; dispid 1610744194;
    procedure GhostMethod__Marquee_1576_388; dispid 1610744195;
    procedure GhostMethod__Marquee_1580_389; dispid 1610744196;
    procedure GhostMethod__Marquee_1584_390; dispid 1610744197;
    procedure GhostMethod__Marquee_1588_391; dispid 1610744198;
    procedure GhostMethod__Marquee_1592_392; dispid 1610744199;
    procedure GhostMethod__Marquee_1596_393; dispid 1610744200;
    procedure GhostMethod__Marquee_1600_394; dispid 1610744201;
    procedure GhostMethod__Marquee_1604_395; dispid 1610744202;
    procedure GhostMethod__Marquee_1608_396; dispid 1610744203;
    procedure GhostMethod__Marquee_1612_397; dispid 1610744204;
    procedure GhostMethod__Marquee_1616_398; dispid 1610744205;
    procedure GhostMethod__Marquee_1620_399; dispid 1610744206;
    procedure GhostMethod__Marquee_1624_400; dispid 1610744207;
    procedure GhostMethod__Marquee_1628_401; dispid 1610744208;
    procedure GhostMethod__Marquee_1632_402; dispid 1610744209;
    procedure GhostMethod__Marquee_1636_403; dispid 1610744210;
    procedure GhostMethod__Marquee_1640_404; dispid 1610744211;
    procedure GhostMethod__Marquee_1644_405; dispid 1610744212;
    procedure GhostMethod__Marquee_1648_406; dispid 1610744213;
    procedure GhostMethod__Marquee_1652_407; dispid 1610744214;
    procedure GhostMethod__Marquee_1656_408; dispid 1610744215;
    procedure GhostMethod__Marquee_1660_409; dispid 1610744216;
    procedure GhostMethod__Marquee_1664_410; dispid 1610744217;
    procedure GhostMethod__Marquee_1668_411; dispid 1610744218;
    procedure GhostMethod__Marquee_1672_412; dispid 1610744219;
    procedure GhostMethod__Marquee_1676_413; dispid 1610744220;
    procedure GhostMethod__Marquee_1680_414; dispid 1610744221;
    procedure GhostMethod__Marquee_1684_415; dispid 1610744222;
    procedure GhostMethod__Marquee_1688_416; dispid 1610744223;
    procedure GhostMethod__Marquee_1692_417; dispid 1610744224;
    procedure GhostMethod__Marquee_1696_418; dispid 1610744225;
    procedure GhostMethod__Marquee_1700_419; dispid 1610744226;
    procedure GhostMethod__Marquee_1704_420; dispid 1610744227;
    procedure GhostMethod__Marquee_1708_421; dispid 1610744228;
    procedure GhostMethod__Marquee_1712_422; dispid 1610744229;
    procedure GhostMethod__Marquee_1716_423; dispid 1610744230;
    procedure GhostMethod__Marquee_1720_424; dispid 1610744231;
    procedure GhostMethod__Marquee_1724_425; dispid 1610744232;
    procedure GhostMethod__Marquee_1728_426; dispid 1610744233;
    procedure GhostMethod__Marquee_1732_427; dispid 1610744234;
    procedure GhostMethod__Marquee_1736_428; dispid 1610744235;
    procedure GhostMethod__Marquee_1740_429; dispid 1610744236;
    procedure GhostMethod__Marquee_1744_430; dispid 1610744237;
    procedure GhostMethod__Marquee_1748_431; dispid 1610744238;
    procedure GhostMethod__Marquee_1752_432; dispid 1610744239;
    procedure GhostMethod__Marquee_1756_433; dispid 1610744240;
    procedure GhostMethod__Marquee_1760_434; dispid 1610744241;
    procedure GhostMethod__Marquee_1764_435; dispid 1610744242;
    procedure GhostMethod__Marquee_1768_436; dispid 1610744243;
    procedure GhostMethod__Marquee_1772_437; dispid 1610744244;
    procedure GhostMethod__Marquee_1776_438; dispid 1610744245;
    procedure GhostMethod__Marquee_1780_439; dispid 1610744246;
    procedure GhostMethod__Marquee_1784_440; dispid 1610744247;
    procedure GhostMethod__Marquee_1788_441; dispid 1610744248;
    procedure GhostMethod__Marquee_1792_442; dispid 1610744249;
    procedure GhostMethod__Marquee_1796_443; dispid 1610744250;
    procedure GhostMethod__Marquee_1800_444; dispid 1610744251;
    procedure GhostMethod__Marquee_1804_445; dispid 1610744252;
    procedure GhostMethod__Marquee_1808_446; dispid 1610744253;
    procedure GhostMethod__Marquee_1812_447; dispid 1610744254;
    procedure GhostMethod__Marquee_1816_448; dispid 1610744255;
    procedure GhostMethod__Marquee_1820_449; dispid 1610744256;
    procedure GhostMethod__Marquee_1824_450; dispid 1610744257;
    procedure GhostMethod__Marquee_1828_451; dispid 1610744258;
    procedure GhostMethod__Marquee_1832_452; dispid 1610744259;
    procedure GhostMethod__Marquee_1836_453; dispid 1610744260;
    procedure GhostMethod__Marquee_1840_454; dispid 1610744261;
    procedure GhostMethod__Marquee_1844_455; dispid 1610744262;
    procedure GhostMethod__Marquee_1848_456; dispid 1610744263;
    procedure GhostMethod__Marquee_1852_457; dispid 1610744264;
    procedure GhostMethod__Marquee_1856_458; dispid 1610744265;
    procedure GhostMethod__Marquee_1860_459; dispid 1610744266;
    procedure GhostMethod__Marquee_1864_460; dispid 1610744267;
    procedure GhostMethod__Marquee_1868_461; dispid 1610744268;
    procedure GhostMethod__Marquee_1872_462; dispid 1610744269;
    procedure GhostMethod__Marquee_1876_463; dispid 1610744270;
    procedure GhostMethod__Marquee_1880_464; dispid 1610744271;
    procedure GhostMethod__Marquee_1884_465; dispid 1610744272;
    procedure GhostMethod__Marquee_1888_466; dispid 1610744273;
    procedure GhostMethod__Marquee_1892_467; dispid 1610744274;
    procedure GhostMethod__Marquee_1896_468; dispid 1610744275;
    procedure GhostMethod__Marquee_1900_469; dispid 1610744276;
    procedure GhostMethod__Marquee_1904_470; dispid 1610744277;
    procedure GhostMethod__Marquee_1908_471; dispid 1610744278;
    procedure GhostMethod__Marquee_1912_472; dispid 1610744279;
    procedure GhostMethod__Marquee_1916_473; dispid 1610744280;
    procedure GhostMethod__Marquee_1920_474; dispid 1610744281;
    procedure GhostMethod__Marquee_1924_475; dispid 1610744282;
    procedure GhostMethod__Marquee_1928_476; dispid 1610744283;
    procedure GhostMethod__Marquee_1932_477; dispid 1610744284;
    procedure GhostMethod__Marquee_1936_478; dispid 1610744285;
    procedure GhostMethod__Marquee_1940_479; dispid 1610744286;
    procedure GhostMethod__Marquee_1944_480; dispid 1610744287;
    procedure GhostMethod__Marquee_1948_481; dispid 1610744288;
    procedure GhostMethod__Marquee_1952_482; dispid 1610744289;
    function AlarmAdd: WordBool; dispid 1610809360;
    function AlarmAcknowledge: WordBool; dispid 1610809361;
    function AlarmAcknowledgeAll: WordBool; dispid 1610809362;
    function ChangeMode(const p_tNewMode: WideString): WordBool; dispid 1610809363;
    function Clear: WordBool; dispid 1610809364;
    function Initialize(p_iStringSizeInBytes: Smallint): WordBool; dispid 1610809366;
    function InitializeAdv(p_iStringSizeInBytes: Smallint; var p_fOpenCloseIPPort: WordBool): WordBool; dispid 1610809367;
    function QuickDisplay(const p_tText: WideString; const p_tColor: WideString; 
                          const p_tFont: WideString; const p_tMode: WideString; 
                          const p_tSpecial: WideString; const p_tPosition: WideString): WordBool; dispid 1610809376;
    function QuickDisplayAdv(const p_tText: WideString; const p_tColor: WideString; 
                             const p_tFont: WideString; const p_tDoublehigh: WideString; 
                             const p_tMode: WideString; const p_tSpecial: WideString; 
                             const p_tPosition: WideString): WordBool; dispid 1610809377;
    function Reset: WordBool; dispid 1610809378;
    function ResetCommunication: WordBool; dispid 1610809379;
    function UpdateVariable(const p_tName: WideString; const p_tValue: WideString): WordBool; dispid 1610809386;
    function UpdateVariableAdv(const p_tName: WideString; const p_tValue: WideString; 
                               const p_tColor: WideString; p_iFlash: Smallint): WordBool; dispid 1610809387;
    property MessageFile: WideString dispid 1745027087;
    property TemplateName: WideString dispid 1745027086;
    property StringName: WideString dispid 1745027085;
    property AlarmName: WideString dispid 1745027084;
    property MarqueeConnectMode: Byte dispid 1745027083;
    property MarqueeDisplayMode: Byte dispid 1745027082;
    property MarqueeType: Byte dispid 1745027081;
    property MarqueeAddress: WideString dispid 1745027080;
    property MarqueeLogFile: WideString dispid 1745027079;
    property SerialComPort: Byte dispid 1745027078;
    property SerialBaudRate: Integer dispid 1745027077;
    property SerialParity: WideString dispid 1745027076;
    property SerialDataBits: Byte dispid 1745027075;
    property SerialStopBits: Byte dispid 1745027074;
    property NetworkAddress: WideString dispid 1745027073;
    property NetworkPort: Smallint dispid 1745027072;
    function GetSocketState: WideString; dispid 1610809402;
  end;

// *********************************************************************//
// DispIntf:  __Marquee
// Flags:     (4240) Hidden NonExtensible Dispatchable
// GUID:      {E2D05CFC-6D9C-4A7C-8D12-38395CAA10C6}
// *********************************************************************//
  __Marquee = dispinterface
    ['{E2D05CFC-6D9C-4A7C-8D12-38395CAA10C6}']
  end;

// *********************************************************************//
// Interface: _ppgCommunication
// Flags:     (4560) Hidden Dual NonExtensible OleAutomation Dispatchable
// GUID:      {61195E7B-436C-45DB-82D5-5BA63D61C36C}
// *********************************************************************//
  _ppgCommunication = interface(IDispatch)
    ['{61195E7B-436C-45DB-82D5-5BA63D61C36C}']
  end;

// *********************************************************************//
// DispIntf:  _ppgCommunicationDisp
// Flags:     (4560) Hidden Dual NonExtensible OleAutomation Dispatchable
// GUID:      {61195E7B-436C-45DB-82D5-5BA63D61C36C}
// *********************************************************************//
  _ppgCommunicationDisp = dispinterface
    ['{61195E7B-436C-45DB-82D5-5BA63D61C36C}']
  end;

// *********************************************************************//
// Interface: _ppgAbout
// Flags:     (4560) Hidden Dual NonExtensible OleAutomation Dispatchable
// GUID:      {EE4DEF6B-1430-4260-B7E0-5EE68ED861EB}
// *********************************************************************//
  _ppgAbout = interface(IDispatch)
    ['{EE4DEF6B-1430-4260-B7E0-5EE68ED861EB}']
  end;

// *********************************************************************//
// DispIntf:  _ppgAboutDisp
// Flags:     (4560) Hidden Dual NonExtensible OleAutomation Dispatchable
// GUID:      {EE4DEF6B-1430-4260-B7E0-5EE68ED861EB}
// *********************************************************************//
  _ppgAboutDisp = dispinterface
    ['{EE4DEF6B-1430-4260-B7E0-5EE68ED861EB}']
  end;

// *********************************************************************//
// Interface: _ppgMarquee
// Flags:     (4560) Hidden Dual NonExtensible OleAutomation Dispatchable
// GUID:      {D216CA7D-451A-4887-BF54-D91C04D5E473}
// *********************************************************************//
  _ppgMarquee = interface(IDispatch)
    ['{D216CA7D-451A-4887-BF54-D91C04D5E473}']
  end;

// *********************************************************************//
// DispIntf:  _ppgMarqueeDisp
// Flags:     (4560) Hidden Dual NonExtensible OleAutomation Dispatchable
// GUID:      {D216CA7D-451A-4887-BF54-D91C04D5E473}
// *********************************************************************//
  _ppgMarqueeDisp = dispinterface
    ['{D216CA7D-451A-4887-BF54-D91C04D5E473}']
  end;

// *********************************************************************//
// The Class CoppgCommunication provides a Create and CreateRemote method to          
// create instances of the default interface _ppgCommunication exposed by              
// the CoClass ppgCommunication. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoppgCommunication = class
    class function Create: _ppgCommunication;
    class function CreateRemote(const MachineName: string): _ppgCommunication;
  end;

// *********************************************************************//
// The Class CoppgAbout provides a Create and CreateRemote method to          
// create instances of the default interface _ppgAbout exposed by              
// the CoClass ppgAbout. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoppgAbout = class
    class function Create: _ppgAbout;
    class function CreateRemote(const MachineName: string): _ppgAbout;
  end;

// *********************************************************************//
// The Class CoppgMarquee provides a Create and CreateRemote method to          
// create instances of the default interface _ppgMarquee exposed by              
// the CoClass ppgMarquee. The functions are intended to be used by             
// clients wishing to automate the CoClass objects exposed by the         
// server of this typelibrary.                                            
// *********************************************************************//
  CoppgMarquee = class
    class function Create: _ppgMarquee;
    class function CreateRemote(const MachineName: string): _ppgMarquee;
  end;

(* *****************************************************************
 * WARNING: The following control wrapper was generated for a class 
 * for which the CAN_CREATE flag was not detected. This may imply   
 * that the control requires windowless control activation.  + Delphi   
 * does not support Windowless Control activation at this time. Such
 * support may be available in forthcoming releases . Until that    
 * day, if the CoClass wrapped by the following wrapper requires    
 * windowless activation, it will not work in our container, and you
 * will experience runtime difficulties with the component. *)      

// *********************************************************************//
// OLE Control Proxy class declaration
// Control Name     : TMarquee
// Help String      : 
// Default Interface: _Marquee
// Def. Intf. DISP? : No
// Event   Interface: __Marquee
// TypeFlags        : (32) Control
// *********************************************************************//
  TMarquee = class(TOleControl)
  private
    FIntf: _Marquee;
    function  GetControlInterface: _Marquee;
  protected
    procedure CreateControl;
    procedure InitControlData; override;
  public
    function AlarmAdd: WordBool;
    function AlarmAcknowledge: WordBool;
    function AlarmAcknowledgeAll: WordBool;
    function ChangeMode(const p_tNewMode: WideString): WordBool;
    function Clear: WordBool;
    function Initialize(p_iStringSizeInBytes: Smallint): WordBool;
    function InitializeAdv(p_iStringSizeInBytes: Smallint; var p_fOpenCloseIPPort: WordBool): WordBool;
    function QuickDisplay(const p_tText: WideString; const p_tColor: WideString; 
                          const p_tFont: WideString; const p_tMode: WideString; 
                          const p_tSpecial: WideString; const p_tPosition: WideString): WordBool;
    function QuickDisplayAdv(const p_tText: WideString; const p_tColor: WideString; 
                             const p_tFont: WideString; const p_tDoublehigh: WideString; 
                             const p_tMode: WideString; const p_tSpecial: WideString; 
                             const p_tPosition: WideString): WordBool;
    function Reset: WordBool;
    function ResetCommunication: WordBool;
    function UpdateVariable(const p_tName: WideString; const p_tValue: WideString): WordBool;
    function UpdateVariableAdv(const p_tName: WideString; const p_tValue: WideString; 
                               const p_tColor: WideString; p_iFlash: Smallint): WordBool;
    function GetSocketState: WideString;
    property  ControlInterface: _Marquee read GetControlInterface;
    property  DefaultInterface: _Marquee read GetControlInterface;
  published
    property Anchors;
    property MessageFile: WideString index 1745027087 read GetWideStringProp write SetWideStringProp stored False;
    property TemplateName: WideString index 1745027086 read GetWideStringProp write SetWideStringProp stored False;
    property StringName: WideString index 1745027085 read GetWideStringProp write SetWideStringProp stored False;
    property AlarmName: WideString index 1745027084 read GetWideStringProp write SetWideStringProp stored False;
    property MarqueeConnectMode: Byte index 1745027083 read GetByteProp write SetByteProp stored False;
    property MarqueeDisplayMode: Byte index 1745027082 read GetByteProp write SetByteProp stored False;
    property MarqueeType: Byte index 1745027081 read GetByteProp write SetByteProp stored False;
    property MarqueeAddress: WideString index 1745027080 read GetWideStringProp write SetWideStringProp stored False;
    property MarqueeLogFile: WideString index 1745027079 read GetWideStringProp write SetWideStringProp stored False;
    property SerialComPort: Byte index 1745027078 read GetByteProp write SetByteProp stored False;
    property SerialBaudRate: Integer index 1745027077 read GetIntegerProp write SetIntegerProp stored False;
    property SerialParity: WideString index 1745027076 read GetWideStringProp write SetWideStringProp stored False;
    property SerialDataBits: Byte index 1745027075 read GetByteProp write SetByteProp stored False;
    property SerialStopBits: Byte index 1745027074 read GetByteProp write SetByteProp stored False;
    property NetworkAddress: WideString index 1745027073 read GetWideStringProp write SetWideStringProp stored False;
    property NetworkPort: Smallint index 1745027072 read GetSmallintProp write SetSmallintProp stored False;
  end;

procedure Register;

resourcestring
  dtlServerPage = 'ActiveX';

  dtlOcxPage = 'ActiveX';

implementation

uses ComObj;

class function CoppgCommunication.Create: _ppgCommunication;
begin
  Result := CreateComObject(CLASS_ppgCommunication) as _ppgCommunication;
end;

class function CoppgCommunication.CreateRemote(const MachineName: string): _ppgCommunication;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_ppgCommunication) as _ppgCommunication;
end;

class function CoppgAbout.Create: _ppgAbout;
begin
  Result := CreateComObject(CLASS_ppgAbout) as _ppgAbout;
end;

class function CoppgAbout.CreateRemote(const MachineName: string): _ppgAbout;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_ppgAbout) as _ppgAbout;
end;

class function CoppgMarquee.Create: _ppgMarquee;
begin
  Result := CreateComObject(CLASS_ppgMarquee) as _ppgMarquee;
end;

class function CoppgMarquee.CreateRemote(const MachineName: string): _ppgMarquee;
begin
  Result := CreateRemoteComObject(MachineName, CLASS_ppgMarquee) as _ppgMarquee;
end;

procedure TMarquee.InitControlData;
const
  CControlData: TControlData2 = (
    ClassID: '{3DCBD045-E862-11D3-855F-006008B7A398}';
    EventIID: '';
    EventCount: 0;
    EventDispIDs: nil;
    LicenseKey: nil (*HR:$00000000*);
    Flags: $00000000;
    Version: 401);
begin
  ControlData := @CControlData;
end;

procedure TMarquee.CreateControl;

  procedure DoCreate;
  begin
    FIntf := IUnknown(OleObject) as _Marquee;
  end;

begin
  if FIntf = nil then DoCreate;
end;

function TMarquee.GetControlInterface: _Marquee;
begin
  CreateControl;
  Result := FIntf;
end;

function TMarquee.AlarmAdd: WordBool;
begin
  Result := DefaultInterface.AlarmAdd;
end;

function TMarquee.AlarmAcknowledge: WordBool;
begin
  Result := DefaultInterface.AlarmAcknowledge;
end;

function TMarquee.AlarmAcknowledgeAll: WordBool;
begin
  Result := DefaultInterface.AlarmAcknowledgeAll;
end;

function TMarquee.ChangeMode(const p_tNewMode: WideString): WordBool;
begin
  Result := DefaultInterface.ChangeMode(p_tNewMode);
end;

function TMarquee.Clear: WordBool;
begin
  Result := DefaultInterface.Clear;
end;

function TMarquee.Initialize(p_iStringSizeInBytes: Smallint): WordBool;
begin
  Result := DefaultInterface.Initialize(p_iStringSizeInBytes);
end;

function TMarquee.InitializeAdv(p_iStringSizeInBytes: Smallint; var p_fOpenCloseIPPort: WordBool): WordBool;
begin
  Result := DefaultInterface.InitializeAdv(p_iStringSizeInBytes, p_fOpenCloseIPPort);
end;

function TMarquee.QuickDisplay(const p_tText: WideString; const p_tColor: WideString; 
                               const p_tFont: WideString; const p_tMode: WideString; 
                               const p_tSpecial: WideString; const p_tPosition: WideString): WordBool;
begin
  Result := DefaultInterface.QuickDisplay(p_tText, p_tColor, p_tFont, p_tMode, p_tSpecial, 
                                          p_tPosition);
end;

function TMarquee.QuickDisplayAdv(const p_tText: WideString; const p_tColor: WideString; 
                                  const p_tFont: WideString; const p_tDoublehigh: WideString; 
                                  const p_tMode: WideString; const p_tSpecial: WideString; 
                                  const p_tPosition: WideString): WordBool;
begin
  Result := DefaultInterface.QuickDisplayAdv(p_tText, p_tColor, p_tFont, p_tDoublehigh, p_tMode, 
                                             p_tSpecial, p_tPosition);
end;

function TMarquee.Reset: WordBool;
begin
  Result := DefaultInterface.Reset;
end;

function TMarquee.ResetCommunication: WordBool;
begin
  Result := DefaultInterface.ResetCommunication;
end;

function TMarquee.UpdateVariable(const p_tName: WideString; const p_tValue: WideString): WordBool;
begin
  Result := DefaultInterface.UpdateVariable(p_tName, p_tValue);
end;

function TMarquee.UpdateVariableAdv(const p_tName: WideString; const p_tValue: WideString; 
                                    const p_tColor: WideString; p_iFlash: Smallint): WordBool;
begin
  Result := DefaultInterface.UpdateVariableAdv(p_tName, p_tValue, p_tColor, p_iFlash);
end;

function TMarquee.GetSocketState: WideString;
begin
  Result := DefaultInterface.GetSocketState;
end;

procedure Register;
begin
  RegisterComponents(dtlOcxPage, [TMarquee]);
end;

end.
