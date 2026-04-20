{
     MrPLC.pas
     Generic inteface to a plc thru DDE

     Author: David Verespey
     Date:   03/20/96

     Operation:
     ----------

     This module replaces the generic PLC module. It will allow access to a PLC thru
     the ICOM program one address at a time.

     Procedures and Functions:
     -------------------------

     OpenService(DdeService: string; DdeTopic: string): Boolean;
       Must be called before any data is read from or written to the PLC. Returns a
       true if the DDE link was intiated.

     CloseService;
       Called before deleteing the object to close the DDE connection.

     Properties:
     -----------

     Address
       PLC address that will subsequently be read or written to.

     Example:
     --------

            Open:

            PLC.Open('MrService','MrTopic');

            Read:

            PLC.Address := N30:0;         Point to this address
            PLC.AsString := '1';          Set to 1 ***NOTE String***
            or
            PLC.AsInteger := 1;          ****NOTE Integer****
            or
            PLC.AsBoolean :=True;        ****NOTE Boolean****

            Write:

            PLC.Address := N30:0;         Point to this address
            StringVar := PLC.AsString;    Get data from that address ***NOTE String***
            or
            IntVar := PLC.AsInteger ;    ****NOTE Integer****
            or
            BoolVar:= PLC.AsBoolean;     ****NOTE Boolean****

            Close:

            PLC.Close;

            NEW LONG READS AND WRITES(limit 4096 bytes)
            David Verespey 07/21/97

            PLC.Address := N30:0;
            PLC.DataLength := 1000
            if PLC.Read then
            begin
            	var1:=PLC.Data[0];
              ...
              var1000:=PLC.Data[1000];
            end;

            PLC.Address := N30:0;
            PLC.DataLength := 1000
            for i:=1 to 1000 do
            begin
            	PLC.Data[i-1]:=Var[i];
            end;
            PLC.Write;

}
unit Mrplc;

interface

uses
  SysUtils, WinTypes, WinProcs, Messages, Classes, Graphics, Controls,
  Forms, Dialogs, DdeMan, OleCtrls, ASABDHLib_TLB, ASABETHERNETLib_TLB;

type
  TASMode = (aNone,aASDH,aASET);
  TMrPLC = class(TDdeClientConv)
  private
    { Private declarations }
        fReady: Boolean;
        fAddress: string;
        fData: array of integer;
        fDataLength: integer;
        fEmulatorMode: boolean;
        fPdata: PChar;
        fBusy:boolean;
        function TrimToInt(Data: string):integer;
  protected
    { Protected declarations }
        procedure SetAsString(data: string); virtual;
        procedure SetAsInteger(data: integer); virtual;
        procedure SetAsBoolean(data: Boolean); virtual;
        function GetAsString: string; virtual;
        function GetAsInteger: integer; virtual;
        function GetAsBoolean: Boolean; virtual;
        procedure SetAddress(address: string); virtual;
        function GetAddress: string; virtual;
        procedure SetDataLength(length: integer); virtual;
  			function	GetData  (index : integer) : integer;
  			procedure	SetData  (index : integer; value : integer);
  public
        constructor Create(Owner: TComponent); override;
        destructor Destroy; override;
        function OpenService(DdeService: string; DdeTopic: string): Boolean; virtual;
        procedure CloseService; virtual;
        function Read: boolean; virtual;
        function Write: boolean; virtual;

        Property AsString : string
        read GetAsString
        write SetAsString;

        Property AsInteger : integer
        read GetAsInteger
        write SetAsInteger;

        Property AsBoolean : Boolean
        read GetAsBoolean
        write SetAsBoolean;

        property BigData  [index : integer] : integer
        read GetData
        write SetData; default;

        property DataLength : integer
        read fDataLength
        write SetDataLength;

        property EmulatorMode : boolean
        read fEmulatorMode
        write fEmulatorMode;

        property Busy: boolean
        read fBusy
        write fBusy;

        property Address: string
        read GetAddress
        write SetAddress;

  published
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('NUMMI PLC Tools', [TMrPLC]);
end;

constructor TMrPLC.Create(Owner: TComponent);
begin
	inherited Create(Owner);
  fBusy:=false;
