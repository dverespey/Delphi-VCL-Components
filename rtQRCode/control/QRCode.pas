unit QRCode;
{
  RQRCode
  Copyright (C)

  java4less@Confluencia.net
  All rights reserved

 Adquisition , use and distribution of this code is subject to restriction:
  - You may modify the source code in order to adapt it to your needs.
  - Redistribution of this ( or a modified version) source code is prohibited. You may only redistribute compiled versions.
  - You may redistribute the compiled version as part of your application, not a new component with the same purpose as this one.
  - You may not remove this notice from the source code
  - This notice disclaim all warranties of all material

}

interface

uses
  reedQR,BitString,QRBitMap,WinProcs, WinTypes, Messages, SysUtils, Classes, Dialogs,Graphics, Controls,Math;


        {encoding types}
	type TQRCodeEncoding =(ENC_ALPHA,ENC_BYTE,ENC_NUMERIC,ENC_KANJI,ENC_AUTO);  // fix 21-7-2009
        type TQRCodeECLevel =(LEVEL_L,LEVEL_M,LEVEL_Q,LEVEL_H);
        type TQRCodeFNC1Mode =(NO,FIRST,SECOND);

        type  TQRIntegerArray = array of integer;


       type TArrayVector= class(TObject)
       private
            Fsize:integer;
            Fcapacity:integer;
            Farray:TQRMatrix;
       protected
       published
            function size():integer;
            function elementAt(index:integer):TQRVector;
            procedure addElement(element:TQRVector);
            constructor create();
       end;


	type TQRCode = class(TGraphicControl)
	private
          {resize the image when painting on the screen to fit the size of the control}
               FAutoFit:boolean;
               FoffsetX:Integer;
               FoffsetY:Integer;
               FmarginPixels:integer;
               FstructuredAppend:boolean;
               FstructuredAppendCounter:integer;
               FstructuredAppendIndex:integer;
               FprocessTilde:boolean;
               FcurrentX:integer;
               FcurrentY:integer;
               FmoduleWidth:integer;
               FbarColor:TColor;
               FbackColor:TColor;
               FselectedVersion:integer;
               FpreferredVersion:integer;
               FcontrolChars:TQRVector;
               Feci:integer;
               FautoConfigurate:boolean;
               Fcode:String;
               Fencoding:TQRCodeEncoding;
               Ffnc1Mode:TQRCodeFNC1Mode;
               FapplicationIndicator:integer;
               Fbitmap:TQRBitMap;
               FcorrectionLevel:TQRCodeECLevel;
               FcodeBinary:TQRIntegerArray;
               FuseBinary:boolean;

               procedure encodeBitmap();
               function getBitsCounterIndicator(version:integer;mode:integer):integer;
               function isNumeric(c:integer):boolean;
               function isKanji(c:integer):boolean;
               function isByte(c:integer):boolean;
               function isAlpha(c:integer):boolean;
               function lookaHeadTest(number:array of integer;mode:string;version:integer;codewords:TQRVector;offset:integer):integer;
               function applyTilde(code:string ):string;
               function getAlphaCode(character:string):integer;
               procedure paintDot(canvas:TCanvas;x:Integer;y:Integer;w:Integer;col:TColor);

	protected
        {
            this string contains the value as a serie of 1 and 0
         }
	  { Protected Declarations }
          procedure Paint; override;
         // procedure Print(OfsX,OfsY:Integer); override;

         function createCodewords(var bs:TBitString;version:integer;ecLevel:integer):TQRVector;
         procedure addEci(var bs:TBitString);
         procedure  addStructuredAppend(var bs:TBitString;var input:TQRVector);
         procedure  encodeAuto(var b:TQRVector;version:integer;var  bs:TBitString);
         function getEncodingLength(offset:integer;var encodingArray:TQRVector;encoding:TQRCodeEncoding):integer;
         function encodeNumeric(var b:TQRVector;offset:integer;alength:integer;version:integer;var  bs:TBitString):integer;
         function encodeAlpha(var b:TQRVector;offset:integer;alength:integer;version:integer;var bs:TBitString):integer;
         function encodeBytes(var toEncode:TQRVector;offset:integer;alength:integer;version:integer;var bs:TBitString):integer;
         function encodeKanji(var b:TQRVector;offset:integer;alength:integer;version:integer;var bs:TBitString):integer;

	published
	  { Published  Declarations }
	  Property CurrentX : integer read FCurrentX;
	  Property CurrentY : integer read FCurrentY;
          property offsetX:Integer read FoffsetX write FoffsetX;
          property offsetY:Integer read FoffsetY write FoffsetY;

          Property marginPixels:integer read FmarginPixels write FmarginPixels;
          Property structuredAppend:boolean read FstructuredAppend write FstructuredAppend ;
          Property structuredAppendCounter:integer read FstructuredAppendCounter  write FstructuredAppendCounter ;
          Property structuredAppendIndex:integer read FstructuredAppendIndex write FstructuredAppendIndex ;
          Property processTilde:boolean read FprocessTilde write  FprocessTilde;
          Property moduleWidth:integer read FmoduleWidth write FmoduleWidth ;
          Property barColor:TColor read FbarColor write FbarColor ;
          Property backColor:TColor read FbackColor write FbackColor ;
          Property selectedVersion:integer read FselectedVersion write FselectedVersion ;
          Property preferredVersion:integer read FpreferredVersion write FpreferredVersion ;
          Property eci:integer read Feci write Feci ;
          Property autoConfigurate:boolean read FautoConfigurate write FautoConfigurate ;
          Property code:String read Fcode write Fcode ;
          Property encoding:TQRCodeEncoding read Fencoding write Fencoding ;
          Property fnc1Mode:TQRCodeFNC1Mode read Ffnc1Mode write Ffnc1Mode ;
          Property applicationIndicator:integer read FapplicationIndicator write FapplicationIndicator ;
          Property correctionLevel:TQRCodeECLevel read FcorrectionLevel write FcorrectionLevel ;
          property AutoFit:boolean read FAutoFit write FAutoFit;

          procedure setCodeBinary(a:TQRIntegerArray);

          procedure paintBarcode(canvas:TCanvas);
          procedure paintBarcodeAutoSize(c:TCanvas);
          constructor Create(Owner:TComponent); override;
          destructor destroy();override;
	end;


procedure Register;
       
implementation

const countIndicator: array[0..2,0..4] of integer =((9,	10	,9	,8,	8),
        (26,	12,	11,	16,	10),
        (40,	14	,13,	16,	12));


const  C1: array[0..2] of integer =(4,4,5);
const  C2: array[0..2] of integer =(6,7,8);
const  C3: array[0..2] of integer =(6,8,9);
const  C4: array[0..2] of integer =(13,15,17);
const  C5: array[0..2] of integer =(11,15,16);
const  C6: array[0..2] of integer =(6,7,8);


{
  configuration of the versions
 }
const  CONF_VERSION=0;
const CONF_MODULES=1;
const CONF_FUNCTION_PATTERN_MODULES=2;
const CONF_FORMAT_MODULES=3;
const CONF_DATA_MODULES=4;
const CONF_DATA_CODEWORDS=5;
const CONF_REMINDER_BITS=6;

{
  MODE INDICATOR
}
const MODE_INDICATOR_NUMERIC=0001;// binary 0001
const MODE_INDICATOR_ALPHA=2; // binary 0010
const MODE_INDICATOR_BYTE=4; // binary 0100
const MODE_INDICATOR_KANJI=8; // binary 1000
const MODE_INDICATOR_FNC1_1=5; // binary 0101
const MODE_INDICATOR_FNC1_2=9; // binary 1001
const MODE_INDICATOR_ECI_BASIC=7; // binary 0111
const MODE_INDICATOR_ECI_NESTING_BEGIN=14; // binary 1110
const MODE_INDICATOR_ECI_NESTING_END=15; // binary 1111


const CONF2_VERSION=0;
const CONF2_LEVEL=1;
const CONF2_DATA_CODEWORDS=2;
const CONF2_DATA_BITS=3;
const CONF2_CAPACITY_NUMERIC=4;
const CONF2_CAPACITY_ALPHA=5;
const CONF2_CAPACITY_BYTE=6;
const CONF2_CAPACITY_KANJI=7;

const CONF3_VERSION=0;
const CONF3_TOTAL_CODEWORDS=1;
const CONF3_LEVEL=2;
const CONF3_ERROR_CODEWORDS=3;
const CONF3_EC_BLOCKS=4;
const CONF3_BLOCK_TOTAL_CODEWORDS=5;
const CONF3_BLOCK_DATA_CODEWORDS=6;
const CONF3_BLOCK_EC_CAPACITY=7;

const charSet: array[0..44,0..1] of string =(
('0',   '0'),	('6' ,   '6'),	('C' , '12')	,('I',   '18')	,('O'  , '24')	,('U'  , '30'),	(' ' , '36')	,('.' ,  '42'),
('1' ,   '1'),	('7' ,  '7')	,('D',   '13'),	('J' ,  '19'),	('P'  , '25'),	('V' ,  '31')	,('$'  , '37'),	('/'  , '43'),
('2' ,   '2'),	('8'  ,  '8')	,('E' ,  '14'),	('K' ,  '20'),	('Q'  , '26'),	('W' ,  '32')	,('%'  , '38'),	(':' ,  '44'),
('3' ,   '3'),	('9'   , '9')	,('F',   '15'),	('L' ,  '21'),	('R'  , '27'),	('X' ,  '33')	,('*' ,  '39'),
('4' ,   '4'),	('A'  , '10')	,('G',   '16'),	('M' ,  '22'),	('S' ,  '28'),	('Y' ,  '34')	,('+' , '40'),
('5' ,   '5'),	('B'   ,'11')	,('H',   '17'),	('N' ,  '23'),	('T',   '29'),	('Z' ,  '35')	,('-' , '41'));

const configuration: array[0..39,0..6] of integer =(
( 1,21, 202,31,  208,  26,0),
( 2,25, 235,31,  359,  44,7),
( 3,29, 243,31,  567,  70,7),
( 4,33, 251,31,  807, 100,7),
( 5,37, 259,31, 1079, 134,7),
( 6,41, 267,31, 1383, 172,7),
( 7,45, 390,67, 1568, 196,0),
( 8,49, 398,67, 1936, 242,0),
( 9,53, 406,67, 2336, 292,0),
(10,57, 414,67, 2768, 346,0),
(11,61, 422,67, 3232, 404,0),
(12,65, 430,67, 3728, 466,0),
(13,69, 438,67, 4256, 532,0),
(14,73, 611,67, 4651, 581,3),
(15,77, 619,67, 5243, 655,3),
(16,81, 627,67, 5867, 733,3),
(17,85, 635,67, 6523, 815,3),
(18,89, 643,67, 7211, 901,3),
(19,93, 651,67, 7931, 991,3),
(20,97, 659,67, 8683,1085,3),
(21,101, 882,67, 9252,1156,4),
(22,105, 890,67,10068,1258,4),
(23,109, 898,67,10916,1364,4),
(24,113, 906,67,11796,1474,4),
(25,117, 914,67,12708,1588,4),
(26,121, 922,67,13652,1706,4),
(27,125, 930,67,14628,1828,4),
(28,129,1203,67,15371,1921,3),
(29,133,1211,67,16411,2051,3),
(30,137,1219,67,17483,2185,3),
(31,141,1227,67,18587,2323,3),
(32,145,1235,67,19723,2465,3),
(33,149,1243,67,20891,2611,3),
(34,153,1251,67,22091,2761,3),
(35,157,1574,67,23008,2876,0),
(36,161,1582,67,24272,3034,0),
(37,165,1590,67,25568,3196,0),
(38,169,1598,67,26896,3362,0),
(39,173,1606,67,28256,3532,0),
(40,177,1614,67,29648,3706,0));


