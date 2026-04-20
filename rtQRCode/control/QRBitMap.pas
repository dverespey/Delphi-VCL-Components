unit QRBitMap;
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
  BitString,Math;


       type  TQRVector = array of integer;
       type  TQRMatrix = array of TQRVector;



	type TQRBitMap = class(TObject)
	private
          Fbitmap:TQRMatrix;
          FcodeVersion:integer;
          Fwidth:integer;
          Fheight:integer;
          FminX:integer;
          FmaxX:integer;
          FminY:integer;
          FmaxY:integer;
          procedure addAlignmentPattern(x:integer;y:integer);
          procedure addFinder(x:integer;y:integer);
          procedure addAlignmentPatterns(version:integer);
          function findBlock(x:integer;y:integer;map:TQRMatrix):integer;
          function findPosPatternH(x:integer;y:integer;map:TQRMatrix):boolean;
          function findPosPatternV(x:integer;y:integer;map:TQRMatrix):boolean;
          function findAdjacentH(x:integer;y:integer;map:TQRMatrix):integer;
          function findAdjacentV(x:integer;y:integer;map:TQRMatrix):integer;
          function selectMask():integer;
          function applyMask(mask:integer):TQRMatrix;
          procedure fillRect(x1:integer;y1:integer;x2:integer;y2:integer;color:integer);
          procedure line(x1:integer;y1:integer;x2:integer;y2:integer;color:integer);
          function getAlignmentPattern(version:integer;i:integer):integer;
          function getAlignmentPatternLength(version:integer):integer;
         function BinToDec(Str: string): Integer;

         function selectMask2(ecvalue:integer;codeVersion:integer):integer;
         function  findAdjacentV2(x:integer;y:integer;map:TQRMatrix):integer;
         function findAdjacentH2(x:integer;y:integer;map:TQRMatrix):integer;
         function findPosPatternV2(x:integer;y:integer;map:TQRMatrix):boolean;
         function findPosPatternH2(x:integer;y:integer;map:TQRMatrix):boolean;
         function isBlackValue2(map:TQRMatrix;x:integer;y:integer):boolean;
         function findBlock2(x:integer;y:integer;map:TQRMatrix;visited:TQRMatrix):TQRVector ;


	protected
        {
            this string contains the value as a serie of 1 and 0
         }
          procedure placeFormatInformation(map:TQRMatrix;value:integer);
          procedure placeVersionInformation(map:TQRMatrix;version:integer;reset:boolean );
          procedure getPosNextPixel(var point:array of integer);
          procedure setBit(x:integer; y:integer;value:integer);
          procedure setBit2(map:TQRMatrix;x:integer;y:integer;value:integer);


	published
	  { Published  Declarations }
          function isDataBlack(v:integer):boolean;
          function  isBlack(x:integer;y:integer):boolean;
          function  isBlackValue(v:integer):boolean;
          function getBit(x:integer; y:integer):integer;
          function  getMaxX():integer;
          function getMaxY():integer;
          procedure placeMask(value:integer;ecLevel:integer);
          procedure placeCodewords(var cws:TQRVector);
          constructor create(w:integer;h:integer;version:integer);
	end    ;



implementation

const deviations: array[0..20] of Integer = (9,8,7,6,5,4,3,2,1,0,0,1,2,3,4,5,6,7,8,9,9);

const formatPatterns: array[0..31] of String = ('101010000010010','101000100100101','101111001111100','101101101001011','100010111111001','100000011001110',
'100111110010111','100101010100000','111011111000100','111001011110011','111110110101010', '111100010011101','110011000101111','110001100011000',
'110110001000001','110100101110110','001011010001001','001001110111110','001110011100111','001100111010000','000011101100010','000001001010101',
'000110100001100','000100000111011','011010101011111','011000001101000','011111100110001','011101000000110','010010010110100','010000110000011',
'010111011011010','010101111101101');


const versionPatterns: array[0..33] of Integer = ($07C94,$085BC,$09A99,$0A4D3,$0BBF6,$0C762,$0D847,$0E60D,$0F928,$10B78,$1145D
,$12A17,$13532,$149A6,$15683,$168C9,$177EC,$18EC4,$191E1,$1AFAB,$1B08E,$1CC1A,$1D33F,$1ED75,$1F250,$209D5,$216F0
,$228BA,$2379F,$24B0B,$2542E,$26A64,$27541,$28C69);

const EMPTY=-1;
const WHITE=$00;
const BLACK=$10;
const WHITE_TIMING=$01;
const BLACK_TIMING=$20;
const WHITE_ALIGMENT_PATTERN=$03;
const BLACK_ALIGMENT_PATTERN=$30;
const WHITE_FINDER_PATTERN=$04;
const BLACK_FINDER_PATTERN=$40;
const WHITE_FORMAT_PATTERN=$05;
const BLACK_FORMAT_PATTERN=$50;
const WHITE_VERSION_PATTERN=$06;
const BLACK_VERSION_PATTERN=$60;


{
  alignment pattern positions
 }
