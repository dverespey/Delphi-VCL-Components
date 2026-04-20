unit BitString;
{                             
  RAztecCode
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

uses Math;

	type TBitString = class(TObject)
	private
	protected
        {
            this string contains the value as a serie of 1 and 0
         }
          FValue:String;
	public
          procedure addBits(valueI:integer;bits:integer);
          procedure concatenate(bs:TBitString);
          function getLength():integer;
          function getAndRemoveBits(bits:integer):integer;
          function getAndRemoveBitsFILO(bits:integer):integer;
          function convertStringToInt(s:String):integer;

	published
	  { Published  Declarations }
          constructor create();
	end    ;


implementation

{ add the x lright most bits of the integer to the string }
procedure TBitString.addBits(valueI:integer;bits:integer);
var
i:integer;
mask:integer;
begin

        for i:=bits-1 downto 0 do   begin
            mask :=round(intPower(2, i));
            if ( (valueI and mask)=0) then Fvalue:=Fvalue+'0'
            else Fvalue:=Fvalue + '1';
        end;

end;

{concatenate of another bit string}
procedure TBitString.concatenate(bs:TBitString);
begin
        FValue:=FValue + bs.Fvalue;
end;


{get number of bits in string}
function TBitString.getLength():integer;
begin
     result:=length(FValue);
end;

{ get and remove bits FIFO}
function TBitString.getAndRemoveBits(bits:integer):integer;
var
s:String;
begin

        // if no more bits available return 1, padding
        result:=1;
        if FValue<>'' then begin

        s:='';
        if (bits<length(FValue)) then begin
          s:=copy(FValue,1,bits);
          FValue:=copy(FValue,bits+1,length(Fvalue)-bits);

        end
        else begin
          s:=FValue;
          FValue:='';

          {add dummy 1 bits at the end}
          while (length(s)<bits) do s:=s+'1';
        end;

        result:=convertStringToInt(s);

        end;

end;

{get and remove bits, FILO}
function TBitString.getAndRemoveBitsFILO(bits:integer):integer;
var
s:String;
begin

  result:=0;
  if FValue<>'' then begin

  s:='';
  if (bits<length(FValue)) then begin
          s:=copy(FValue,length(Fvalue)+1-bits,bits);
          FValue:=copy(FValue,1,length(Fvalue)-bits);
        end
        else begin
          s:=FValue;
          FValue:='';
        end;

     result:=convertStringToInt(s);

  end;


end;


{convert the string to int}
function TBitString.convertStringToInt(s:String):integer;
var
  Len, Res, i: Integer;
  Error: Boolean;
begin

  Error:=False;
  Len:=Length(s);
  Res:=0;

  for i:=1 to Len do
    if (s[i]='1') then  Res:=Res+round(intPower(2, Len-i));

   Result:=Res;

end;

constructor TBitString.create();
begin
FValue:='';
end;


end.