// table 13
const configuration3: array[0..39,0..7,0..7] of integer =(
((1,26,ord(LEVEL_L),7,1,26,19,2),
(1,26,ord(LEVEL_M),10,1,26,16,4),
(1,26,ord(LEVEL_Q),13,1,26,13,6),
(1,26,ord(LEVEL_H),17,1,26,9,8),
(0,0,ord(LEVEL_Q),0,0,0,0,0),
(0,0,ord(LEVEL_Q),0,0,0,0,0),
(0,0,ord(LEVEL_Q),0,0,0,0,0),
(0,0,ord(LEVEL_Q),0,0,0,0,0)),

((2,44,ord(LEVEL_L),10,1,44,34,4),
(2,44,ord(LEVEL_M),16,1,44,28,8),
(2,44,ord(LEVEL_Q),22,1,44,22,11),
(2,44,ord(LEVEL_H),28,1,44,16,14),
(0,0,ord(LEVEL_Q),0,0,0,0,0),
(0,0,ord(LEVEL_Q),0,0,0,0,0),
(0,0,ord(LEVEL_Q),0,0,0,0,0),
(0,0,ord(LEVEL_Q),0,0,0,0,0)),


((3,70,ord(LEVEL_L),15,1,70,55,7),
(3,70,ord(LEVEL_M),26,1,70,44,13),
(3,70,ord(LEVEL_Q),36,2,35,17,9),
(3,70,ord(LEVEL_H),44,2,35,13,11),
(0,0,ord(LEVEL_Q),0,0,0,0,0),
(0,0,ord(LEVEL_Q),0,0,0,0,0),
(0,0,ord(LEVEL_Q),0,0,0,0,0),
(0,0,ord(LEVEL_Q),0,0,0,0,0)),

((4,100,ord(LEVEL_L),20,1,100,80,10),
(4,100,ord(LEVEL_M),36,2,50,32,9),
(4,100,ord(LEVEL_Q),52,2,50,24,13),
(4,100,ord(LEVEL_H),64,4,25,9,8),
(0,0,ord(LEVEL_Q),0,0,0,0,0),
(0,0,ord(LEVEL_Q),0,0,0,0,0),
(0,0,ord(LEVEL_Q),0,0,0,0,0),
(0,0,ord(LEVEL_Q),0,0,0,0,0)),

((5,134,ord(LEVEL_L),26,1,134,108,13),
(5,134,ord(LEVEL_M),48,2,67,43,12),
(5,134,ord(LEVEL_Q),72,2    ,33,15,9),
(5,134,ord(LEVEL_Q),72,2    ,34,16,9),
(5,134,ord(LEVEL_H),88,2,33,11,11),
(5,134,ord(LEVEL_H),88,2 ,34,12,11),
(0,0,ord(LEVEL_Q),0,0,0,0,0),
(0,0,ord(LEVEL_Q),0,0,0,0,0)),

((6,172,ord(LEVEL_L),36,2,86,68,9),
(6,172,ord(LEVEL_M),64,4,43,27,8),
(6,172,ord(LEVEL_Q),96,4,43,19,12),
(6,172,ord(LEVEL_H),112,4,43,15,14),
(0,0,ord(LEVEL_Q),0,0,0,0,0),
(0,0,ord(LEVEL_Q),0,0,0,0,0),
(0,0,ord(LEVEL_Q),0,0,0,0,0),
(0,0,ord(LEVEL_Q),0,0,0,0,0)),


((7,196,ord(LEVEL_L),40,2,98,78,10),
(7,196,ord(LEVEL_M),72,4,49,31,9),
(7,196,ord(LEVEL_Q),108,2    ,32,14,9),
(7,196,ord(LEVEL_Q),108 ,4,33,15,9),
(7,196,ord(LEVEL_H),130,4,39,13,13),
(7,196,ord(LEVEL_H),130,1  ,40,14,13),
(0,0,ord(LEVEL_Q),0,0,0,0,0),
(0,0,ord(LEVEL_Q),0,0,0,0,0)),

((8,242,ord(LEVEL_L),48,2,121,97,12),
(8,242,ord(LEVEL_M),88,2    ,60,38,11),
(8,242,ord(LEVEL_M),88, 2  ,61,39,11),
(8,242,ord(LEVEL_Q),132,4 ,40,18,11),
(8,242,ord(LEVEL_Q) ,132,2  ,41,19,11),
(8,242,ord(LEVEL_H),156,4 ,40,14,13),
(8,242,ord(LEVEL_H),156 ,2 ,41,15,13),
(0,0,ord(LEVEL_Q),0,0,0,0,0)),

((9,292,ord(LEVEL_L),60,2,146,116,15),
(9,292,ord(LEVEL_M),110,3 ,58,36,11),
(9,292,ord(LEVEL_M),110 ,2,59,37,11),
(9,292,ord(LEVEL_Q),160,4 ,36,16,10),
(9,292,ord(LEVEL_Q),160, 4 ,37,17,10),
(9,292,ord(LEVEL_H),192,4  ,36,12,12),
(9,292,ord(LEVEL_H),192, 4,37,13,12),
(0,0,ord(LEVEL_Q),0,0,0,0,0)),

((10,346,ord(LEVEL_L),72,2 ,86,68,9),
(10,346,ord(LEVEL_L),72,2 ,87,69,9),
(10,346,ord(LEVEL_M),130,4 ,69,43,13),
(10,346,ord(LEVEL_M),130, 1 ,70,44,13),
(10,346,ord(LEVEL_Q),192,6 ,43,19,12),
(10,346,ord(LEVEL_Q),192,2,44,20,12),
(10,346,ord(LEVEL_H),224,6  ,43,15,14),
(10,346,ord(LEVEL_H),224,2,44,16,14)),

((11,404,ord(LEVEL_L),80,4,101,81,10),
(11,404,ord(LEVEL_M),150,1 ,80,50,15),
(11,404,ord(LEVEL_M),150, 4 ,81,51,15),
(11,404,ord(LEVEL_Q),224,4 ,50,22,14),
(11,404,ord(LEVEL_Q),224,4,51,23,14),
(11,404,ord(LEVEL_H),264,3 ,36,12,12),
(11,404,ord(LEVEL_H),264,  8,37,13,12),
(0,0,ord(LEVEL_Q),0,0,0,0,0)),

((12,466,ord(LEVEL_L),96,2 ,116,92,12),
(12,466,ord(LEVEL_L),96,2,117,93,12),
(12,466,ord(LEVEL_M),176,6 ,58,36,11),
(12,466,ord(LEVEL_M),176,2,59,37,11),
(12,466,ord(LEVEL_Q),260,4 ,46,20,13),
(12,466,ord(LEVEL_Q),260,6,47,21,13),
(12,466,ord(LEVEL_H),308,7 ,42,14,14),
(12,466,ord(LEVEL_H),308,4,43,15,14)),

((13,532,ord(LEVEL_L),104,4,133,107,13),
(13,532,ord(LEVEL_M),198,8 ,59,37,11),
(13,532,ord(LEVEL_M),198 , 1,60,38,11),
(13,532,ord(LEVEL_Q),288,8 ,44,20,12),
(13,532,ord(LEVEL_Q),288,  4,45,21,12),
(13,532,ord(LEVEL_H),352,12 ,33,11,11),
(13,532,ord(LEVEL_H),352,4,34,12,11),
(0,0,ord(LEVEL_Q),0,0,0,0,0)),

((14,581,ord(LEVEL_L),120,3 ,145,115,15),
(14,581,ord(LEVEL_L),120,1,146,116,15),
(14,581,ord(LEVEL_M),216,4 ,64,40,12),
(14,581,ord(LEVEL_M),216 , 5,65,41,12),
(14,581,ord(LEVEL_Q),320,11 ,36,16,10),
(14,581,ord(LEVEL_Q),320,5,37,17,10),
(14,581,ord(LEVEL_H),384,11 ,36,12,12),
(14,581,ord(LEVEL_H),384,5  ,37,13,12)),

((15,655,ord(LEVEL_L),132,5 ,109,87,11),
(15,655,ord(LEVEL_L),132,1,110,88,11),
(15,655,ord(LEVEL_M),240,5 ,65,41,12),
(15,655,ord(LEVEL_M),240,5,66,42,12),
(15,655,ord(LEVEL_Q),360,5 ,54,24,15),
(15,655,ord(LEVEL_Q),360,7,55,25,15),
(15,655,ord(LEVEL_H),432,11 ,36,12,12),
(15,655,ord(LEVEL_H),432,7,37,13,12)),

((16,733,ord(LEVEL_L),144,5 ,122,98,12),
(16,733,ord(LEVEL_L),144,1,123,99,12),
(16,733,ord(LEVEL_M),280,7 ,73,45,14),
(16,733,ord(LEVEL_M),280,3,74,46,14),
(16,733,ord(LEVEL_Q),408,15 ,43,19,12),
(16,733,ord(LEVEL_Q),408,2,44,20,12),
(16,733,ord(LEVEL_H),480,3 ,45,15,15),
(16,733,ord(LEVEL_H),480  ,  13,46,16,15)),

((17,815,ord(LEVEL_L),168,1 ,135,107,14),
(17,815,ord(LEVEL_L),168,5,136,108,14),
(17,815,ord(LEVEL_M),308,10 ,74,46,14),
(17,815,ord(LEVEL_M),308,1,75,47,14),
(17,815,ord(LEVEL_Q),448,1 ,50,22,14),
(17,815,ord(LEVEL_Q),448,15,51,23,14),
(17,815,ord(LEVEL_H),532,2 ,42,14,14),
(17,815,ord(LEVEL_H),532,17,43,15,14)),

((18,901,ord(LEVEL_L),180,5 ,150,120,15),
(18,901,ord(LEVEL_L),180,1,151,121,15),
(18,901,ord(LEVEL_M),338,9 ,69,43,13),
(18,901,ord(LEVEL_M),338,4,70,44,13),
(18,901,ord(LEVEL_Q),504,17 ,50,22,14),
(18,901,ord(LEVEL_Q),504,1,51,23,14),
(18,901,ord(LEVEL_H),588,2 ,42,14,14),
(18,901,ord(LEVEL_H),588,19,43,15,14)),

((19,991,ord(LEVEL_L),196,3 ,141,113,14),
(19,991,ord(LEVEL_L),196,4,142,114,14),
(19,991,ord(LEVEL_M),364,3 ,70,44,13),
(19,991,ord(LEVEL_M),364,11,71,45,13),
(19,991,ord(LEVEL_Q),546,17 ,47,21,13),
(19,991,ord(LEVEL_Q),546,4,48,22,13),
(19,991,ord(LEVEL_H),650,9 ,39,13,13),
(19,991,ord(LEVEL_H),650,16,40,14,13)),

((20,1085,ord(LEVEL_L),224,3 ,135,107,14),
(20,1085,ord(LEVEL_L),224,5,136,108,14),
(20,1085,ord(LEVEL_M),416,3 ,67,41,13),
(20,1085,ord(LEVEL_M),416,13,68,42,13),
(20,1085,ord(LEVEL_Q),600,15 ,54,24,15),
(20,1085,ord(LEVEL_Q),600,5,55,25,15),
(20,1085,ord(LEVEL_H),700,15 ,43,15,14),
(20,1085,ord(LEVEL_H),700,10,44,16,14)),

((21,1156,ord(LEVEL_L),224,4 ,144,116,14),
(21,1156,ord(LEVEL_L),224,4 ,145,117,14),
(21,1156,ord(LEVEL_M),442,17,68,42,13),
(21,1156,ord(LEVEL_Q),644,17 ,50,22,14),
(21,1156,ord(LEVEL_Q),644,6,51,23,14),
(21,1156,ord(LEVEL_H),750,19 ,46,16,15),
(21,1156,ord(LEVEL_H),750, 6,47,17,15),
(0,0,ord(LEVEL_Q),0,0,0,0,0)),

((22,1258,ord(LEVEL_L),252,2 ,139,111,14),
(22,1258,ord(LEVEL_L),252,7,140,112,14),
(22,1258,ord(LEVEL_M),476,17,74,46,14),
(22,1258,ord(LEVEL_Q),690,7 ,54,24,15),
(22,1258,ord(LEVEL_Q),690,16, 55,25,15),
(22,1258,ord(LEVEL_H),816,34,37,13,12),
(0,0,ord(LEVEL_Q),0,0,0,0,0),
(0,0,ord(LEVEL_Q),0,0,0,0,0)),

((23,1364,ord(LEVEL_L),270,4 ,151,121,15),
(23,1364,ord(LEVEL_L),270,5, 152,122,15),
(23,1364,ord(LEVEL_M),504,4 ,75,47,14),
(23,1364,ord(LEVEL_M),504,14,76,48,14),
(23,1364,ord(LEVEL_Q),750,11 ,54,24,15),
(23,1364,ord(LEVEL_Q),750,14,55,25,15),
(23,1364,ord(LEVEL_H),900,16 ,45,15,15),
(23,1364,ord(LEVEL_H),900,14,46,16,15)),

((24,1474,ord(LEVEL_L),300,6 ,147,117,15),
(24,1474,ord(LEVEL_L),300,4,148,118,15),
(24,1474,ord(LEVEL_M),560,6 ,73,45,14),
(24,1474,ord(LEVEL_M),560,14,74,46,14),
(24,1474,ord(LEVEL_Q),810,11,54,24,15),
(24,1474,ord(LEVEL_Q),810,16,55,25,15),
(24,1474,ord(LEVEL_H),960,30,46,16,15),
(24,1474,ord(LEVEL_H),960,2,47,17,15)),

((25,1588,ord(LEVEL_L),312,8 ,132,106,13),
(25,1588,ord(LEVEL_L),312,4,133,107,13),
(25,1588,ord(LEVEL_M),588,8 ,75,47,14),
(25,1588,ord(LEVEL_M),588,13,76,48,14),
(25,1588,ord(LEVEL_Q),870,7 ,54,24,15),
(25,1588,ord(LEVEL_Q),870,22,55,25,15),
(25,1588,ord(LEVEL_H),1050,22 ,45,15,15),
(25,1588,ord(LEVEL_H),1050,13,46,16,15)),

((26,1706,ord(LEVEL_L),336,10 ,142,114,14),
(26,1706,ord(LEVEL_L),336,2,143,115,14),
(26,1706,ord(LEVEL_M),644,19 ,74,46,14),
(26,1706,ord(LEVEL_M),644,4,75,47,14),
(26,1706,ord(LEVEL_Q),952,28 ,50,22,14),
(26,1706,ord(LEVEL_Q),952,6,51,23,14),
(26,1706,ord(LEVEL_H),1110,33 ,46,16,15),
(26,1706,ord(LEVEL_H),1110,4,47,17,15)),

((27,1828,ord(LEVEL_L),360,8 ,152,122,15),
(27,1828,ord(LEVEL_L),360,4,153,123,15),
(27,1828,ord(LEVEL_M),700,22 ,73,45,14),
(27,1828,ord(LEVEL_M),700,3,74,46,14),
(27,1828,ord(LEVEL_Q),1020,8 ,53,23,15),
(27,1828,ord(LEVEL_Q),1020,26,54,24,15),
(27,1828,ord(LEVEL_H),1200,12 ,45,15,15),
(27,1828,ord(LEVEL_H),1200,28,46,16,15)),

((28,1921,ord(LEVEL_L),390,3 ,147,117,15),
(28,1921,ord(LEVEL_L),390,10,148,118,15),
(28,1921,ord(LEVEL_M),728,3 ,73,45,14),
(28,1921,ord(LEVEL_M),728,23,74,46,14),
(28,1921,ord(LEVEL_Q),1050,4 ,54,24,15),
(28,1921,ord(LEVEL_Q),1050,31,55,25,15),
(28,1921,ord(LEVEL_H),1260,11 ,45,15,15),
(28,1921,ord(LEVEL_H),1260,31,46,16,15)),

((29,2051,ord(LEVEL_L),420,7 ,146,116,15),
(29,2051,ord(LEVEL_L),420,7,147,117,15),
(29,2051,ord(LEVEL_M),784,21 ,73,45,14),
(29,2051,ord(LEVEL_M),784,7,74,46,14),
(29,2051,ord(LEVEL_Q),1140,1 ,53,23,15),
(29,2051,ord(LEVEL_Q),1140,37,54,24,15),
(29,2051,ord(LEVEL_H),1350,19 ,45,15,15),
(29,2051,ord(LEVEL_H),1350,26,46,16,15)),

((30,2185,ord(LEVEL_L),450,5 ,145,115,15),
(30,2185,ord(LEVEL_L),450,10,146,116,15),
(30,2185,ord(LEVEL_M),812,19 ,75,47,14),
(30,2185,ord(LEVEL_M),812,10,76,48,14),
(30,2185,ord(LEVEL_Q),1200,15 ,54,24,15),
(30,2185,ord(LEVEL_Q),1200,25,55,25,15),
(30,2185,ord(LEVEL_H),1440,23 ,45,15,15),
(30,2185,ord(LEVEL_H),1440,25,46,16,15)),

((31,2323,ord(LEVEL_L),480,13 ,145,115,15),
(31,2323,ord(LEVEL_L),480,3,146,116,15),
(31,2323,ord(LEVEL_M),868,2 ,74,46,14),
(31,2323,ord(LEVEL_M),868,29,75,47,14),
(31,2323,ord(LEVEL_Q),1290,42 ,54,24,15),
(31,2323,ord(LEVEL_Q),1290,1,55,25,15),
(31,2323,ord(LEVEL_H),1530,23 ,45,15,15),
(31,2323,ord(LEVEL_H),1530,28,46,16,15)),

((32,2465,ord(LEVEL_L),510,17,145,115,15),
(32,2465,ord(LEVEL_M),924,10 ,74,46,14),
(32,2465,ord(LEVEL_M),924,23,75,47,14),
(32,2465,ord(LEVEL_Q),1350,10 ,54,24,15),
(32,2465,ord(LEVEL_Q),1350,35,55,25,15),
(32,2465,ord(LEVEL_H),1620,19 ,45,15,15),
(32,2465,ord(LEVEL_H),1620,35,46,16,15),
(0,0,ord(LEVEL_Q),0,0,0,0,0)),

((33,2611,ord(LEVEL_L),540,17 ,145,115,15),
(33,2611,ord(LEVEL_L),540,1,146,116,15),
(33,2611,ord(LEVEL_M),980,14 ,74,46,14),
(33,2611,ord(LEVEL_M),980,21,75,47,14),
(33,2611,ord(LEVEL_Q),1440,29 ,54,24,15),
(33,2611,ord(LEVEL_Q),1440,19,55,25,15),
(33,2611,ord(LEVEL_H),1710,11 ,45,15,15),
(33,2611,ord(LEVEL_H),1710,46,46,16,15)),

((34,2761,ord(LEVEL_L),570,13 ,145,115,15),
(34,2761,ord(LEVEL_L),570,6,146,116,15),
(34,2761,ord(LEVEL_M),1036,14 ,74,46,14),
(34,2761,ord(LEVEL_M),1036,23,75,47,14),
(34,2761,ord(LEVEL_Q),1530,44 ,54,24,15),
(34,2761,ord(LEVEL_Q),1530,7,55,25,15),
(34,2761,ord(LEVEL_H),1800,59 ,46,16,15),
(34,2761,ord(LEVEL_H),1800,1,47,17,15)),

((35,2876,ord(LEVEL_L),570,12 ,151,121,15),
(35,2876,ord(LEVEL_L),570,7,152,122,15),
(35,2876,ord(LEVEL_M),1064,12 ,75,47,14),
(35,2876,ord(LEVEL_M),1064,26,76,48,14),
(35,2876,ord(LEVEL_Q),1590,39 ,54,24,15),
(35,2876,ord(LEVEL_Q),1590,14,55,25,15),
(35,2876,ord(LEVEL_H),1890,22 ,45,15,15),
(35,2876,ord(LEVEL_H),1890,41,46,16,15)),

((36,3034,ord(LEVEL_L),600,6 ,151,121,15),
(36,3034,ord(LEVEL_L),600,14,152,122,15),
(36,3034,ord(LEVEL_M),1120,6 ,75,47,14),
(36,3034,ord(LEVEL_M),1120,34,76,48,14),
(36,3034,ord(LEVEL_Q),1680,46 ,54,24,15),
(36,3034,ord(LEVEL_Q),1680,10,55,25,15),
(36,3034,ord(LEVEL_H),1980,2 ,45,15,15),
(36,3034,ord(LEVEL_H),1980,64,46,16,15)),

((37,3196,ord(LEVEL_L),630,17 ,152,122,15),
(37,3196,ord(LEVEL_L),630,4,153,123,15),
(37,3196,ord(LEVEL_M),1204,29 ,74,46,14),
(37,3196,ord(LEVEL_M),1204,14,75,47,14),
(37,3196,ord(LEVEL_Q),1770,49 ,54,24,15),
(37,3196,ord(LEVEL_Q),1770,10,55,25,15),
(37,3196,ord(LEVEL_H),2100,24 ,45,15,15),
(37,3196,ord(LEVEL_H),2100,46,46,16,15)),

((38,3362,ord(LEVEL_L),660,4 ,152,122,15),
(38,3362,ord(LEVEL_L),660,18,153,123,15),
(38,3362,ord(LEVEL_M),1260,13 ,74,46,14),
(38,3362,ord(LEVEL_M),1260,32,75,47,14),
(38,3362,ord(LEVEL_Q),1860,48 ,54,24,15),
(38,3362,ord(LEVEL_Q),1860,14,55,25,15),
(38,3362,ord(LEVEL_H),2220,42 ,45,15,15),
(38,3362,ord(LEVEL_H),2220,32,46,16,15)),

((39,3532,ord(LEVEL_L),720,20 ,147,117,15),
(39,3532,ord(LEVEL_L),720,4,148,118,15),
(39,3532,ord(LEVEL_M),1316,40 ,75,47,14),
(39,3532,ord(LEVEL_M),1316,7,76,48,14),
(39,3532,ord(LEVEL_Q),1950,43 ,54,24,15),
(39,3532,ord(LEVEL_Q),1950,22,55,25,15),
(39,3532,ord(LEVEL_H),2310,10 ,45,15,15),
(39,3532,ord(LEVEL_H),2310,67,46,16,15)),

((40,3706,ord(LEVEL_L),750,19 ,148,118,15),
(40,3706,ord(LEVEL_L),750,6,149,119,15),
(40,3706,ord(LEVEL_M),1372,18 ,75,47,14),
(40,3706,ord(LEVEL_M),1372,31,76,48,14),
(40,3706,ord(LEVEL_Q),2040,34 ,54,24,15),
(40,3706,ord(LEVEL_Q),2040,34  ,55,25,15),
(40,3706,ord(LEVEL_H),2430,20 ,45,15,15),
(40,3706,ord(LEVEL_H),2430,61,46,16,15)));