const alignmentPatterns0:Array[0..0] of Integer=(0);
const alignmentPatterns1:Array[0..1] of Integer=(1,0);
const alignmentPatterns2:Array[0..3] of Integer=(2,1,6,18);
const alignmentPatterns3:Array[0..3] of Integer=(3,1,6,22);
const alignmentPatterns4:Array[0..3] of Integer=(4,1,6,26);
const alignmentPatterns5:Array[0..3] of Integer=(5,1,6,30);
const alignmentPatterns6:Array[0..3] of Integer=(6,1,6,34);
const alignmentPatterns7:Array[0..4] of Integer=(7,6,6,22,38);
const alignmentPatterns8:Array[0..4] of Integer=(8,6,6,24,42);
const alignmentPatterns9:Array[0..4] of Integer=(9,6,6,26,46);
const alignmentPatterns10:Array[0..4] of Integer=(10,6,6,28,50);
const alignmentPatterns11:Array[0..4] of Integer=(11,6,6,30,54);
const alignmentPatterns12:Array[0..4] of Integer=(12,6,6,32,58);
const alignmentPatterns13:Array[0..4] of Integer=(13,6,6,34,62);
const alignmentPatterns14:Array[0..5] of Integer=(14,13,6,26,46,66);
const alignmentPatterns15:Array[0..5] of Integer=(15,13,6,26,48,70);
const alignmentPatterns16:Array[0..5] of Integer=(16,13,6,26,50,74);
const alignmentPatterns17:Array[0..5] of Integer=(17,13,6,30,54,78);
const alignmentPatterns18:Array[0..5] of Integer=(18,13,6,30,56,82);
const alignmentPatterns19:Array[0..5] of Integer=(19,13,6,30,58,86);
const alignmentPatterns20:Array[0..5] of Integer=(20,13,6,34,62,90);
const alignmentPatterns21:Array[0..6] of Integer=(21,22,6,28,50,72,94);
const alignmentPatterns22:Array[0..6] of Integer=(22,22,6,26,50,74,98);
const alignmentPatterns23:Array[0..6] of Integer=(23,22,6,30,54,78,102);
const alignmentPatterns24:Array[0..6] of Integer=(24,22,6,28,54,80,106);
const alignmentPatterns25:Array[0..6] of Integer=(25,22,6,32,58,84,110);
const alignmentPatterns26:Array[0..6] of Integer=(26,22,6,30,58,86,114);
const alignmentPatterns27:Array[0..6] of Integer=(27,22,6,34,62,90,118);
const alignmentPatterns28:Array[0..7] of Integer=(28,33,6,26,50,74,98,122);
const alignmentPatterns29:Array[0..7] of Integer=(29,33,6,30,54,78,102,126);
const alignmentPatterns30:Array[0..7] of Integer=(30,33,6,26,52,78,104,130);
const alignmentPatterns31:Array[0..7] of Integer=(31,33,6,30,56,82,108,134);
const alignmentPatterns32:Array[0..7] of Integer=(32,33,6,34,60,86,112,138);
const alignmentPatterns33:Array[0..7] of Integer=(33,33,6,30,58,86,114,142);
const alignmentPatterns34:Array[0..7] of Integer=(34,33,6,34,62,90,118,146);
const alignmentPatterns35:Array[0..8] of Integer=(35,46,6,30,54,78,102,126,150);
const alignmentPatterns36:Array[0..8] of Integer=(36,46,6,24,50,76,102,128,154);
const alignmentPatterns37:Array[0..8] of Integer=(37,46,6,28,54,80,106,132,158);
const alignmentPatterns38:Array[0..8] of Integer=(38,46,6,32,58,84,110,136,162);
const alignmentPatterns39:Array[0..8] of Integer=(39,46,6,26,54,82,110,138,166);
const alignmentPatterns40:Array[0..8] of Integer=(40,46,6,30,58,86,114,142,170);

{
add aligment pattern, we pass the upper left corner as parameter
}
procedure TQRBitMap.addAlignmentPattern(x:integer;y:integer);
begin

       fillRect(x,y,x+4,y+4,BLACK_ALIGMENT_PATTERN);
       fillRect(x+1,y+1,x+3,y+3,WHITE_ALIGMENT_PATTERN);
       fillRect(x+2,y+2,x+2,y+2,BLACK_ALIGMENT_PATTERN);

end;

constructor TQRBitMap.create(w:integer;h:integer;version:integer);
var
i:integer;
j:integer;
begin

    FcodeVersion:=0;
    Fwidth:=0;
    Fheight:=0;
    FminX:=0;
    FmaxX:=0;
    FminY:=0;
    FmaxY:=0;

    FcodeVersion:=version;

    SetLength(Fbitmap,w);



    FminY:=0;
    FminX:=0;
    FmaxY:=h;
    FmaxX:=w;

    for i:=0 to w-1 do
     begin
         SetLength(Fbitmap[i],h);
         for j:=0 to h-1 do Fbitmap[i][j]:=EMPTY;
    end;

    addFinder(0,0);
    line(7,0,7,7,WHITE_ALIGMENT_PATTERN);
    line(0,7,7,7,WHITE_ALIGMENT_PATTERN);

    addFinder(w-7,0);
    line(w-8,0,w-8,7,WHITE_ALIGMENT_PATTERN);
    line(w-8,7,w-1,7,WHITE_ALIGMENT_PATTERN);

    addFinder(0,h-7);
    line(7,h-8,7,h-1,WHITE_ALIGMENT_PATTERN);
    line(0,h-8,7,h-8,WHITE_ALIGMENT_PATTERN);

    addAlignmentPatterns(version);

    placeFormatInformation(Fbitmap,-1);
    placeVersionInformation(Fbitmap,version,true);

    {
     The horizontal and vertical timing patterns respectively consist of a one module wide row or
     column of alternating dark and light modules, commencing and ending with a dark module.
     The horizontal timing pattern runs across row 6 of the symbol between the separators for
     the upper Position Detection Patterns; the vertical pattern similarly runs down column
     6 of the symbol between the separators for the left-hand Position Detection Patterns.
      They enable the symbol density and version to be determined and provide datum positions
      for determining module coordinates.
     }
     for i:=8 to w-8-1 do
     begin
      if ((i mod 2 ) =0) then setBit(i,6,BLACK_TIMING)
      else setBit(i,6,WHITE_TIMING);
     end;

     for j:=8 to h-8-1 do
     begin
      if ((j mod 2 ) =0) then setBit(6,j,BLACK_TIMING)
      else setBit(6,j,WHITE_TIMING);
     end;

