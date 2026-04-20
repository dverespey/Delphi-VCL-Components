unit MrASABDH;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  OleCtrls, ASABDHLib_TLB;

type
  TMrASABDH = class(TASABDH)
  private
    { Private declarations }
  protected
    { Protected declarations }
    fAddress: string;
    fDataLength: integer;
    procedure SetAsString(strdata: string); virtual;
    procedure SetAsInteger(intdata: integer); virtual;
    procedure SetAsBoolean(booldata: Boolean); virtual;
    function GetAsString: string; virtual;
    function GetAsInteger: integer; virtual;
    function GetAsBoolean: Boolean; virtual;
    procedure SetAddress(address: string); virtual;
    function GetAddress: string; virtual;
    procedure SetDataLength(length: integer); virtual;
    function	GetData  (index : integer) : integer; virtual;
    procedure	SetData  (index : integer; value : integer); virtual;
    procedure ClearDataBit;
  public
    fData: array of integer;

    { Public declarations }
    function Read: boolean; virtual;
    function Write: boolean; virtual;
    destructor Destroy; override;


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

    property Address: string
    read GetAddress
    write SetAddress;

  published
    { Published declarations }
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('NUMMI PLC Tools', [TMrASABDH]);
end;

destructor TMrASABDH.Destroy;
begin
  fData:=nil;
	inherited destroy;
end;

procedure TMrASABDH.ClearDataBit;
var
  i:integer;
begin
  for i:=0 to 15 do
  begin
    DataBit[i]:=FALSE;
  end;
end;

procedure TMrASABDH.SetDataLength(length: integer);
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

function TMrASABDH.GetData (index : integer) : integer;
begin
	result := FData [index];
end;

procedure	TMrASABDH.SetData (index : integer; value : integer);
begin
	FData [index] := value;
end;

procedure TMrASABDH.SetAddress( address: string );
begin
	fAddress:=address;
end;

function TMrASABDH.GetAddress: string;
begin
	result:=fAddress;
end;

procedure TMrASABDH.SetAsString( strdata: string);
var
   i: integer;
begin
  try
    Function_:=1;
    MemStart:=fAddress;
    MemQty:=length(strdata);
    DataString:=strdata;
    Timeouttrans:=1000;
    Refresh;
    while Busy do
      application.processmessages;
  except
    on e:exception do
    begin
      raise Exception.Create(e.message);
      exit;
    end;
  end;
  if Self.Result <> 0 then
  begin
    raise Exception.Create('Error in SetAsString addr:'+fAddress+', data:'+strdata+', err:'+IntToStr(Self.Result));
    exit;
  end;
end;

function TMrASABDH.GetAsString: string;
begin
  try
    Function_:=0;
    MemStart:=fAddress;
    MemQty:=82;
    Timeouttrans:=1000;
    Refresh;
    while Busy do
      application.processmessages;
  except
    on e:exception do
    begin
      raise Exception.Create(e.message);
      result:='';
      exit;
    end;
  end;
  if Self.Result <> 0 then
  begin
    raise Exception.Create('Error in GetAsString addr:'+fAddress+', err:'+IntToStr(Self.Result));
    result:='';
    exit;
  end;
  result:=DataString;
end;

procedure TMrASABDH.SetAsInteger( intdata: integer);
begin
  try
    Function_:=1;
    if pos('/',fAddress) > 0 then
    begin
      ClearDataBit;
      MemStart:=copy(fAddress,1,pos('/',fAddress)-1);
      if intdata > 0 then
        DataBit[StrToInt(Copy(fAddress,pos('/',fAddress)+1,length(fAddress)-pos('/',fAddress)))]:=TRUE
      else
        DataBit[StrToInt(Copy(fAddress,pos('/',fAddress)+1,length(fAddress)-pos('/',fAddress)))]:=FALSE;
    end
    else
    begin
      MemStart:=fAddress;
      DataWord[0]:=intdata;
    end;
    MemQty:=1;
    Timeouttrans:=1000;
    Refresh;
    while Busy do
      application.processmessages;
  except
    on e:exception do
    begin
      raise Exception.Create(e.message);
      exit;
    end;
  end;

  if Result <> 0 then
  begin
    raise Exception.Create('Error in SetAsInteger addr:'+fAddress+', data:'+IntToStr(intdata)+', err:'+IntToStr(Self.Result));
    exit;
  end;
end;

function TMrASABDH.GetAsInteger: integer;
begin
  try
    Function_:=0;
    if pos('/',fAddress) > 0 then
    begin
      MemStart:=copy(fAddress,1,pos('/',fAddress)-1);
    end
    else
    begin
      MemStart:=fAddress;
    end;
    MemQty:=1;
    Timeouttrans:=1000;
    Refresh;
    while Busy do
      application.processmessages;
  except
    on e:exception do
    begin
      raise Exception.Create(e.message);
      result:=0;
      exit;
    end;
  end;
  if self.Result <> 0 then
  begin
    raise Exception.Create('Error in GetAsInteger addr:'+fAddress+', err:'+IntToStr(Self.Result));
    result:=0;
    exit;
  end;

  if pos('/',fAddress) > 0 then
  begin
    if DataBit[StrToInt(copy(fAddress,pos('/',fAddress)+1,length(fAddress)-pos('/',fAddress)))] then
      result:=1
    else
      result:=0;
  end
  else
  begin
    result:=DataWord[0];
  end;