// TABLE 7
const configuration2: array[0..39,0..3,0..7] of integer =(
((1 , ord(LEVEL_L) , 19 , 152 , 41 , 25 , 17 , 10),
( 1 , ord(LEVEL_M) , 16 , 128 , 34 , 20 , 14 , 8),
( 1 , ord(LEVEL_Q) , 13 , 104 , 27 , 16 , 11 , 7),
( 1 , ord(LEVEL_H) , 9 , 72 , 17 , 10 , 7 , 4)),
(( 2 , ord(LEVEL_L) , 34 , 272 , 77 , 47 , 32 , 20),
( 2 , ord(LEVEL_M) , 28 , 224 , 63 , 38 , 26 , 16),
( 2 , ord(LEVEL_Q) , 22 , 176 , 48 , 29 , 20 , 12),
( 2 , ord(LEVEL_H) , 16 , 128 , 34 , 20 , 14 , 8)),
(( 3 , ord(LEVEL_L) , 55 , 440 , 127 , 77 , 53 , 32),
( 3 , ord(LEVEL_M) , 44 , 352 , 101 , 61 , 42 , 26),
( 3 , ord(LEVEL_Q) , 34 , 272 , 77 , 47 , 32 , 20),
( 3 , ord(LEVEL_H) , 26 , 208 , 58 , 35 , 24 , 15)),
(( 4 , ord(LEVEL_L) , 80 , 640 , 187 , 114 , 78 , 48),
( 4 , ord(LEVEL_M) , 64 , 512 , 149 , 90 , 62 , 38),
( 4 , ord(LEVEL_Q) , 48 , 384 , 111 , 67 , 46 , 28),
( 4 , ord(LEVEL_H) , 36 , 288 , 82 , 50 , 34 , 21)),
(( 5 , ord(LEVEL_L) , 108 , 864 , 255 , 154 , 106 , 65),
( 5 , ord(LEVEL_M) , 86 , 688 , 202 , 122 , 84 , 52),
( 5 , ord(LEVEL_Q) , 62 , 496 , 144 , 87 , 60 , 37),
( 5 , ord(LEVEL_H) , 46 , 368 , 106 , 64 , 44 , 27)),
(( 6 , ord(LEVEL_L) , 136 , 1088 , 322 , 195 , 134 , 82),
( 6 , ord(LEVEL_M) , 108 , 864 , 255 , 154 , 106 , 65),
( 6 , ord(LEVEL_Q) , 76 , 608 , 178 , 108 , 74 , 45),
( 6 , ord(LEVEL_H) , 60 , 480 , 139 , 84 , 58 , 36)),
(( 7 , ord(LEVEL_L) , 156 , 1248 , 370 , 224 , 154 , 95),
( 7 , ord(LEVEL_M) , 124 , 992 , 293 , 178 , 122 , 75),
( 7 , ord(LEVEL_Q) , 88 , 704 , 207 , 125 , 86 , 53),
( 7 , ord(LEVEL_H) , 66 , 528 , 154 , 93 , 64 , 39)),
(( 8 , ord(LEVEL_L) , 194 , 1552 , 461 , 279 , 192 , 118),
( 8 , ord(LEVEL_M) , 154 , 1232 , 365 , 221 , 152 , 93),
( 8 , ord(LEVEL_Q) , 110 , 880 , 259 , 157 , 108 , 66),
( 8 , ord(LEVEL_H) , 86 , 688 , 202 , 122 , 84 , 52)),
(( 9 , ord(LEVEL_L) , 232 , 1856 , 552 , 335 , 230 , 141),
( 9 , ord(LEVEL_M) , 182 , 1456 , 432 , 262 , 180 , 111),
( 9 , ord(LEVEL_Q) , 132 , 1056 , 312 , 189 , 130 , 80),
( 9 , ord(LEVEL_H) , 100 , 800 , 235 , 143 , 98 , 60)),
(( 10 , ord(LEVEL_L) , 274 , 2192 , 652 , 395 , 271 , 167),
( 10 , ord(LEVEL_M) , 216 , 1728 , 513 , 311 , 213 , 131),
( 10 , ord(LEVEL_Q) , 154 , 1232 , 364 , 221 , 151 , 93),
( 10 , ord(LEVEL_H) , 122 , 976 , 288 , 174 , 119 , 74)),
(( 11 , ord(LEVEL_L) , 324 , 2592 , 772 , 468 , 321 , 198),
( 11 , ord(LEVEL_M) , 254 , 2032 , 604 , 366 , 251 , 155),
( 11 , ord(LEVEL_Q) , 180 , 1440 , 427 , 259 , 177 , 109),
( 11 , ord(LEVEL_H) , 140 , 1120 , 331 , 200 , 137 , 85)),
(( 12 , ord(LEVEL_L) , 370 , 2960 , 883 , 535 , 367 , 226),
( 12 , ord(LEVEL_M) , 290 , 2320 , 691 , 419 , 287 , 177),
( 12 , ord(LEVEL_Q) , 206 , 1648 , 489 , 296 , 203 , 125),
( 12 , ord(LEVEL_H) , 158 , 1264 , 374 , 227 , 155 , 96)),
(( 13 , ord(LEVEL_L) , 428 , 3424 , 1022 , 619 , 425 , 262),
( 13 , ord(LEVEL_M) , 334 , 2672 , 796 , 483 , 331 , 204),
( 13 , ord(LEVEL_Q) , 244 , 1952 , 580 , 352 , 241 , 149),
( 13 , ord(LEVEL_H) , 180 , 1440 , 427 , 259 , 177 , 109)),
(( 14 , ord(LEVEL_L) , 461 , 3688 , 1101 , 667 , 458 , 282),
( 14 , ord(LEVEL_M) , 365 , 2920 , 871 , 528 , 362 , 223),
( 14 , ord(LEVEL_Q) , 261 , 2088 , 621 , 376 , 258 , 159),
( 14 , ord(LEVEL_H) , 197 , 1576 , 468 , 283 , 194 , 120)),
(( 15 , ord(LEVEL_L) , 523 , 4184 , 1250 , 758 , 520 , 320),
( 15 , ord(LEVEL_M) , 415 , 3320 , 991 , 600 , 412 , 254),
( 15 , ord(LEVEL_Q) , 295 , 2360 , 703 , 426 , 292 , 180),
( 15 , ord(LEVEL_H) , 223 , 1784 , 530 , 321 , 220 , 136)),
(( 16 , ord(LEVEL_L) , 589 , 4712 , 1408 , 854 , 586 , 361),
( 16 , ord(LEVEL_M) , 453 , 3624 , 1082 , 656 , 450 , 277),
( 16 , ord(LEVEL_Q) , 325 , 2600 , 775 , 470 , 322 , 198),
( 16 , ord(LEVEL_H) , 253 , 2024 , 602 , 365 , 250 , 154)),
(( 17 , ord(LEVEL_L) , 647 , 5176 , 1548 , 938 , 644 , 397),
( 17 , ord(LEVEL_M) , 507 , 4056 , 1212 , 734 , 504 , 310),
( 17 , ord(LEVEL_Q) , 367 , 2936 , 876 , 531 , 364 , 224),
( 17 , ord(LEVEL_H) , 283 , 2264 , 674 , 408 , 280 , 173)),
(( 18 , ord(LEVEL_L) , 721 , 5768 , 1725 , 1046 , 718 , 442),
( 18 , ord(LEVEL_M) , 563 , 4504 , 1346 , 816 , 560 , 345),
( 18 , ord(LEVEL_Q) , 397 , 3176 , 948 , 574 , 394 , 243),
( 18 , ord(LEVEL_H) , 313 , 2504 , 746 , 452 , 310 , 191)),
(( 19 , ord(LEVEL_L) , 795 , 6360 , 1903 , 1153 , 792 , 488),
( 19 , ord(LEVEL_M) , 627 , 5016 , 1500 , 909 , 624 , 384),
( 19 , ord(LEVEL_Q) , 445 , 3560 , 1063 , 644 , 442 , 272),
( 19 , ord(LEVEL_H) , 341 , 2728 , 813 , 493 , 338 , 208)),
(( 20 , ord(LEVEL_L) , 861 , 6888 , 2061 , 1249 , 858 , 528),
( 20 , ord(LEVEL_M) , 669 , 5352 , 1600 , 970 , 666 , 410),
( 20 , ord(LEVEL_Q) , 485 , 3880 , 1159 , 702 , 482 , 297),
( 20 , ord(LEVEL_H) , 385 , 3080 , 919 , 557 , 382 , 235)),
(( 21 , ord(LEVEL_L) , 932 , 7456 , 2232 , 1352 , 929 , 572),
( 21 , ord(LEVEL_M) , 714 , 5712 , 1708 , 1035 , 711 , 438),
( 21 , ord(LEVEL_Q) , 512 , 4096 , 1224 , 742 , 509 , 314),
( 21 , ord(LEVEL_H) , 406 , 3248 , 969 , 587 , 403 , 248)),
(( 22 , ord(LEVEL_L) , 1006 , 8048 , 2409 , 1460 , 1003 , 618),
( 22 , ord(LEVEL_M) , 782 , 6256 , 1872 , 1134 , 779 , 480),
( 22 , ord(LEVEL_Q) , 568 , 4544 , 1358 , 823 , 565 , 348),
( 22 , ord(LEVEL_H) , 442 , 3536 , 1056 , 640 , 439 , 270)),
(( 23 , ord(LEVEL_L) , 1094 , 8752 , 2620 , 1588 , 1091 , 672),
( 23 , ord(LEVEL_M) , 860 , 6880 , 2059 , 1248 , 857 , 528),
( 23 , ord(LEVEL_Q) , 614 , 4912 , 1468 , 890 , 611 , 376),
( 23 , ord(LEVEL_H) , 464 , 3712 , 1108 , 672 , 461 , 284)),
(( 24 , ord(LEVEL_L) , 1174 , 9392 , 2812 , 1704 , 1171 , 721),
( 24 , ord(LEVEL_M) , 914 , 7312 , 2188 , 1326 , 911 , 561),
( 24 , ord(LEVEL_Q) , 664 , 5312 , 1588 , 963 , 661 , 407),
( 24 , ord(LEVEL_H) , 514 , 4112 , 1228 , 744 , 511 , 315)),
(( 25 , ord(LEVEL_L) , 1276 , 10208 , 3057 , 1853 , 1273 , 784),
( 25 , ord(LEVEL_M) , 1000 , 8000 , 2395 , 1451 , 997 , 614),
( 25 , ord(LEVEL_Q) , 718 , 5744 , 1718 , 1041 , 715 , 440),
( 25 , ord(LEVEL_H) , 538 , 4304 , 1286 , 779 , 535 , 330)),
(( 26 , ord(LEVEL_L) , 1370 , 10960 , 3283 , 1990 , 1367 , 842),
( 26 , ord(LEVEL_M) , 1062 , 8496 , 2544 , 1542 , 1059 , 652),
( 26 , ord(LEVEL_Q) , 754 , 6032 , 1804 , 1094 , 751 , 462),
( 26 , ord(LEVEL_H) , 596 , 4768 , 1425 , 864 , 593 , 365)),
(( 27 , ord(LEVEL_L) , 1468 , 11744 , 3517 , 2132 , 1465 , 902),
( 27 , ord(LEVEL_M) , 1128 , 9024 , 2701 , 1637 , 1125 , 692),
( 27 , ord(LEVEL_Q) , 808 , 6464 , 1933 , 1172 , 805 , 496),
( 27 , ord(LEVEL_H) , 628 , 5024 , 1501 , 910 , 625 , 385)),
(( 28 , ord(LEVEL_L) , 1531 , 12248 , 3669 , 2223 , 1528 , 940),
( 28 , ord(LEVEL_M) , 1193 , 9544 , 2857 , 1732 , 1190 , 732),
( 28 , ord(LEVEL_Q) , 871 , 6968 , 2085 , 1263 , 868 , 534),
( 28 , ord(LEVEL_H) , 661 , 5288 , 1581 , 958 , 658 , 405)),
(( 29 , ord(LEVEL_L) , 1631 , 13048 , 3909 , 2369 , 1628 , 1002),
( 29 , ord(LEVEL_M) , 1267 , 10136 , 3035 , 1839 , 1264 , 778),
( 29 , ord(LEVEL_Q) , 911 , 7288 , 2181 , 1322 , 908 , 559),
( 29 , ord(LEVEL_H) , 701 , 5608 , 1677 , 1016 , 698 , 430)),
(( 30 , ord(LEVEL_L) , 1735 , 13880 , 4158 , 2520 , 1732 , 1066),
( 30 , ord(LEVEL_M) , 1373 , 10984 , 3289 , 1994 , 1370 , 843),
( 30 , ord(LEVEL_Q) , 985 , 7880 , 2358 , 1429 , 982 , 604),
( 30 , ord(LEVEL_H) , 745 , 5960 , 1782 , 1080 , 742 , 457)),
(( 31 , ord(LEVEL_L) , 1843 , 14744 , 4417 , 2677 , 1840 , 1132),
( 31 , ord(LEVEL_M) , 1455 , 11640 , 3486 , 2113 , 1452 , 894),
( 31 , ord(LEVEL_Q) , 1033 , 8264 , 2473 , 1499 , 1030 , 634),
( 31 , ord(LEVEL_H) , 793 , 6344 , 1897 , 1150 , 790 , 486)),
(( 32 , ord(LEVEL_L) , 1955 , 15640 , 4686 , 2840 , 1952 , 1201),
( 32 , ord(LEVEL_M) , 1541 , 12328 , 3693 , 2238 , 1538 , 947),
( 32 , ord(LEVEL_Q) , 1115 , 8920 , 2670 , 1618 , 1112 , 684),
( 32 , ord(LEVEL_H) , 845 , 6760 , 2022 , 1226 , 842 , 518)),
(( 33 , ord(LEVEL_L) , 2071 , 16568 , 4965 , 3009 , 2068 , 1273),
( 33 , ord(LEVEL_M) , 1631 , 13048 , 3909 , 2369 , 1628 , 1002),
( 33 , ord(LEVEL_Q) , 1171 , 9368 , 2805 , 1700 , 1168 , 719),
( 33 , ord(LEVEL_H) , 901 , 7208 , 2157 , 1307 , 898 , 553)),
(( 34 , ord(LEVEL_L) , 2191 , 17528 , 5253 , 3183 , 2188 , 1347),
( 34 , ord(LEVEL_M) , 1725 , 13800 , 4134 , 2506 , 1722 , 1060),
( 34 , ord(LEVEL_Q) , 1231 , 9848 , 2949 , 1787 , 1228 , 756),
( 34 , ord(LEVEL_H) , 961 , 7688 , 2301 , 1394 , 958 , 590)),
(( 35 , ord(LEVEL_L) , 2306 , 18448 , 5529 , 3351 , 2303 , 1417),
( 35 , ord(LEVEL_M) , 1812 , 14496 , 4343 , 2632 , 1809 , 1113),
( 35 , ord(LEVEL_Q) , 1286 , 10288 , 3081 , 1867 , 1283 , 790),
( 35 , ord(LEVEL_H) , 986 , 7888 , 2361 , 1431 , 983 , 605)),
(( 36 , ord(LEVEL_L) , 2434 , 19472 , 5836 , 3537 , 2431 , 1496),
( 36 , ord(LEVEL_M) , 1914 , 15312 , 4588 , 2780 , 1911 , 1176),
( 36 , ord(LEVEL_Q) , 1354 , 10832 , 3244 , 1966 , 1351 , 832),
( 36 , ord(LEVEL_H) , 1054 , 8432 , 2524 , 1530 , 1051 , 647)),
(( 37 , ord(LEVEL_L) , 2566 , 20528 , 6153 , 3729 , 2563 , 1577),
( 37 , ord(LEVEL_M) , 1992 , 15936 , 4775 , 2894 , 1989 , 1224),
( 37 , ord(LEVEL_Q) , 1426 , 11408 , 3417 , 2071 , 1423 , 876),
( 37 , ord(LEVEL_H) , 1096 , 8768 , 2625 , 1591 , 1093 , 673)),
(( 38 , ord(LEVEL_L) , 2702 , 21616 , 6479 , 3927 , 2699 , 1661),
( 38 , ord(LEVEL_M) , 2102 , 16816 , 5039 , 3054 , 2099 , 1292),
( 38 , ord(LEVEL_Q) , 1502 , 12016 , 3599 , 2181 , 1499 , 923),
( 38 , ord(LEVEL_H) , 1142 , 9136 , 2735 , 1658 , 1139 , 701)),
(( 39 , ord(LEVEL_L) , 2812 , 22496 , 6743 , 4087 , 2809 , 1729),
( 39 , ord(LEVEL_M) , 2216 , 17728 , 5313 , 3220 , 2213 , 1362),
( 39 , ord(LEVEL_Q) , 1582 , 12656 , 3791 , 2298 , 1579 , 972),
( 39 , ord(LEVEL_H) , 1222 , 9776 , 2927 , 1774 , 1219 , 750)),
(( 40 , ord(LEVEL_L) , 2956 , 23648 , 7089 , 4296 , 2953 , 1817),
( 40 , ord(LEVEL_M) , 2334 , 18672 , 5596 , 3391 , 2331 , 1435),
( 40 , ord(LEVEL_Q) , 1666 , 13328 , 3993 , 2420 , 1663 , 1024),
( 40 , ord(LEVEL_H) , 1276 , 10208 , 3057 , 1852 , 1273 , 784)));