end;



    {
    set value in bitmap
   }
  procedure TQRBitMap.setBit(x:integer; y:integer;value:integer);
   begin
    setBit2(Fbitmap,x,y,value);
  end;

    {
    set value in bitmap
   }
   procedure TQRBitMap.setBit2(map:TQRMatrix;x:integer;y:integer;value:integer);
   begin
    map[x][y]:=value;

   end;

  function TQRBitMap.getBit(x:integer; y:integer):integer;
   begin
    result:=Fbitmap[x][y];
  end;


  function  TQRBitMap.isBlack(x:integer;y:integer):boolean;
   begin
      if (Fbitmap[x][y]=EMPTY) then
          result:=false
      else
          result:=((Fbitmap[x][y] and $F0)>0);
  end;


 function TQRBitMap.isDataBlack(v:integer):boolean;
   begin
      if (v=EMPTY) then result:=false
      else result:=(v=BLACK);
  end;

  function  TQRBitMap.isBlackValue(v:integer):boolean;
   begin
      if (v=EMPTY) then result:=false
      else result:=((v and $F0)>0);

  end;


   function  TQRBitMap.getMaxX():integer;
   begin
    result:=FmaxX;
  end;

   function TQRBitMap.getMaxY():integer;
  begin
    result:=FmaxY;
  end;

  {
    add finder pattern, we pass the upper left corner as parameter
   }
   procedure TQRBitMap.addFinder(x:integer;y:integer);
   begin
       fillRect(x,y,x+6,y+6,BLACK_FINDER_PATTERN);
       fillRect(x+1,y+1,x+5,y+5,WHITE_FINDER_PATTERN);
       fillRect(x+2,y+2,x+4,y+4,BLACK_FINDER_PATTERN);

   end;



   {
     add orientation bits
    }
    procedure TQRBitMap.addAlignmentPatterns(version:integer);
    var
       j:integer;
       i:integer;
    begin


      for j:=2 to  getAlignmentPatternLength(version)-1 do
        for i:=2 to getAlignmentPatternLength(version)-1 do
            // do not paint on finder pattern if
            if ((Fbitmap[getAlignmentPattern(version,i)][getAlignmentPattern(version,j)]<>WHITE_FINDER_PATTERN) and
            (Fbitmap[getAlignmentPattern(version,i)][getAlignmentPattern(version,j)]<>BLACK_FINDER_PATTERN)) then
                      addAlignmentPattern(getAlignmentPattern(version,i)+1-3,getAlignmentPattern(version,j)+1-3);



    end;

    function TQRBitMap.getAlignmentPattern(version:integer;i:integer):integer;
    begin
         result:=0;

         case version of
            1: result:= alignmentPatterns1[i];
            2: result:= alignmentPatterns2[i];
            3:  result:= alignmentPatterns3[i];
            4: result:= alignmentPatterns4[i];
            5: result:= alignmentPatterns5[i];
            6: result:= alignmentPatterns6[i];
            7: result:= alignmentPatterns7[i];
            8: result:= alignmentPatterns8[i];
            9: result:= alignmentPatterns9[i];
            10: result:= alignmentPatterns10[i];
             11: result:= alignmentPatterns11[i];
             12: result:= alignmentPatterns12[i];
             13: result:= alignmentPatterns13[i];
             14: result:= alignmentPatterns14[i];
             15: result:= alignmentPatterns15[i];
             16: result:= alignmentPatterns16[i];
             17: result:= alignmentPatterns17[i];
             18: result:= alignmentPatterns18[i];
             19: result:= alignmentPatterns19[i];
             20: result:= alignmentPatterns20[i];
             21: result:= alignmentPatterns21[i];
             22: result:= alignmentPatterns22[i];
             23: result:= alignmentPatterns23[i];
             24: result:= alignmentPatterns24[i];
             25: result:= alignmentPatterns25[i];
             26: result:= alignmentPatterns26[i];
             27: result:= alignmentPatterns27[i];
             28: result:= alignmentPatterns28[i];
             29: result:= alignmentPatterns29[i];
             30: result:= alignmentPatterns30[i];
             31: result:= alignmentPatterns31[i];
             32: result:= alignmentPatterns32[i];
             33: result:= alignmentPatterns33[i];
             34: result:= alignmentPatterns34[i];
             35: result:= alignmentPatterns35[i];
             36: result:= alignmentPatterns36[i];
             37: result:= alignmentPatterns37[i];
             38: result:= alignmentPatterns38[i];
             39: result:= alignmentPatterns39[i];

         end;
end;

function TQRBitMap.getAlignmentPatternLength(version:integer):integer;
    begin
         result:=Length(alignmentPatterns0);
         if (version=1) then result:= Length(alignmentPatterns1);
         if (version=2) then result:= Length(alignmentPatterns2);
         if (version=3) then result:= Length(alignmentPatterns3);
         if (version=4) then result:= Length(alignmentPatterns4);
         if (version=5) then result:= Length(alignmentPatterns5);
         if (version=6) then result:= Length(alignmentPatterns6);
         if (version=7) then result:= Length(alignmentPatterns7);
         if (version=8) then result:= Length(alignmentPatterns8);
         if (version=9) then result:= Length(alignmentPatterns9);
         if (version=10) then result:= Length(alignmentPatterns10);
         if (version=11) then result:= Length(alignmentPatterns11);
         if (version=12) then result:= Length(alignmentPatterns12);
         if (version=13) then result:= Length(alignmentPatterns13);
         if (version=14) then result:= Length(alignmentPatterns14);
         if (version=15) then result:= Length(alignmentPatterns15);
         if (version=16) then result:= Length(alignmentPatterns16);
         if (version=17) then result:= Length(alignmentPatterns17);
         if (version=18) then result:= Length(alignmentPatterns18);
         if (version=19) then result:= Length(alignmentPatterns19);
         if (version=20) then result:= Length(alignmentPatterns20);
         if (version=21) then result:= Length(alignmentPatterns21);
         if (version=22) then result:= Length(alignmentPatterns22);
         if (version=23) then result:= Length(alignmentPatterns23);
         if (version=24) then result:= Length(alignmentPatterns24);
         if (version=25) then result:= Length(alignmentPatterns25);
         if (version=26) then result:= Length(alignmentPatterns26);
         if (version=27) then result:= Length(alignmentPatterns27);
         if (version=28) then result:= Length(alignmentPatterns28);
         if (version=29) then result:= Length(alignmentPatterns29);
         if (version=30) then result:= Length(alignmentPatterns30);
         if (version=31) then result:= Length(alignmentPatterns31);
         if (version=32) then result:= Length(alignmentPatterns32);
         if (version=33) then result:= Length(alignmentPatterns33);
         if (version=34) then result:= Length(alignmentPatterns34);
         if (version=35) then result:= Length(alignmentPatterns35);
         if (version=36) then result:= Length(alignmentPatterns36);
         if (version=37) then result:= Length(alignmentPatterns37);
         if (version=38) then result:= Length(alignmentPatterns38);
         if (version=39) then result:= Length(alignmentPatterns39);