end;

destructor TMrPLC.Destroy;
begin
  fData:=nil;
	inherited destroy;
end;

function TMrPLC.OpenService(DdeService: string; DdeTopic: string): Boolean;
begin
  result:=False;
  if SetLink(DdeService,DdeTopic) then
  begin
    if ConnectMode=ddeAutomatic then
    begin
      fReady:=True;
      result:=True;
    end
    else
    begin
      if OpenLink then
      begin
        result:=True;
        fReady:=True;
      end
      else
      begin
        if OpenLink then
        begin
          result:=True;
          fReady:=True;
        end
        else
        begin
          fReady:=false;
        end;
      end;
    end;
  end
  else
  begin
    if SetLink(DdeService,DdeTopic) then
    begin
      if ConnectMode=ddeAutomatic then
      begin
        fReady:=True;
        result:=True;
      end
      else
      begin
        if OpenLink then
        begin
          result:=True;
          fReady:=True;
        end
        else
        begin
          if OpenLink then
          begin
            result:=True;
            fReady:=True;
          end
          else
          begin
            fReady:=false;
          end;
        end;
      end;
    end
    else
    begin
      fReady:=false;
    end;
  end;
end;

procedure TMrPLC.CloseService;
begin
  CloseLink;
  fReady:=False;
end;

function TMrPLC.Read: boolean;
var
	readlength, read, offset, intfileoffset: integer;
  datastr, typefile, fileoffset: string;