function TArrayVector.size():integer;
begin
     result:=Fsize;
end;

function TArrayVector.elementAt(index:integer):TQRVector;
begin
     result:=Farray[index];
end;

procedure TArrayVector.addElement(element:TQRVector);
var
i:integer;
newArray:TQRMatrix;
begin

     if (Fsize=Fcapacity)  then begin
          setLength(newArray,Fcapacity+100);
          for i:=0 to Fsize-1 do newArray[i]:=Farray[i];
          Farray:=newArray;
     end;

     Farray[Fsize]:=element;
     Fsize:=Fsize+1;
end;




constructor TArrayVector.create();
begin
   Fsize:=0;
   Fcapacity:=100;
   setlength(Farray,Fcapacity);
end;


{
 * create codewords
 }
function TQRCode.createCodewords(var bs:TBitString;version:integer;ecLevel:integer):TQRVector;
var
terminatorBits:integer;
remainingBits:integer;
padBits:integer;
totalDataCodewords:integer;
codeWCount:integer;
codeW:array of integer;
i:integer;
h:integer;
j:integer;
nextPadCW:integer;
pointer:integer;
ecCodewords:integer;
finalCodewordsCount:integer;
blockData:TArrayVector;
blockEC:TArrayVector;
finalCodewords:TQRVector;
pos:integer;
count:integer;
moreData:boolean;
blockIndex:integer;
block:array of integer;
data:TQRVector;
ecData:TQRVector;
varray:TQRVector;
begin

  // add terminator
  {
  The end of the data in the complete symbol is indicated by a 4 bit terminator 0000, which is omitted or abbreviated if the remaining symbol capacity after the data bit stream is less than 4 bits.  The terminator is not a Mode Indicator as such.
  }
  terminatorBits:=4;
  remainingBits:=configuration2[version-1][ecLevel][CONF2_DATA_BITS]-bs.getLength();
  if (remainingBits<0) then remainingBits:=0;
  if (remainingBits<4) then terminatorBits:=remainingBits;

  bs.addBits(0,terminatorBits);
  remainingBits:=remainingBits-terminatorBits;

  // add 0 to get groups of 8 bits
  padBits:=0;
  if ((bs.getLength() mod 8)<>0) then padBits:=8-(bs.getLength() mod 8);
  if (remainingBits<padBits) then padBits:=  remainingBits;
  bs.addBits(0,padBits);
  remainingBits:=remainingBits-padBits;


  // add now padding codewords
  totalDataCodewords:=configuration2[version-1][ecLevel][CONF2_DATA_CODEWORDS];

  setLength(codeW,totalDataCodewords);
  codeWCount:=trunc(bs.getLength() / 8);

  if (totalDataCodewords<codeWCount) then
  begin
     //throw new Exception("Too many codewords (" + codeWCount + ") for version "+ version);
     exit;
  end;

  for i:=0 to codeWCount-1 do codeW[i]:=bs.getAndRemoveBits(8);

  nextPadCW:=236; // 11101100
  for i:=codeWCount to totalDataCodewords-1 do begin
      //bs.addBits(nextPadCW,8);
      codeW[i]:=nextPadCW;
      if (nextPadCW=236) then nextPadCW:=17 // 00010001
      else nextPadCW:=236; // 11101100
  end;

  // create now blocks
  pointer:=0;
  finalCodewordsCount:=0;
  blockData:=TArrayVector.create();
  blockEC:=TArrayVector.create();
  for i:=0 to High(configuration3[version-1]) do  begin
      if (configuration3[version-1][i][0]>0) then
      if (configuration3[version-1][i][CONF3_LEVEL]=ecLevel) then begin
       for blockIndex:=0 to  configuration3[version-1][i][CONF3_EC_BLOCKS]-1 do begin
        setLength(block,configuration3[version-1][i][CONF3_BLOCK_TOTAL_CODEWORDS]+1);

        for j:=0 to configuration3[version-1][i][CONF3_BLOCK_DATA_CODEWORDS]-1 do begin
             block[j]:=codeW[pointer];
             pointer:=pointer+1;
        end;

        ecCodewords:=configuration3[version-1][i][CONF3_BLOCK_TOTAL_CODEWORDS]-configuration3[version-1][i][CONF3_BLOCK_DATA_CODEWORDS];
        // calculate ec codewords
        calcRS(block,configuration3[version-1][i][CONF3_BLOCK_DATA_CODEWORDS],ecCodewords); // 16,10

        setLength(data,configuration3[version-1][i][CONF3_BLOCK_DATA_CODEWORDS]);
        //System.arraycopy(block,0,data,0,data.length);
        for h:=0 to High(data) do data[h]:=block[h];

        blockData.addElement(data);
        finalCodewordsCount:=finalCodewordsCount+Length(data);

        setLength(ecData,ecCodewords);
        //System.arraycopy(block,configuration3[version-1][i][CONF3_BLOCK_DATA_CODEWORDS],ecData,0,ecData.length);
        for h:=0 to High(ecData) do ecData[h]:=block[configuration3[version-1][i][CONF3_BLOCK_DATA_CODEWORDS]+h];

        blockEC.addElement(ecData);
        finalCodewordsCount:=finalCodewordsCount+High(ecData)+1;
      end; // all blocks
     end; // this EC level
  end;

  // copy to final codewords array
  // copy first data codewords
  setLength(finalCodewords,finalCodewordsCount);
  pos:=0;
  count:=0;
  moreData:=true;
  while (moreData) do begin
      moreData:=false;
      for i:=0 to blockData.size()-1 do begin
          varray:=blockData.elementAt(i);
          if (pos<High(varray)+1) then begin
            finalCodewords[count]:=varray[pos];
            count:=count+1;
            moreData:=true;
          end;
      end;
      pos:=pos+1;
  end;

  // copy ec codewords
  pos:=0;
  moreData:=true;
  while (moreData) do begin
      moreData:=false;
      for i:=0 to blockEC.size()-1 do begin
          varray:=blockEC.elementAt(i);
          if (pos<High(varray)+1)  then begin
            finalCodewords[count]:=varray[pos];
            count:=count+1;
            moreData:=true;
          end;
      end;
      pos:=pos+1;
  end;

  blockData.free;
  blockEC.free;

  result:=finalCodewords;