end;


    {
      find blocks of the same color
     }
    function TQRBitMap.findBlock(x:integer;y:integer;map:TQRMatrix):integer;
    begin
      result:=0;

      if (x>=High(map))  then begin
          result:=0;
          exit;
      end;
      if (y>=High(map[x])) then begin
           result:=0;
           exit;
      end;

      if ((not isBlackValue(map[x][y])) and
        ( not isBlackValue(map[x+1][y])) and
        (not isBlackValue(map[x][y+1])) and
        (not isBlackValue(map[x+1][y+1])) ) then begin
           result:=1;
           exit;
        end;

      if ((isBlackValue(map[x][y])) and
        (isBlackValue(map[x+1][y])) and
        (isBlackValue(map[x][y+1])) and
        (isBlackValue(map[x+1][y+1]))) then begin
           result:=1;
           exit;
        end;

    end;

    {
      check if we find possition pattern 1011101
     }
    function TQRBitMap.findPosPatternH(x:integer;y:integer;map:TQRMatrix):boolean;
    var
       startWhite:boolean;
       endWhite:boolean;
    begin

        if (x>=Length(map)-6) then
        begin
            result:=false;
            exit;
        end;

        // check the pattern is surrounded by white modules
        startWhite:=true;
        if (x=0) then startWhite:=true
        else startWhite:=(not isBlackValue(map[x-1][y]));

        endWhite:=true;
        if (x>=Length(map)-7) then endWhite:=true
        else endWhite:=(not isBlackValue(map[x+7][y]));

        result:= ( (startWhite) and
        (isBlackValue(map[x][y])) and
        (not isBlackValue(map[x+1][y])) and
        (isBlackValue(map[x+2][y])) and
        (isBlackValue(map[x+3][y])) and
        (isBlackValue(map[x+4][y])) and
        (not isBlackValue(map[x+5][y])) and
        (isBlackValue(map[x+6][y])) and
        (endWhite) );
    end;

   {
     check if we find possition pattern 1011101
     }
    function TQRBitMap.findPosPatternV(x:integer;y:integer;map:TQRMatrix):boolean;
    var
       startWhite:boolean;
       endWhite:boolean;
    begin

        if (y>=Length(map[x])-6) then
        begin
           result:=false;
           exit;
        end;

        // check the pattern is surrounded by white modules
        startWhite:=true;
        if (y=0) then startWhite:=true
        else startWhite:=(not isBlackValue(map[x][y-1]));

        endWhite:=true;
        if (y>=length(map[x])-7) then  endWhite:=true
        else endWhite:=(not isBlackValue(map[x][y+7]));

        result:=( (startWhite) and
        (isBlackValue(map[x][y])) and
        (not isBlackValue(map[x][y+1])) and
        (isBlackValue(map[x][y+2])) and
        (isBlackValue(map[x][y+3])) and
        (isBlackValue(map[x][y+4])) and
        (not isBlackValue(map[x][y+5])) and
        (isBlackValue(map[x][y+6])) and
        (endWhite) ) ;
    end;

    {
      find number of adjacent modules in the same color
     }
    function TQRBitMap.findAdjacentH(x:integer;y:integer;map:TQRMatrix):integer;
    var
    i:integer;
    counter:integer;
    begin

      if ((x>=1) and (isBlackValue(map[x-1][y])=isBlackValue(map[x][y]))) then
      begin
         result:=0;
         exit;
      end;

      counter:=1;
      for i:=x+1 to High(map) do
          if (isBlackValue(map[i][y])=isBlackValue(map[x][y])) then counter:=counter+1
          else break;


      result:=counter;
    end;

    {
      find number of adjacent modules in the same color
     }
    function TQRBitMap.findAdjacentV(x:integer;y:integer;map:TQRMatrix):integer;
    var
    i:integer;
    counter:integer;
    begin

      if ((y>=1) and (isBlackValue(map[x][y-1])=isBlackValue(map[x][y]))) then
      begin
         result:=0;
         exit;
      end;

      counter:=1;
      for i:=y+1 to High(map[x]) do
          if (isBlackValue(map[x][i])=isBlackValue(map[x][y])) then counter:=counter+1
          else break;


      result:=counter;
    end;


    function TQRBitMap.selectMask():integer;
    var
       i:integer;
       points:array[0..7] of integer;
       points1:array[0..7] of integer;
       points2:array[0..7] of integer;
       points3:array[0..7] of integer;
       points4:array[0..7] of integer;
       map:TQRMatrix;
       blacks:integer;
       x:integer;
       y:integer;
       adjacents:integer;
       totalBits:integer;
       deviation:integer;
       proportion:integer;
       best:integer;
    begin

      for i:=0 to 7 do begin
        map:=applyMask(i);


        points1[i]:=0;
        points2[i]:=0;
        points3[i]:=0;
        points4[i]:=0;
        blacks:=0;

        for x:=0 to FmaxX-1 do begin
          for y:=0 to FmaxY-1 do begin

          if (isBlackValue(map[x][y])) then blacks:=blacks+1;

          adjacents:=findAdjacentH(x,y,map);
          if (adjacents>5) then points1[i]:=points1[i] + (3+ (adjacents-5));
          adjacents:=findAdjacentV(x,y,map);
          if (adjacents>5) then points1[i]:=points1[i] + (3+ (adjacents-5));

          if (findPosPatternH(x,y,map))  then
              points3[i]:=points3[i] + 40;

          if (findPosPatternV(x,y,map)) then
              points3[i]:=points3[i] + 40;

          if (findBlock(x,y,map)>0) then  points2[i]:=points2[i] + 3;

        end; // y
        end; // x

        // calculate N4 x k
        totalBits:= (Length(map))* (Length(map[0]));

        deviation:=0;
        proportion:=  trunc((100*blacks)/totalBits);
        if  (proportion>= 50) then deviation:=proportion-50
        else if (proportion<50) then deviation:=50-proportion;

        if (((deviation mod 5)=0) and (deviation>0)) then deviation:=deviation-1;
        deviation:=trunc(deviation / 5);
        points4[i]:=points4[i]+(10*deviation);

      end; // next mask

      // get the one with less points
      best:=0;
      for i:=0 to 7 do points[i]:=points1[i]+points2[i]+points3[i]+points4[i];
      for i:=0 to 7 do
        if (points[best]>points[i]) then best:=i;

      result:= best;

    end;



    {
      create a bit map for the given mask
     }
    function TQRBitMap.applyMask(mask:integer):TQRMatrix;
    var
       i:integer;
       j:integer;
       bit:integer;
       map:TQRMatrix;
       skip:boolean;
    begin


      setLength(map,FmaxX,FmaxY);

      for i:=0 to FmaxX-1 do
        for j:=0 to FmaxY-1 do map[i][j]:=Fbitmap[i][j];

      bit:=0;

      for i:=0 to FmaxX-1 do
        for j:=0 to FmaxY-1 do begin

      if (mask=0) then bit:=(i + j) mod 2;
      if (mask=1) then bit:=i mod 2;
      if (mask=2) then bit:=j mod 3;
      if (mask=3) then bit:=(i + j) mod 3;
      if (mask=4) then bit:=(trunc(i / 2) + trunc(j / 3)) mod 2;
      if (mask=5) then bit:=(i * j) mod 2 + (i * j) mod 3;
      if (mask=6) then bit:=((i * j) mod 2 + (i * j) mod 3) mod 2;
      if (mask=7) then  bit:=((i * j) mod 3 + (i+j) mod 2) mod 2;

      if (bit=0) then bit:=1
      else bit:=0;

      {
      The mask pattern is generated by defining as dark any module in the
      encoding region (excluding the area reserved for Format Information and the Version Information
      }
      skip:=true;

      if (Fbitmap[j][i]=WHITE) then  skip:=false;
      if (Fbitmap[j][i]=BLACK) then skip:=false;
      if (Fbitmap[j][i]=EMPTY) then skip:=false;


      if (not skip) then begin

        if (not isBlackValue(Fbitmap[j][i]))  then  begin
          if (bit=0) then map[j][i]:=WHITE
          else  map[j][i]:=BLACK;
        end
        else if (isBlackValue(Fbitmap[j][i])) then begin
          if (bit=1) then  map[j][i]:=WHITE
          else map[j][i]:=BLACK;
        end

      end;


     end;

     result:= map;
    end;

    {
      paint rect
     }
    procedure TQRBitMap.fillRect(x1:integer;y1:integer;x2:integer;y2:integer;color:integer);
    var
       i:integer;
       j:integer;
    begin

      for i:=x1 to x2 do
        for  j:=y1 to y2 do  setBit(i,j,color);
    end;

    {
      paint line
     }
    procedure TQRBitMap.line(x1:integer;y1:integer;x2:integer;y2:integer;color:integer);
    var
       i:integer;
    begin

       if (y1=y2) then  for i:=x1 to x2 do  setBit(i,y1,color)
       else  for i:=y1 to y2 do setBit(x1,i,color);

    end;


function TQRBitMap.BinToDec(Str: string): Integer;
var
Len, Res, i: Integer;
v:integer;
begin

   Len:=Length(Str);
    Res:=0;
     for i:=1 to Len do
      if (Str[i]='0')or(Str[i]='1') then
       begin
         if (Str[i]='0') then v:=0;
         if (Str[i]='1') then v:=1;
         Res:=(Res * 2)+ v;
      end;

    Result:=Res;

  end;

    procedure TQRBitMap.placeFormatInformation(map:TQRMatrix;value:integer);
    var
       i:integer;
       bits:integer;
       bit:integer;
       bs:TBitString;
    begin

      bs:=TBitString.create();

      try

      if (value=-1) then      bs.addBits(0,15)
      else     bs.addBits(BinToDec(formatPatterns[value]),15);

      for i:=0 to 7 do begin
          bit:=bs.getAndRemoveBitsFILO(1);

          if (bit<>0) then bit:=BLACK_FORMAT_PATTERN
          else bit:=WHITE_FORMAT_PATTERN;

          if (i<=5) then setBit2(map,8,i,bit)
          else  setBit2(map,8,i+1,bit);

          setBit2(map,(FmaxX-1)-i,8,bit);
      end;

      for i:=0 to 6 do begin
          bit:=bs.getAndRemoveBitsFILO(1);

          if (bit<>0) then bit :=BLACK_FORMAT_PATTERN
          else bit:=WHITE_FORMAT_PATTERN;

          setBit2(map,8,(FmaxY-7)+ i,bit);

          if (i=0) then setBit2(map,7-i,8,bit)
          else  setBit2(map,6-i,8,bit);
      end;

      setBit2(map,8,FmaxY-8,BLACK_FORMAT_PATTERN);

      finally
             bs.free;  // fix 23.4.13
             bs:=nil;
      end;
end;


   procedure TQRBitMap.placeVersionInformation(map:TQRMatrix;version:integer;reset:boolean );
    var
       i:integer;
       bs:TBitString;
       bit:integer;
       a:integer;
       b:integer;
    begin

      bs:=nil;
      if (version<7) then exit;

      bs:=TBitString.create();

      try

      if (reset) then bs.addBits(0,18)
      else bs.addBits(versionPatterns[version-7],18);

      for  i:=0 to 17 do begin
          bit:=bs.getAndRemoveBitsFILO(1);

          if (bit=1) then bit :=BLACK_VERSION_PATTERN
          else bit:=WHITE_VERSION_PATTERN;

          a:=i mod 3;
          b:=trunc(i / 3);


          setBit2(map,b,FmaxY-11+a,bit);
          setBit2(map,FmaxX-11+a,b,bit);
      end;

      finally
             if (bs<>nil) then bs.Free; // fix 23.4.13
      end;

    end;

    {
     * apply mask to the bitmap and place the format information
     }
   procedure TQRBitMap.placeMask(value:integer;ecLevel:integer);
   var
      mask:integer;
   begin


       value:=value shl 3;

       mask:=selectMask2(value,FcodeVersion);
       value:=value or mask;

       placeFormatInformation(Fbitmap,value);
       placeVersionInformation(Fbitmap,FcodeVersion,false);

       Fbitmap:=applyMask(mask);

    end;

    procedure TQRBitMap.placeCodewords(var cws:TQRVector);
    var
       i:integer;
       j:integer;
       pointLeft:array[0..2] of integer;
       pointRight:array[0..2] of integer;
       point:array[0..2] of integer;
       havePoint:boolean;
       right:boolean;
       tmpCounter:integer;
       mask:integer;
    begin


       {
       An method for placement in the symbol is to regard the interleaved codeword
        sequence as a single bit stream, which is placed (starting with the most significant bit)
        in the two-module wide columns alternately upwards and downwards from the right to left
        of the symbol.  In each column the bits are placed alternately in the right and left modules,
        moving upwards or downwards according to the direction of placement and skipping areas occupied
        by function patterns, changing direction at the top or bottom of the column.
        Each bit shall always be placed in the first available module position.
      }


       pointRight[0]:=FmaxX-1;
       pointRight[1]:=FmaxY; // in the first getPosNextPixel call we will substract 1
       pointRight[2]:=-1;
       pointLeft[0]:=FmaxX-2;
       pointLeft[1]:=FmaxY; // in the first getPosNextPixel call we will substract 1
       pointLeft[2]:=-1;
       right:=true;
       havePoint:=false;

       tmpCounter:=0;
       for i:=0  to High(cws) do begin
            if (tmpCounter<0) then break;

            mask:=256;
            for j:=0 to 7 do begin
              tmpCounter:=tmpCounter+1;

              mask:=mask shr 1;

              havePoint:=false;
              while (not havePoint) do begin
                if (right)  then begin
                    getPosNextPixel(pointRight);
                    point[0]:=pointRight[0];
                    point[1]:=pointRight[1];
                    point[2]:=pointRight[2];
                end
                else  begin
                    getPosNextPixel(pointLeft);
                    point[0]:=pointLeft[0];
                    point[1]:=pointLeft[1];
                    point[2]:=pointLeft[2];
                  end;

                 if (Fbitmap[point[0]][point[1]]=EMPTY) then
                                                            havePoint:=true;
                 right:=not right;
              end;

              if ((cws[i] and mask)<>0) then setBit(point[0],point[1],BLACK)
              else setBit(point[0],point[1],WHITE);


            end;
       end;

   end;

    {
      get next possition of the next pixels to be placed
     }
    procedure TQRBitMap.getPosNextPixel(var point:array of integer);
    var
       done:boolean;
       direction:integer;
    begin

        done:=false;
        while (not done) do begin

            direction:=point[2];

            point[1]:=point[1]+direction; // y

            if (point[1]<0) then begin
                  point[1]:=0;
                  if ((point[0]=7) or (point[0]=8)) then point[0]:=point[0]-3
                  else point[0]:=point[0]-2;

                  point[2]:=1; // change direction
            end;

            if (point[1]>=FmaxY) then begin
                  point[1]:=FmaxY-1;
                  if ((point[0]=7) or (point[0]=8)) then point[0]:=point[0]-3
                  else point[0]:=point[0]-2;

                  point[2]:=-1; // change direction
            end;

            //if (this.bitmap[point[0]][point[1]]=EMPTY)
            done:=true;

        end;

    end;


        // find blocks of the same color
    function TQRBitMap.findBlock2(x:integer;y:integer;map:TQRMatrix;visited:TQRMatrix):TQRVector ;
    var
    moreX:boolean;
    moreY:boolean;
    r:TQRVector;
    j:integer;
    begin

       setlength(r,2);
       r[0]:=0;
       r[1]:=0;

       if ((x>FmaxX-2) or (y>FmaxY-2)) then begin
          result:=r;
          exit;
       end;

      if (visited[x][y]=0) then visited[x][y]:=1
      else begin
            result:=r;
            exit;
           end;


      if ((isBlackValue(map[x+1][y])=isBlackValue(map[x][y])) and
        (isBlackValue(map[x][y+1])=isBlackValue(map[x][y])) and
        (isBlackValue(map[x+1][y+1])=isBlackValue(map[x][y])) and (visited[x+1][y]=0) and (visited[x][y+1]=0) and (visited[x+1][y+1]=0)  )  then begin

          r[0]:=2;
          r[1]:=2;

          visited[x+1][y]:=1;
          visited[x][y+1]:=1;
          visited[x+1][y+1]:=1;

          moreX:=true;
          moreY:=true;

          while ((moreX or moreY) and ((r[1]+y)<FmaxY) and ((r[0]+x)<FmaxX)) do begin

        	  	if ((moreX) and(r[0]+x<FmaxX)) then begin
        	  		for j:=0 to r[1]-1 do  begin
        	  			if (visited[x+r[0]][y+j]=1) then moreX:=false;

        	  			if (isBlackValue(map[x][y])<>isBlackValue(map[x+r[0]][y+j])) then  moreX:=false;
        	  		end;

        	  		if (moreX) then begin
        	  			for j:=0 to r[1]-1 do visited[x+r[0]][y+j]:=1;
        	  			r[0]:=r[0]+1;
        	  		end;
        	  	end;
        	  	if ((moreY) and (r[1]+y<FmaxY)) then begin
        	  		for j:=0 to r[0]-1 do begin
        	  			if (visited[x+j][y+r[1]]=1) then moreY:=false;

        	  			if (isBlackValue(map[x][y])<>isBlackValue(map[x+j][y+r[1]] )) then  moreY:=false;
        	  		end;

        	  		if (moreY) then begin
        	  			for j:=0 to r[0]-1 do visited[x+j][y+r[1]]:=1;
        	  			r[1]:=r[1]+1;
        	  		end;
        	  	end;

          end;

      end;

       result:=r;

    end;


    function TQRBitMap.isBlackValue2(map:TQRMatrix;x:integer;y:integer):boolean;
    begin

      if (map[x][y]=EMPTY) then result:=false;

      result:=((map[x][y] and $F0)>0);

    end;

    //
    // check if we find possition pattern 1011101
      function TQRBitMap.findPosPatternH2(x:integer;y:integer;map:TQRMatrix):boolean;
          var
       startWhite:boolean;
       endWhite:boolean;
    begin

        if (x>=Length(map)-6) then
        begin
            result:=false;
            exit;
        end;

        // check the pattern is surrounded by white modules
        startWhite:=true;
        if (x=0) then startWhite:=true
        else begin
                startWhite:=(not isBlackValue(map[x-1][y]));

        	if (x>=2) then startWhite:=startWhite and (not isBlackValue(map[x-2][y]));
        	if (x>=3) then startWhite:=startWhite and (not isBlackValue(map[x-3][y]));
        	if (x>=4) then startWhite:=startWhite and (not isBlackValue(map[x-4][y]));

        end;

        endWhite:=true;
        if (x>=Length(map)-7) then endWhite:=true
        else begin
             endWhite:=(not isBlackValue(map[x+7][y]));

              if (x<Length(map)-8) then endWhite:=endWhite and  (not isBlackValue(map[x+8][y]));
              if (x<Length(map)-9)  then endWhite:=endWhite and (not isBlackValue(map[x+9][y]));
              if (x<Length(map)-10)  then endWhite:=endWhite and (not isBlackValue(map[x+10][y]));

        end;

        result:= (
        (isBlackValue(map[x][y])) and
        (not isBlackValue(map[x+1][y])) and
        (isBlackValue(map[x+2][y])) and
        (isBlackValue(map[x+3][y])) and
        (isBlackValue(map[x+4][y])) and
        (not isBlackValue(map[x+5][y])) and
        (isBlackValue(map[x+6][y]))
        )  and ((startWhite) or (endWhite));
    end;


     // check if we find possition pattern 1011101
    function TQRBitMap.findPosPatternV2(x:integer;y:integer;map:TQRMatrix):boolean;
      var
       startWhite:boolean;
       endWhite:boolean;
    begin

        if (y>=Length(map[x])-6) then
        begin
           result:=false;
           exit;
        end;

        // check the pattern is surrounded by white modules
        startWhite:=true;
        if (y=0) then startWhite:=true
        else begin
             startWhite:=(not isBlackValue(map[x][y-1]));

             if (y>=2) then startWhite:=startWhite and (not isBlackValue(map[x][y-2]));
             if (y>=3) then startWhite:=startWhite and (not isBlackValue(map[x][y-3]));
             if (y>=4) then startWhite:=startWhite and (not isBlackValue(map[x][y-4]));
        end;

        endWhite:=true;
        if (y>=length(map[x])-7) then  endWhite:=true
        else begin
             endWhite:=(not isBlackValue(map[x][y+7]));


        	if (y<Length(map)-8) then endWhite:=endWhite and (not isBlackValue(map[x][y+8]));
        	if (y<Length(map)-9) then endWhite:=endWhite and (not isBlackValue(map[x][y+9]));
        	if (y<Length(map)-10) then endWhite:=endWhite and (not isBlackValue(map[x][y+10]));
             end;

        result:=(
        (isBlackValue(map[x][y])) and
        (not isBlackValue(map[x][y+1])) and
        (isBlackValue(map[x][y+2])) and
        (isBlackValue(map[x][y+3])) and
        (isBlackValue(map[x][y+4])) and
        (not isBlackValue(map[x][y+5])) and
        (isBlackValue(map[x][y+6]))
        )  and ((startWhite) or (endWhite));


    end;

    // find number of adjacent modules in the same color
    function TQRBitMap.findAdjacentH2(x:integer;y:integer;map:TQRMatrix):integer;
    var
    i:integer;
    counter:integer;
    begin
      counter:=1;
      for i:=x+1 to High(map) do
          if (isBlackValue(map[i][y])=isBlackValue(map[x][y])) then counter:=counter+1
          else break;


      result:=counter;
    end;

    //
    // find number of adjacent modules in the same color
     //
    function  TQRBitMap.findAdjacentV2(x:integer;y:integer;map:TQRMatrix):integer;
    var
    i:integer;
    counter:integer;
    begin

      counter:=1;
      for i:=y+1 to High(map[x]) do
          if (isBlackValue(map[x][i])=isBlackValue(map[x][y])) then counter:=counter+1
          else break;


      result:=counter;
    end;

    function TQRBitMap.selectMask2(ecvalue:integer;codeVersion:integer):integer;
    var
       value:integer;
       i:integer;
       points:array[0..7] of integer;
       points1:array[0..7] of integer;
       points2:array[0..7] of integer;
       points3:array[0..7] of integer;
       points4:array[0..7] of integer;
       map:TQRMatrix;
       blacks:integer;
       x:integer;
       y:integer;
       adjacents:integer;
       totalBits:integer;
       deviation:integer;
       proportion:integer;
       best:integer;
       visited:TQRMatrix;
       block:TQRVector;
    begin


  {  	8.8.1	Mask Patterns
    	Table 23 shows the Mask Pattern Reference (binary reference for use in the Format Information) and the mask pattern generation condition.  The mask pattern is generated by defining as dark any module in the encoding region (excluding the area reserved for Format Information and the Version Information) for which the condition is true; in the condition, i refers to the row position of the module in question and j to its column position, with (i, j) = (0, 0) for the top left module in the symbol.
    	Table 23 — Mask pattern generation conditions
    	Mask Pattern Reference	Condition
    	000	(i + j) mod 2 = 0
    	001	i mod 2 = 0
    	010	j mod 3 = 0
    	011	(i + j) mod 3 = 0
    	100	((i div 2) + (j div 3)) mod 2 = 0
    	101	(i j) mod 2 + (i j) mod 3 = 0
    	110	((i j) mod 2 + (i j) mod 3) mod 2 = 0
    	111	((i j) mod 3 + (i+j) mod 2) mod 2 = 0
    	Figure 17 shows all Mask Patterns, illustrated in a Version 1 symbol; Figure 18 simulates the effects of masking using Mask Pattern References 000 to 111.



    	 6.8 Data masking

1. Data masking is not applied to function patterns.
2. Convert the given module pattern in the encoding region (excluding the format information and the version
information) with multiple matrix patterns successively through the XOR operation. For the XOR operation,
lay the module pattern over each of the data masking matrix patterns in turn and reverse the modules (from
light to dark or vice versa) which correspond to dark modules of the data masking pattern.
3. Then evaluate all the resulting converted patterns by charging penalties for undesirable features on each
conversion result.
4. Select the pattern with the lowest penalty points score.


The data mask pattern is generated by defining as dark any module
in the encoding region (excluding the area reserved for format information and the version information) for
which the condition is true; in the condition, i refers to the row position of the module in question and j to its
column position, with (i, j) = (0, 0) for the top left module in the symbol.

000 (i + j) mod 2 = 0
001  i mod 2 = 0
010 j mod 3 = 0
011 (i + j) mod 3 = 0
100 ((i div 2) + (j div 3)) mod 2 = 0
101 (i j) mod 2 + (i j) mod 3 = 0
110  ((i j) mod 2 + (i j) mod 3) mod 2 = 0
111  ((i+j) mod 2 + (i j) mod 3) mod 2 = 0


After performing the data masking operation with each data mask pattern in turn, the results shall be
evaluated by scoring penalty points for each occurrence of the following features. The higher the number of
points, the less acceptable the result. In Table 11 below, the variables N1 to N4 represent weighted penalty
scores for the undesirable features (N1=3, N2=3, N3=40, N4=10), i is the amount by which the number of
adjacent modules of the same color exceeds 5 and k is the rating of the deviation of the proportion of dark
modules in the symbol from 50% in steps of 5%. Although the data masking operation is only performed on
the encoding region of the symbol excluding the format information, the area to be evaluated is the complete
symbol.

Adjacent modules in row/column in
same color				No. of modules = (5 + i) 		N1 + i

Block of modules in same color 		Block size = m × n 			N2 × (m - 1) × (n - 1)

1 : 1 : 3 : 1 : 1 ratio
(dark:light:dark:light:dark) pattern in
row/column, preceded or followed
by light area 4 modules wide							N3

Proportion of dark modules in
entire symbol				50 ± (5 × k)% to 50 ± (5 × (k + 1))%	N4 × k

}
      for i:=0 to 7 do begin


          map:=applyMask(i);

          value:=ecvalue or i;
          placeFormatInformation(map,value);
          placeVersionInformation(map,codeVersion,false);

        //printMask(map);

        points1[i]:=0;
        points2[i]:=0;
        points3[i]:=0;
        points4[i]:=0;
        blacks:=0;

        //System.out.println("");
        //System.out.println("Mask "+i);


        for x:=0 to FmaxX-1 do begin
           y:=0;
           while y<=FmaxY-1 do begin
        		adjacents:=findAdjacentV2(x,y,map);
        		if (adjacents>5) then begin
        			points1[i]:=points1[i] + (3+ (adjacents-5));
        			//System.out.println("x="+x+" y="+y+ " adjacent in same color Vertical add 3+"+adjacents+"-5 = "+(3+ (adjacents-5)));
        		end;
        		y:=y+adjacents-1;
                        y:=y+1;
        end;
        end;


        for y:=0 to FmaxY-1 do begin
             x:=0;
             while x<=FmaxX-1 do begin

                adjacents:=findAdjacentH2(x,y,map);
                if (adjacents>5) then begin
              	  points1[i]:=points1[i] + (3+ (adjacents-5));
              	//System.out.println("x="+x+" y="+y+ " adjacent in same color Horizontal add 3+"+adjacents+"-5 = "+(3+ (adjacents-5)));
                end;
                x:=x+adjacents-1;
                x:=x+1;
        end;
        end;

        //System.out.println("** Total adjacent same color "+points1[i]);

        setLength(visited,FmaxX,FmaxY);

        for x:=0 to FmaxX-1 do
          for y:=0 to FmaxY-1 do visited[x][y]:=0;

        for y:=0 to FmaxY-1 do begin
            for x:=0 to FmaxX-1 do begin
                block:=findBlock2(x,y,map,visited);
                if ((block[0]>1) and (block[1]>1))  then begin
              	  points2[i]:=points2[i] + 3*(block[0]-1)*(block[1]-1);
              	//System.out.println("x="+x+" y="+y+ " block add 3*+("+block[0]+"-1)*("+block[1]+"-1) = "+3*(block[0]-1)*(block[1]-1));
                end;
          end;
        end;

        //System.out.println("** Total blocks score "+points2[i]);

        for x:=0 to FmaxX-1 do begin
          for y:=0 to FmaxY-1 do begin

        	  //System.out.println("x="+x+" y="+y+ " is black "+isBlack(map[x][y]));

          if (isBlackValue(map[x][y])) then blacks:=blacks+1;

          if (findPosPatternH2(x,y,map))  then begin
        	  //System.out.println("x="+x+" y="+y+ " Horizontal pattern 1:1:3:1:1 add 40");
              points3[i]:=points3[i] + 40;
            end;
          if (findPosPatternV2(x,y,map)) then begin
        	  //System.out.println("x="+x+" y="+y+ " Vertical pattern 1:1:3:1:1 add 40");
              points3[i]:=points3[i] + 40;
           end;


        end; // y
        end; // x

        //System.out.println("** Total 1:1:3:1:1 score "+points3[i]);



        {
         k is the rating of the deviation of the proportion of dark
		modules in the symbol from 50% in steps of 5%. Although the data masking operation is only performed on
		the encoding region of the symbol excluding the format information, the area to be evaluated is the complete
		symbol.
         }

     // calculate N4 x k
        totalBits:= (Length(map))* (Length(map[0]));

        deviation:=0;
        proportion:=  trunc((100*blacks)/totalBits);
        if  (proportion>= 50) then deviation:=proportion-50
        else if (proportion<50) then deviation:=50-proportion;

        if (((deviation mod 5)=0) and (deviation>0)) then deviation:=deviation-1;
        deviation:=trunc(deviation / 5);
        points4[i]:=points4[i]+(10*deviation);
      end; // next mask

      // get the one with less points
      best:=0;
      for i:=0 to 7 do points[i]:=points1[i]+points2[i]+points3[i]+points4[i];
      for i:=0 to 7 do
        if (points[best]>points[i]) then best:=i;

      result:= best;

    end;


end.