end;

procedure TMrASABDH.SetAsBoolean( booldata: Boolean);
begin
  try
    Function_:=1;
    if pos('/',fAddress) > 0 then
    begin
      ClearDataBit;
      MemStart:=copy(fAddress,1,pos('/',fAddress)-1);
      if booldata then
        DataBit[StrToInt(Copy(fAddress,pos('/',fAddress)+1,length(fAddress)-pos('/',fAddress)))]:=TRUE
      else
        DataBit[StrToInt(Copy(fAddress,pos('/',fAddress)+1,length(fAddress)-pos('/',fAddress)))]:=FALSE;
    end
    else
    begin
      MemStart:=fAddress;
      if booldata then
        DataWord[0]:=1
      else
        DataWord[0]:=0;
    end;
    MemQty:=1;
    Timeouttrans:=1000;
    Refresh;
    while Busy do
      application.processmessages;
  except
    on e:exception do
    begin
      raise Exception.Create(e.message);
      exit;
    end;
  end;

  if self.Result <> 0 then
  begin
    raise Exception.Create('Error in SetAsBoolean addr:'+fAddress+', data:'+IntToStr(integer(booldata))+', err:'+IntToStr(Self.Result));
    exit;
  end;
end;

function TMrASABDH.GetAsBoolean: Boolean;
begin
  try
    Function_:=0;
    if pos('/',fAddress) > 0 then
    begin
      MemStart:=copy(fAddress,1,pos('/',fAddress)-1);
    end
    else
    begin
      MemStart:=fAddress;
    end;
    MemQty:=1;
    Timeouttrans:=1000;
    Refresh;
    while Busy do
      application.processmessages;
  except
    on e:exception do
    begin
      raise Exception.Create(e.message);
      result:=FALSE;
      exit;
    end;
  end;
  if Self.Result <> 0 then
  begin
    raise Exception.Create('Error in GetAsBoolean addr:'+fAddress+', err:'+IntToStr(Self.Result));
    result:=FALSE;
    exit;
  end;

  if pos('/',fAddress) > 0 then
  begin
    result:=DataBit[StrToInt(copy(fAddress,pos('/',fAddress)+1,length(fAddress)-pos('/',fAddress)))];
  end
  else
  begin
    if DataWord[0] = 0 then
      result:=false
    else
      result:=true;
  end;
end;


function TMrASABDH.Read: boolean;
var
	readlength, read, offset, intfileoffset,i: integer;
  typefile, fileoffset: string;
begin
  result:=true;
  //exit; //debug
  if fDataLength > 0 then
  begin
    // get length this time
    offset:=pos(':',fAddress);
    typefile:=copy(fAddress,1,offset);
    fileoffset:=copy(fAddress,offset+1,length(faddress)-offset);

    offset:=0;
    readlength:=fDataLength;

    while readlength > 0 do
    begin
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
      //read
      try
        Function_:=0;
        MemStart:=typefile+fileoffset;
        MemQty:=read;
        Timeouttrans:=1000;
        Refresh;
        while Busy do
          application.processmessages;

      except
        on e:exception do
        begin
          raise Exception.Create(e.message);
          result:=False;
          exit;
        end;
      end;
      if Self.Result = 0 then
      begin
        for i:=0 to read-1 do
        begin
          fData [offset] :=DataWord[i];
          INC(offset);
        end;
      end
      else
      begin
        raise Exception.Create('Error in read (addr: '+typefile+fileoffset+', length: '+IntToStr(read)+', err: '+IntToStr(Self.Result)+')');
        result:=false;
        exit;
      end;

      intfileoffset:=StrToInt(fileoffset);
      intfileoffset:=intfileoffset+100;
      fileoffset:=IntToStr(intfileoffset);
    end;
  end;
end;

function TMrASABDH.Write: boolean;
var
	intfileoffset: integer;
	writelength,write,i,offset: integer;
  writestr: string;
  typefile, fileoffset: string;
begin
	result:=true;
  // get length this time
  //exit;//debug
  offset:=pos(':',fAddress);
  typefile:=copy(fAddress,1,offset);
  fileoffset:=copy(fAddress,offset+1,length(faddress)-offset);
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
      for i:=0 to write-1 do
      begin
        DataWord[i]:=fData[offset];
        INC(offset);
      end;
      try
        Function_:=1;
        MemStart:=typefile+fileoffset;
        MemQty:=write;
        Timeouttrans:=1000;
        Refresh;
        while Busy do
          application.processmessages;
      except
        on e:exception do
        begin
          raise Exception.Create(e.message);
          result:=False;
          exit;
        end;
      end;

      if Self.Result <> 0 then
      begin
        raise Exception.Create('Error in write addr:'+fAddress+', err:'+IntToStr(Self.Result));
        result:=FALSE;
        exit;
      end;

      intfileoffset:=StrToInt(fileoffset);
      intfileoffset:=intfileoffset+100;
      fileoffset:=IntToStr(intfileoffset);
    end;
  end;
end;

end.