end;


{
  add eci header (not nested eci supported)
 }
procedure TQRCode.addEci( var bs:TBitString);
begin

    if (Feci>-1) then begin
    //The ECI header (if present) shall comprise:
    //- ECI Mode Indicator (4 bits)
    //- ECI Designator (8, 16 or 24 bits)
      bs.addBits(MODE_INDICATOR_ECI_BASIC,4);
      if (eci<=127) then begin
        bs.addBits(0,1);
        bs.addBits(eci,7);
      end
      else if (eci <= 16383) then begin
        bs.addBits(2,2); // add 10
        bs.addBits(eci,6+8);
      end
      else begin
        bs.addBits(6,3); // add 110
        bs.addBits(eci,5+8+8);
      end;

    end;
end;


{
  add structured append header
 }
procedure  TQRCode.addStructuredAppend(var bs:TBitString;var input:TQRVector);
var
i:integer;
parity:integer;
hByte:integer;
lByte:integer;
begin

    if (FstructuredAppend) then begin
        bs.addBits(3,4);
        bs.addBits(FstructuredAppendIndex-1,4);
        bs.addBits(FstructuredAppendCounter-1,4);

        {
        The Parity Data shall be an 8 bit byte following the Symbol Sequence Indicator.
        The parity data is a value obtained by XORing byte by byte the ASCII/JIS values
        of all the original input data before division into symbol blocks.
        Mode Indicators, Character Count Identifiers, padding bits, Terminator
        and Pad Characters shall be excluded from the calculation.  Input data
        is represented for this calculation by 2-byte Shift JIS values for Kanji
        (each byte being treated separately in the XOR calculation) and 8-bit JIS
        values as shown in Table 6 for other characters.  In ECI Mode the 8-bit byte
         values obtained after encryption or compression of the data shall be used
         for the calculation
        }

        parity:=0;

        for i:=0 to High(input) do begin
          if (isKanji(input[i])) then begin
              hByte:=input[i] shr 8;
              lByte:=input[i] and $FF;

              parity:=parity xor (hByte and $FF);
              parity:=parity xor (lByte and $FF);

          end
          else
              parity:=parity xor (input[i] and $FF);

        end;

        bs.addBits(parity,8);

    end;

 end;