begin
  result:=true;
  fBusy:=True;

  if fDataLength > 0 then
  begin
    if not fEmulatorMode then
    begin
      offset:=pos(':',fAddress);
      typefile:=copy(fAddress,1,offset);
      fileoffset:=copy(fAddress,offset+1,length(faddress)-offset);

      offset:=0;

      readlength:=fDataLength;
      while readlength > 0 do
      begin
        // get length this time
        if readlength > 100 then
        begin
          read:=100;
          readlength:=readlength-100
        end
        else
        begin
          read:=readlength;
          readlength:=0;
        end;
        // read
        try
          fPData := RequestData(typefile+fileoffset+',L'+IntToStr(read));
          datastr := string(fPData);
          strDispose(fPData);
          // process string data
          while Pos(#9,datastr) > 0 do
          begin
            fData [offset] :=TrimToInt( Copy(datastr,1,Pos(#9,datastr)-1));
            datastr:=Copy(datastr,Pos(#9,datastr)+1,length(datastr)-Pos(#9,datastr));
            INC(offset);
          end;
          fData [offset] :=TrimToInt(datastr);//TrimToInt( Copy(datastr,1,Pos(#9,datastr)-1));
          INC(offset);
          intfileoffset:=StrToInt(fileoffset);
          intfileoffset:=intfileoffset+100;
          fileoffset:=IntToStr(intfileoffset);
        except
          raise Exception.Create('Error on RequestData');
          result:=false;
          fBusy:=False;
          exit;
        end;
      end;
    end
    else
    begin
      datastr:='';
      for intfileoffset:=0 to fDataLength-1 do
      begin
        try
          fPData := RequestData(fAddress+IntToStr(intfileoffset));
          datastr := string(fPData);
          fData [intfileoffset] := TrimToInt(datastr);
          strDispose(fPData);
        except
          // ignore anything not found here
          fData [intfileoffset] := 0;
        end;
        datastr:='';
      end;
    end;
  end;
  fBusy:=False;
end;

function TMrPLC.Write: boolean;
var
	writelength,write,i,offset: integer;
  writestr: string;
begin
	result:=true;
  fBusy:=True;
  offset:=0;
  if fDataLength > 0 then
  begin
    writelength:=fDataLength;
    while writelength > 0 do
    begin
      // get length this time
      if writelength > 100 then
      begin
        write:=100;
        writelength:=writelength-100
      end
      else
      begin
        write:=writelength;
        writelength:=0;
      end;
      // clear send str
      writestr:='';
      if fEmulatorMode then
      begin
        for i:=1 to write do
        begin
          writestr:=writestr+IntToStr(fData[offset])+',';
          INC(offset);
        end;
        if not PokeData(fAddress,PChar(writestr)) then
        begin
          raise Exception.Create('Poke Data failed');
          result:=false;
          fBusy:=False;
          exit;
        end;
      end
      else
      begin
        for i:=1 to write do
        begin
          writestr:=writestr+IntToStr(fData[offset])+#9;
          INC(offset);
        end;
        if not PokeData(fAddress+',L'+IntToStr(write),PChar(writestr)) then
        begin
          raise Exception.Create('Poke Data failed');
          result:=false;
          fBusy:=False;
          exit;
        end;
      end;
    end;
  end;
  fBusy:=False;
end;

procedure TMrPLC.SetDataLength(length: integer);
begin
  try
    if High(fData) > length then
    begin
      //truncate
      //fData:=Copy(fData,1,length);
    end
    else
    begin
      fData:=nil;
      SetLength(fData,length);
    end;
    fDataLength:=length;
  except
    on e:exception do
    begin
      raise Exception.Create('Set Data Length error: '+e.message);
    end;
  end;
end;

function TMrPLC.GetData (index : integer) : integer;
begin
	result := FData [index];
end;

procedure	TMrPLC.SetData (index : integer; value : integer);
begin
	FData [index] := value;
end;

procedure TMrPLC.SetAsString( data: string);
var
   PData: array[0..254] of Char;
begin
  if fReady then
  begin
    if not PokeData(fAddress,StrPCopy(PData, data)) then
      if not PokeData(fAddress,StrPCopy(PData, data)) then
        raise Exception.Create('Poke Data failed');
  end;
end;

function TMrPLC.GetAsString: string;
begin
  if fReady then
  begin
    fPData := RequestData(fAddress);
    result := IntToStr(TrimToInt( string(fPData) ));
    StrDispose(fPData);
  end
  else
    result := '';
end;

procedure TMrPLC.SetAsInteger( data: integer);
var
	PData: array[0..254] of Char;
begin
  fBusy:=True;
  if fReady then
  begin
    //try twice in case of spurious dde errors
    try
      if not PokeData(fAddress,StrPCopy(PData, IntToStr(data))) then
        if not PokeData(fAddress,StrPCopy(PData, IntToStr(data))) then
          raise Exception.Create('Poke Data failed');
    except
      raise Exception.Create('Poke Data failed');
    end;
  end;
  fBusy:=False;
end;

function TMrPLC.GetAsInteger: integer;
begin
  fBusy:=True;
  if fReady then
  begin
    try
      fPData := RequestData(fAddress);
      result := TrimToInt( string(fPData) );
      StrDispose(fPData);
    except
      raise Exception.Create('Read Data failed');
    end;
  end
  else
    result := 0;
  fBusy:=False;
end;

procedure TMrPLC.SetAsBoolean( data: Boolean);
var
	PData: array[0..254] of Char;
  i: integer;
begin
  if fReady then
  begin
    if data then
      i:=1
    else
      i:=0;

    if not PokeData(fAddress,StrPCopy(PData, IntToStr(i))) then
      if not PokeData(fAddress,StrPCopy(PData, IntToStr(i))) then
        raise Exception.Create('Poke Data failed');
  end;
end;

function TMrPLC.GetAsBoolean: Boolean;
var
	i: integer;
begin
  if fReady then
  begin
    fPData := RequestData(fAddress);
    i := TrimToInt(string(fPData));
    StrDispose(fPData);
    if i > 0 then
      result := True
    else
      result := False;
  end
  else
  begin
    result := False;
  end;
end;

procedure TMrPLC.SetAddress( address: string );
begin
	fAddress:=address;
end;

function TMrPLC.GetAddress: string;
begin
	result:=fAddress;
end;

function TMrPLC.TrimToInt(data:string):integer;
var
   i,j: integer;
   s: string;
begin
	result:=0;
  j:=1;
  s:='';
  if length(data) > 0 then
  begin
  	for i:=1 to length(data) do
    begin
    	if (data[i] >= '0') and (data[i] <= '9') then
      begin
      	Insert( data[i], s, j);
        INC(j);
      end;
    end;
    if length(s) > 0 then
    begin
    	result:=StrToInt(s);
    end;
  end;
end;


end.