{
 * mode is 1=numeric, 2=alpha, 3=byte, 4=kanji
 }
function TQRCode.getBitsCounterIndicator(version:integer;mode:integer):integer;

begin

        if (version<=9) then begin
           result:=countIndicator[0][mode];
           exit;
        end;

        if ((version>9) and (version<=26)) then begin
           result:=countIndicator[1][mode];
           exit;
        end;

        result:=countIndicator[2][mode];
end;

{
 * is this character a number?
 }
 function TQRCode.isNumeric(c:integer):boolean;
 begin
   result:=((c>=ord('0')) and (c<=ord('9')));
 end;

{
 * is this a kanji character?
 }
function TQRCode.isKanji(c:integer):boolean;
 begin
  result:= (((c>=$8140) and (c<=$9FFC)) or ((c>=$E040) and (c<=$EBBF)));
 end;

 {
 * is this a byte?
 }
function TQRCode.isByte(c:integer):boolean;
 begin
  result:= ((c>=0) and (c<=255));
 end;

{
 * is this a alphanumeric character?
 }
 function TQRCode.isAlpha(c:integer):boolean;
  begin
 result:=  (((c>=ord('A')) and (c<=ord('Z')))  or ((c>=ord('0')) and (c<=ord('9'))) or
        (c=ord(' ')) or  (c=ord('$')) or  (c=ord('%')) or   (c=ord('*')) or
        (c=ord('+')) or  (c=ord('-')) or  (c=ord('.')) or  (c=ord('/')) or   (c=ord(':')) );
 end;


procedure TQRCode.setCodeBinary(a:TQRIntegerArray);
begin
     FcodeBinary:=a;
     FuseBinary:=true;
end;


 {
  * check if the next characters shoiuld encoded using the given mode
  *
  * mode: B - Binary, A- Alpha, N-numeric, K-Kanji, EB- Exclusiv Binary, EA- Exclusive Alpha
  *
  * returns -1 if the test was successfull or the value of the character that made the test fail.
  * returns -2 if end of input data reached
  }
function TQRCode.lookaHeadTest(number:array of integer;mode:string;version:integer;codewords:TQRVector;offset:integer):integer;
var
i:integer;
count:integer;
c:integer;
begin

      count:=0;

      if (version<9) then count:=number[0]
      else if (version>26) then count:=number[2]
      else count:=number[1];

      for i:=offset to (offset+count)-1 do begin


        if (i>= (High(codewords)+1)) then
        begin
           // nextChar[0]=-1;
            result:=-2;
            exit;
        end;

        c:=codewords[i];

        if ((mode='B') and (not isByte(c))) then begin
           result:= c;
           exit
        end;

        if (mode='EB') then
          if (not ((isByte(c)) and (not isAlpha(c)))) then begin
           result:= c;
           exit
        end;

        if ((mode='K') and (not isKanji(c))) then begin
           result:= c;
           exit
        end;

        if ((mode='A') and (not isAlpha(c))) then begin
           result:= c;
           exit
        end;

        if (mode='EA') then
          if (not ((isAlpha(c)) and (not isNumeric(c)))) then begin
           result:= c;
           exit
        end;

        if ((mode='N') and (not isNumeric(c))) then begin
           result:= c;
           exit
        end;

      end;

      //nextChar[0]=codewords[offset+count];
      result:=-1;
 end;




procedure  TQRCode.encodeAuto(var b:TQRVector;version:integer;var  bs:TBitString);
var

encoding:TQRCodeEncoding;
offset:integer;
encodingArray:TQRVector;
iresult:integer;
begin

    encoding:=ENC_AUTO;
    offset:=0;
    setLength(encodingArray,High(b)+1);


     while (offset<(High(b)+1)) do begin

        if (encoding=ENC_AUTO) then begin

        // select initial encoding
        // a)  If initial input data is in Kanji character set but in no other , select Kanji mode;
        if (isKanji(b[offset])) then encoding:=ENC_KANJI;
        // b)  If initial input data is in the exclusive subset of the 8-bit byte character, select 8-bit byte mode;
        if ((isByte(b[offset])) and (not isAlpha(b[offset]))) then encoding:=ENC_BYTE;
        // c)  If initial input data is in the exclusive subset of the Alphanumeric character set
        // AND if there are less than [6,7,8] characters followed by data from the remainder of the
        // 8-bit byte character set, THEN select the 8-bit byte mode ELSE select Alphanumeric mode;
        if ((isAlpha(b[offset])) and (not isNumeric(b[offset]))) then begin
            iresult:=lookaHeadTest(C6,'EA',version,b,offset);
            if ((iresult<>-1) and (iresult<>-2) and (isByte(iresult))) then encoding:=ENC_BYTE
            else encoding:=ENC_ALPHA;
        end;

          //d)  If initial data is numeric, AND if there are less than [4,4,5] characters followed by data
          // from the exclusive subset of the 8-bit byte character set, THEN select 8-bit byte mode ELSE IF
          // there are less than [6,7,8] characters followed by data from the exclusive subset of the Alphanumeric
          // character set THEN select Alphanumeric mode ELSE select Numeric mode;
          if (isNumeric(b[offset])) then begin
              iresult:=lookaHeadTest(C1,'N',version,b,offset);
              if ((iresult<>-1) and (iresult<>-2) and (isByte(iresult)) and (not isAlpha(iresult))) then encoding:=ENC_BYTE
              else begin
                iresult:=lookaHeadTest(C2,'N',version,b,offset);
                if ((iresult<>-1) and (iresult<>-2) and (isAlpha(iresult))) then encoding:=ENC_ALPHA
                else encoding:=ENC_NUMERIC;
              end;
             end;

           end; // select initial set


            case encoding of
            ENC_KANJI:
               begin
               //offset=encodeKanji(b,offset,b.length-offset,version,bs) ;
               encodingArray[offset]:=ord(ENC_KANJI);
               offset:=offset+1;
               encoding:=ENC_AUTO;
              end;

            ENC_BYTE:
               //offset=encodeBytes(b,offset,b.length-offset,version,bs) ;
               begin
               encodingArray[offset]:=ord(ENC_BYTE);
               offset:=offset+1;

               if (offset< (High(b)+1)) then begin
                 {
                2. While in 8-bit byte mode:
                a)  If one or more Kanji character occurs, switch to Kanji mode;
                b)  If a sequence of at least [6,8,9] Numeric characters occurs
                before more data from the exclusive subset of the 8-bit byte character set, switch to Numeric mode;
                c)  If a sequence of at least [11,15,16] character from the exclusive subset of the Alphanumeric
                character set occurs before more data from the exclusive subset of the 8-bit byte character set,
                switch to Alphanumeric mode;
                }
                if (isKanji(b[offset])) then encoding:=ENC_KANJI;

                iresult:=lookaHeadTest(C3,'N',version,b,offset);
                if (iresult=-1) then begin
                    encoding:=ENC_NUMERIC;
                end;

                iresult:=lookaHeadTest(C5,'EA',version,b,offset);
                if (iresult=-1) then begin
                    encoding:=ENC_ALPHA;
                end;

               end;

             end;

            ENC_ALPHA:
            begin
            {
            3. While in Alphanumeric mode:
            a)  If one or more Kanji character occurs, switch to Kanji mode;
            b)  If one or more characters from the exclusive subset of the 8-bit byte character set occurs,
            switch to 8-bit byte mode;
            c)  If a sequence of at least [13,15,17] Numeric characters occurs before more data from the exclusive
            subset of the Alphanumeric character set, switch to Numeric mode
            }
              //offset=encodeAlpha(b,offset,b.length-offset,version,bs) ;
              encodingArray[offset]:=ord(ENC_ALPHA);
              offset:=offset+1;

              if (offset< (High(b)+1) ) then begin

                if (isKanji(b[offset])) then encoding:=ENC_KANJI;
                if ((isByte(b[offset])) and (not isAlpha(b[offset]))) then encoding:=ENC_BYTE;
                iresult:=lookaHeadTest(C4,'N',version,b,offset);
                if (iresult=-1) then begin
                   encoding:=ENC_NUMERIC;
                end;

              end;


             end;

            ENC_NUMERIC:
            {
            4. While in Numeric mode:
            a)  If one or more Kanji character occurs, switch to Kanji mode;
            b)  If one or more characters from the exclusive subset of the 8-bit byte character set occurs,
            switch to 8-bit byte mode;
            c)  If one or more characters from the exclusive subset of the Alphanumeric character set occurs,
             switch to Alphanumeric mode;
          }
           begin
               //offset=encodeNumeric(b,offset,b.length-offset,version,bs) ;
               encodingArray[offset]:=ord(ENC_NUMERIC);
               offset:=offset+1;

               if (offset<  (High(b ) +1) ) then begin
                  if (isKanji(b[offset])) then encoding:=ENC_KANJI;
                  if ((isByte(b[offset])) and (not isAlpha(b[offset]))) then encoding:=ENC_BYTE;
                  if ((isAlpha(b[offset])) and (not isNumeric(b[offset]))) then encoding:=ENC_ALPHA;
               end;

              end;

            end;

     end; // while



  offset:=0;
  while (offset< (High(b)+1) ) do  begin

            case encodingArray[offset] of
            ord(ENC_KANJI):
               offset:=encodeKanji(b,offset,getEncodingLength(offset,encodingArray,ENC_KANJI),version,bs) ;

            ord(ENC_BYTE):
               offset:=encodeBytes(b,offset,getEncodingLength(offset,encodingArray,ENC_BYTE),version,bs) ;

            ord(ENC_ALPHA):
              offset:=encodeAlpha(b,offset,getEncodingLength(offset,encodingArray,ENC_ALPHA),version,bs) ;

            ord(ENC_NUMERIC):
                offset:=encodeNumeric(b,offset,getEncodingLength(offset,encodingArray,ENC_NUMERIC),version,bs) ;

            end;

     end; // while

 end;

 {
  * get the number of entry with same encoding
  }
function  TQRCode.getEncodingLength(offset:integer;var encodingArray:TQRVector;encoding:TQRCodeEncoding):integer;
var
i:integer;
begin

    i:=offset;
    while (i< (length(encodingArray)) ) do begin
          if (encodingArray[i]<>ord(encoding)) then begin
              result:=(i-offset);
              exit;
          end;
          i:=i+1;
    end;

    result:=(i-offset);

end;


 {
  * encodes a string of numbers into the BitString object and return the new offset within b
  }
 function TQRCode.encodeNumeric(var b:TQRVector;offset:integer;alength:integer;version:integer;var bs:TBitString):integer;
var
i:integer;
j:integer;
toEncode:string;
group:string;
groupInt:integer;
dummy:integer;
begin


   toEncode:='';
   for i:=offset to (alength+offset)-1 do begin
      if (isNumeric(b[i])) then
        toEncode:=toEncode+  chr(b[i])
      else break;
   end;


   // mode indicator
   bs.addBits(MODE_INDICATOR_NUMERIC,4);
   // number of input data characters
   {
    The Character Count Indicator in the Numeric Mode has 10, 12 or 14 bits as defined in Table 3.
    The number of input data characters is converted to its 10, 12 or 14 bit binary equivalent and
    added after the Mode Indicator and before the binary data sequence.
   }

   j:=Length(toEncode);
   bs.addBits(j,getBitsCounterIndicator(version,1));


   // make groups of 3 digits

   {
    The input data string is divided into groups of three digits,
    and each group is converted to its 10 bit binary equivalent.
    If the number of input digits is not an exact multiple of three,
    the final one or two digits are converted to 4 or 7 bits respectively
    }
   j:=0;
   while (j< Length(toEncode) ) do begin
     group:=''+ toEncode[j+1];
     if ((j+1)< length(toEncode) ) then group:=group+ toEncode[j+1+1];
     if ((j+2)< length(toEncode) ) then group:=group+ toEncode[j+1+2];

     val(group,groupInt,dummy);
     if ( length(group)=3) then bs.addBits(groupInt,10);
     if ( length(group)=2) then bs.addBits(groupInt,7);
     if ( length(group)=1) then bs.addBits(groupInt,4);

     j:=j+3;
   end;

   result:=i;
end;

 {
  * get code for a given charcater
  }
function TQRCode.getAlphaCode(character:string):integer;
var
i:integer;
c:string;
dummy:integer;
begin

  c:='' + character;

  for i:=0 to length(charSet)-1 do
      if (charSet[i,0]=c) then begin
        val(charSet[i,1],result,dummy);
        exit;
     end;

  result:=-1;

 end;

 {
   encodes a string of numbers into the BitString object and return the new offset within b
  }
function TQRCode.encodeAlpha(var b:TQRVector;offset:integer;alength:integer;version:integer;var bs:TBitString):integer;
var
i:integer;
j:integer;
toEncode:string;
begin


   toEncode:='';
   for i:=offset to (alength+offset)-1 do begin
      if (isAlpha(b[i])) then  toEncode:=toEncode+chr(b[i])
      else break;
   end;


   // mode indicator
   bs.addBits(MODE_INDICATOR_ALPHA,4);
   // number of input data characters
   {
  The Character Count Indicator in the Alphanumeric Mode has 9, 11 or 13 bits as
  defined in Table 3.  The number of input data characters is converted to its 9,
   11 or 13 bit binary equivalent and added after the Mode Indicator and before the binary data sequence.
   }
   bs.addBits(length(toEncode),getBitsCounterIndicator(version,2));


   // make groups of 2chars
   {
   Input data characters are divided into groups of two characters which are
   encoded to 11-bit binary codes.  The character value of the first character
   is multiplied by 45 and the character value of the second digit is added to
   the product.  The sum is then converted to an 11 bit binary number.
   If the number of input data characters is not a multiple of two, the character
   value of the final character is encoded to a 6-bit binary number
    }
   j:=0;
   while (j< length(toEncode)) do begin

     if ((j+1)<length(toEncode)) then
        bs.addBits((getAlphaCode(toEncode[j+1])*45)+getAlphaCode(toEncode[j+2]),11)
    else
        bs.addBits((getAlphaCode(toEncode[j+1])),6);

     j:=j+2;
   end;

   result:=i;
end;


{
 encodes bytes into the BitString object and return the new offset within b
}
function TQRCode.encodeBytes(var toEncode:TQRVector;offset:integer;alength:integer;version:integer;var bs:TBitString):integer;
var
i:integer;
begin


   // mode indicator
   bs.addBits(MODE_INDICATOR_BYTE,4);
   // number of input data characters
   {
  Character Count Indicator.  The Character Count Indicator in the 8-bit Byte Mode has 8 or 16 bits as defined in Table
   }
   bs.addBits(alength,getBitsCounterIndicator(version,3));

   for i:=offset to (offset+alength)-1 do   bs.addBits(toEncode[i],8);

   result:=offset+alength;
end;

{
encodes Kanji values into the BitString object and return the new offset within b
}
function TQRCode.encodeKanji(var b:TQRVector;offset:integer;alength:integer;version:integer;var bs:TBitString):integer;
var
i:integer;
j:integer;
tmp:integer;
tmpH:integer;
tmpL:integer;
toEncodeLength:integer;
toEncode:TQRVector;
begin
   setlength(toEncode,alength);
   toEncodeLength:=0;

   for i:=offset to (alength+offset)-1 do  begin
      if (isKanji(b[i])) then begin
         toEncode[toEncodeLength]:=b[i];
         toEncodeLength:=toEncodeLength+1;
      end
      else break;
   end;


   // mode indicator
   bs.addBits(MODE_INDICATOR_KANJI,4);
   // number of input data characters
   {
  The Character Count Indicator in the Kanji Mode has 8, 10 or 12 bits as defined in Table
   }
   bs.addBits(toEncodeLength,getBitsCounterIndicator(version,4));

 {
 Input data characters in Kanji Mode are compacted to 13 bit binary codewords
  1. For characters with Shift JIS values from 8140HEX to 9FFCHEX:
  a) Subtract 8140HEX from Shift JIS value;
  b) Multiply most significant byte of result by C0HEX;
  c) Add least significant byte to product from b);
  d) Convert result to a 13 bit binary string.
  2. For characters with Shift JIS values from E040HEX to EBBFHEX:
  a) Subtract C140HEX from Shift JIS value;
  b) Multiply most significant byte of result by C0HEX;
  c) Add least significant byte to product from b);
  d) Convert result to a 13 bit binary string;
 }

   for j:=0 to   High(toEncode) do begin
     if ((toEncode[j]>=$8140) and (toEncode[j]<=$9FFC)) then begin
      tmp:=toEncode[j]-$8140;
      tmpH:=trunc(tmp / 256);
      tmpL:=tmp mod 256;
      bs.addBits( (tmpH* $C0)+ tmpL,13);
     end;
     if ((toEncode[j]>=$E040) and (toEncode[j]<=$EBBF)) then begin
      tmp:=toEncode[j]-$C140;
      tmpH:=trunc(tmp / 256);
      tmpL:=tmp mod 256;
      bs.addBits( (tmpH* $C0)+ tmpL,13);
     end;
  end;

   result:=i;
end;









{
 * encode and  create bitmap
 }
procedure TQRCode.encodeBitmap();
var
i:integer;
codeTMP:string;

bs:TBitString;
codeBinaryTmp:TQRVector;
codeWords:TQRVector;
haveVersion:boolean;
ecvalue:integer;
tmp:integer;
begin
     // encode bytes
     bs:=nil;

     try
     codeTMP:=code;
     if (FprocessTilde) then codeTMP:=applyTilde(codeTMP);

     if (fuseBinary) then begin
            setlength(codeBinaryTmp,length(FcodeBinary));
            for i:=0 to high(FcodeBInary) do codeBInarytmp[i]:=FcodeBInary[i];
     end
     else
     begin
            setlength(codeBinaryTmp,length(codeTMP));
            for i:=0 to high(codeBinaryTmp) do codeBinaryTmp[i]:=ord(codeTMP[i+1]);
     end;

    // select now configuration
     FselectedVersion:=preferredVersion;
     if (FselectedVersion<0) then FselectedVersion:=0;

     haveVersion:=false;
     while (not haveVersion) do begin

     // release previous object
     if (bs<>nil) then bs.free;
     bs:=TBitString.create();

     addStructuredAppend(bs,codeBinaryTmp);

     addEci(bs);

     {
     the first Mode Indicator used for efficient data encoding
     (Numeric, Alphanumeric, 8-bit byte or Kanji), and after any ECI or Structured Append header
     }
     if (fnc1Mode=FIRST) then begin
        bs.addBits(MODE_INDICATOR_FNC1_1,4); //' MODE_INDICATOR_FNC1_1 = 0101 fnc1 in
     end;


     if (fnc1Mode=SECOND) then begin
        bs.addBits(MODE_INDICATOR_FNC1_2,4); //' MODE_INDICATOR_FNC1_2 = 1001 fnc1 in
        bs.addBits(applicationIndicator,8);
     end;

     if (encoding=ENC_AUTO) then encodeAuto(codeBinaryTmp,selectedVersion,bs);
     if (encoding=ENC_NUMERIC) then  encodeNumeric(codeBinaryTmp ,0,Length(codeBinaryTmp),selectedVersion,bs);
     if (encoding=ENC_ALPHA) then  encodeAlpha(codeBinaryTmp ,0,Length(codeBinaryTmp),selectedVersion,bs);
     if (encoding=ENC_BYTE) then  encodeBytes(codeBinaryTmp ,0,Length(codeBinaryTmp),selectedVersion,bs);
     if (encoding=ENC_KANJI) then  encodeKanji(codeBinaryTmp ,0,Length(codeBinaryTmp),selectedVersion,bs);



     if (FautoConfigurate) then begin
         for i:=selectedVersion to 39 do begin

             tmp:=trunc(bs.getLength()/8.0);
             if (tmp< bs.getLength()/8.0) then tmp:=tmp+1;

             if ((configuration2[i-1][ord(correctionLevel)][CONF2_DATA_CODEWORDS] )>=tmp) then begin
                selectedVersion:=configuration2[i-1][ord(correctionLevel)][CONF2_VERSION];
                haveVersion:=true;
                break;
             end;

            // limits of versions groups
            if (i=9) then break;
            if (i=26) then break;

         end;
     end
     // no autoconfigurate
     else haveVersion:=true;

     if (not haveVersion) then begin
        if (selectedVersion<=9) then selectedVersion:=10
        else if (selectedVersion<=26) then selectedVersion:=27
        else exit; //throw new Exception("Could not find any version to encode "+Math.ceil(bs.getLength()/8) + " codewords");
     end;

     end; // while not have version

     codeWords:=createCodewords(bs,selectedVersion,ord(correctionLevel));

     bs.free ;
     bs:=nil;

     if (FBitmap<>nil) then FBitmap.free;
     Fbitmap:=TQRBitMap.create(configuration[selectedVersion-1][CONF_MODULES],configuration[selectedVersion-1][CONF_MODULES],FselectedVersion);
     Fbitmap.placeCodewords(codeWords);

     ecvalue:=0;
     if (FcorrectionLevel=LEVEL_L) then ecvalue:=1;
     if (FcorrectionLevel=LEVEL_M) then ecvalue:=0;
     if (FcorrectionLevel=LEVEL_Q) then ecvalue:=3;
     if (FcorrectionLevel=LEVEL_H) then ecvalue:=2;

     Fbitmap.placeMask(ecvalue,ord(FcorrectionLevel));

     finally
      if (bs<>nil) then bs.free;    // fix 23.4.13
     end;

end;

{procedure TQRCode.Print(OfsX,OfsY:Integer);
begin

     offsetX:=ParentReport.QRPrinter.XPos(OfsX+Size.Left);
     offsety:=ParentReport.QRPrinter.Ypos(OfsY+Size.Top);

     rebuild:=true;
     paintBarcode(ParentReport.QRPrinter.Canvas);

     FOffsetX:= 0;
     FOffsetY:=0;

end;     }

procedure TQRCode.Paint;
var
  Bitmap: TBitmap;
  src, dest: TRect;
begin

  if (FAutoFit) then
      paintBarcodeAutosize(Canvas)
  else begin


  Bitmap := TBitmap.Create;                                { construct the bitmap object }
  Bitmap.width:=Width;
  Bitmap.height:=height;
  src := Rect(0,0,width,height);
  dest:=Rect(0,0,width,height);

  try
    { draw on the bitmap }
    paintBarcode(Bitmap.Canvas);
    { copy the result into the control's canvas }
    Canvas.copyRect(src,Bitmap.Canvas,dest)
  finally
    Bitmap.Free;                                             { destroy the bitmap object }
  end;
 end;

end;

procedure TQRCode.paintBarcodeAutosize(c:TCanvas);
var
bmp:TBitmap;
requiredWith:integer;
requiredHeight:integer;
rect:TRect;
rect2:TRect;
begin

     // test paint to find out required size
     bmp:=TBitmap.create();
     bmp.width:=100;
     bmp.height:=100;

     paintBarcode(bmp.canvas);

     requiredWith:=FcurrentX;
     requiredHeight:=FcurrentY;

     bmp.free;
     bmp:=nil;


     // paint now on bmp of exact size
     bmp:=TBitmap.create();
     bmp.width:=requiredWith+FMarginPixels;
     bmp.height:=requiredHeight+FMarginPixels;

     paintBarcode(bmp.canvas);
     rect.top:=0;
     rect.left:=0;
     rect.bottom:=height;
     rect.right:=width;

     rect2.top:=0;
     rect2.left:=0;
     rect2.bottom:=bmp.height;
     rect2.right:=bmp.width;

     c.Brush.Color:=backColor;
     c.fillRect(rect);

     c.copyMode:=cmSrcCopy;
     c.copyRect(rect,bmp.canvas,rect2);

     bmp.free;
     bmp:=nil;

end;



{ paints the barcode in the specified graphic context }
procedure TQRCode.paintBarcode(canvas:TCanvas);
var
x:Integer;
y:Integer;
i:Integer;
j:Integer;
offsetI:integer;
offsetJ:integer;
rect:TRect;
begin


   encodeBitmap();

      {no canvas, exit}
   if (canvas=nil) then exit;


   { paint in the graphics context}
   x:=marginPixels+FOffsetX;
   y:=marginPixels+FOffsetY;




   { background color}
   canvas.pen.Color:=backColor;
   canvas.Brush.Color:=backColor;
   rect.left:=FOffsetX;
   rect.top:=FOffsetY;
   rect.right:=FOffsetX+width;
   rect.bottom:=FOffsetY+height;
   canvas.fillRect(rect);


   for i:=0 to Fbitmap.getMaxX()-1 do
       for j:=0 to Fbitmap.getMaxY()-1 do begin
          offsetI:=x+(i)*moduleWidth;
          offsetJ:=y+(j)*moduleWidth;
          // paintw module
          if (fbitmap.isBlackValue(fbitmap.getBit(i,j))) then begin
                    paintDot(canvas,offsetI,offsetJ,moduleWidth,barColor);
          end;
       end;

  FcurrentX:=   x+marginPixels+ (Fbitmap.getMaxX()*moduleWidth);
  FcurrentY:=   y+marginPixels+ (Fbitmap.getMaxY()*moduleWidth);

  {DEMO}
  canvas.Brush.Color:=backColor;
  canvas.Pen.Color:=clRed;
//   if (random(256)<50) then         canvas.TextOut(FmarginPixels,FCurrentY div 2,'TRIAL VERSION');



end;



{paint a dot}
procedure TQRCode.paintDot(canvas:TCanvas;x:Integer;y:Integer;w:Integer;col:TColor);
var
a,b,c,d:TPoint;
//brush:TBrush;
begin

     canvas.pen.width:=1;
     canvas.pen.Color:=col;
     canvas.brush.color:=col;
     canvas.brush.style:=bsSolid;
     //canvas.Brush:=brush;
     a.x:=x;
     a.y:=y;
     b.x:=x+w-1;
     b.y:=y;
     c.x:=x+w-1;
     c.y:=y+w-1;
     d.x:=x;
     d.y:=y+w-1;
     canvas.polygon([a,b,c,d]);

end;

{
 apply tilde
 }
function TQRCode.applyTilde(code:string ):string;
var
i:integer;
c:string;
nextc:string;
longi:integer;

ascString:string;
asc:integer;
valCode:integer;
begin


           // initialize control chars array
           setLength(FcontrolChars, length(Fcode));
           for i:=0 to High(FcontrolChars) do FcontrolChars[i]:=-1;

	   c:=' ';
	   longi:=length(code);
	   result:='';


           i:=0;
           while (i<longi) do begin

		   c:=code[i+1];

		   if (c='~') then begin
			   // process special cases

			   if (i<(longi-1)) then begin

			   nextc:=code[i+1+1];


			   // quoting character
			   if (nextc='~') then begin
				  result:=result+'~';
				  i:=i+1;
			   end else begin

                           // eci, ~eNNNNNN
                            if ((nextc='e') or  (nextc='E')) then
          		     if (i<(longi-8)) then begin
				   ascString:=copy(code,i+3,6);

                                   val(ascString,asc,valCode);

				   i:=i+8;

                                   result:=result+'0';
                                   FcontrolChars[length(result)-1]:= asc;

                                   continue;
			   end;


			   // ~dNNN
                            if ((nextc='d') or   (nextc='D')) then
      			      if (i<(longi-4)) then begin
				   ascString:=copy(code,i+3,3);

                                   val(ascString,asc,valCode);

				   if (asc>255) then asc:=255;

				   // the ascii value
				   result:=result+chr(asc);

				   i:=i+5;
                                   continue;
			   end;
                           end;  // not escape

			  end; // we have two chars at least

		   end else begin
			   // no tilde
			   result:=result+  c;
		   end;


              i:=i+1;
	   end;


end;

procedure Register;
begin
     RegisterComponents('Barcodes', [TQRCode]);
end;


destructor   TQRCode.destroy();
begin

                 if (FBitmap<>nil) then FBitmap.free;
                 inherited destroy();
end;


constructor TQRCode.create(Owner:TComponent);
begin
inherited Create(Owner);  { always call the inherited constructor }

// demo
//MessageDlg('QRCode for Delphi. Trial Version.', mtInformation, [mbOk], 0);

height:=200;
width:=200;
FuseBinary:=false;
FmarginPixels:=30;
FstructuredAppend:=false;
FstructuredAppendCounter:=1;
FstructuredAppendIndex:=1;
FprocessTilde:=false;
FcurrentX:=0;
FcurrentY:=0;
FmoduleWidth:=4;
FbarColor:=clBlack;
FbackColor:=clWhite;
FselectedVersion:=-1;
FpreferredVersion:=1;
Feci:=-1;
FautoConfigurate:=true;
Fcode:='';
Fencoding:=ENC_AUTO;
Ffnc1Mode:=NO;
FapplicationIndicator:=0;
FcorrectionLevel:=LEVEL_L;
FBitmap:=nil;


end;


end.
