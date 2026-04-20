unit ASABDHLib_TLB;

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
// File generated on 11/8/2002 1:50:57 PM from Type Library described below.

// ************************************************************************  //
// Type Lib: C:\Program Files\Automated Solutions\ASABDH\ASABDH.ocx (1)
// LIBID: {B1EB9873-8E30-11D2-BDD4-00805F9A6AD8}
// LCID: 0
// Helpfile: C:\Program Files\Automated Solutions\ASABDH\ASABDH.hlp
// HelpString: Automated Solutions A-B DH+ Control
// DepndLst: 
//   (1) v2.0 stdole, (C:\WINNT\System32\stdole2.tlb)
// Errors:
//   Hint: Member 'Function' of '_DASABDH' changed to 'Function_'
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
  ASABDHLibMajorVersion = 2;
  ASABDHLibMinorVersion = 0;

  LIBID_ASABDHLib: TGUID = '{B1EB9873-8E30-11D2-BDD4-00805F9A6AD8}';

  DIID__DASABDH: TGUID = '{B1EB9876-8E30-11D2-BDD4-00805F9A6AD8}';
  DIID__DASABDHEvents: TGUID = '{B1EB9877-8E30-11D2-BDD4-00805F9A6AD8}';
  CLASS_ASABDH: TGUID = '{B1EB9878-8E30-11D2-BDD4-00805F9A6AD8}';

// *********************************************************************//
// Declaration of Enumerations defined in Type Library                    
// *********************************************************************//
// Constants for enum enumFunction
type
  enumFunction = TOleEnum;
const
  PLC5ReadWord = $00000000;
  PLC5WriteWord = $00000001;
  PLC5WriteBit = $00000002;
  SLC500ReadWord = $00000010;
  SLC500WriteWord = $00000011;
  SLC500WriteBit = $00000012;
  Echo = $00000100;
  ActiveNodes = $00000101;

type

// *********************************************************************//
// Forward declaration of types defined in TypeLibrary                    
// *********************************************************************//
  _DASABDH = dispinterface;
  _DASABDHEvents = dispinterface;

// *********************************************************************//
// Declaration of CoClasses defined in Type Library                       
// (NOTE: Here we map each CoClass to its Default Interface)              
// *********************************************************************//
  ASABDH = _DASABDH;


// *********************************************************************//
// DispIntf:  _DASABDH
// Flags:     (4112) Hidden Dispatchable
// GUID:      {B1EB9876-8E30-11D2-BDD4-00805F9A6AD8}
// *********************************************************************//
  _DASABDH = dispinterface
    ['{B1EB9876-8E30-11D2-BDD4-00805F9A6AD8}']
    procedure AboutBox; dispid -552;
    procedure Refresh; dispid -550;
    property SlaveDataWord[nIndex: Smallint]: Smallint readonly dispid 25;
    property DataLong[nIndex: Smallint]: Integer dispid 24;
    property DataFloat[nIndex: Smallint]: Single dispid 23;
    property DataWord[nIndex: Smallint]: Smallint dispid 22;
    property DataByte[nIndex: Smallint]: Smallint dispid 21;
    property DataBit[nIndex: Smallint]: WordBool dispid 20;
    property Result: Smallint dispid 12;
    property SlaveMemStart: WideString dispid 15;
    property SlaveEnabled: WordBool dispid 13;
    property CommSettings: WideString dispid 4;
    property Busy: WordBool dispid 3;
    property NodeAddress: WideString dispid 11;
    property MemStart: WideString dispid 10;
    property Function_: enumFunction dispid 8;
    property SlaveMemQty: Smallint dispid 14;
    property MemQty: Smallint dispid 9;
    property TimeoutConnect: Smallint dispid 16;
    property Enabled: WordBool dispid -514;
    property AutoPollInterval: Integer dispid 19;
    property TimeoutTrans: Smallint dispid 17;
    property AutoPollEnabled: WordBool dispid 18;
    property AdapterPrefix: WideString dispid 2;
    property Adapter: Smallint dispid 1;
    property DataMode: Smallint dispid 6;
    property DataString: WideString dispid 5;
    property ErrorChecking: Smallint dispid 7;
  end;

// *********************************************************************//
// DispIntf:  _DASABDHEvents
// Flags:     (4096) Dispatchable
// GUID:      {B1EB9877-8E30-11D2-BDD4-00805F9A6AD8}
// *********************************************************************//
  _DASABDHEvents = dispinterface
    ['{B1EB9877-8E30-11D2-BDD4-00805F9A6AD8}']
    procedure Complete(nResult: Smallint); dispid 1;
    procedure UnsolicitedMessage(const szSenderNodeAddress: WideString); dispid 2;
  end;


// *********************************************************************//
// OLE Control Proxy class declaration
// Control Name     : TASABDH
// Help String      : ASABDH Control
// Default Interface: _DASABDH
// Def. Intf. DISP? : Yes
// Event   Interface: _DASABDHEvents
// TypeFlags        : (38) CanCreate Licensed Control
// *********************************************************************//
  TASABDHComplete = procedure(ASender: TObject; nResult: Smallint) of object;
  TASABDHUnsolicitedMessage = procedure(ASender: TObject; const szSenderNodeAddress: WideString) of object;

  TASABDH = class(TOleControl)
  private
    FOnComplete: TASABDHComplete;
    FOnUnsolicitedMessage: TASABDHUnsolicitedMessage;
    FIntf: _DASABDH;
    function  GetControlInterface: _DASABDH;
  protected
    procedure CreateControl;
    procedure InitControlData; override;
    function Get_SlaveDataWord(nIndex: Smallint): Smallint;
    procedure Set_DataLong(nIndex: Smallint; Param2: Integer);
    function Get_DataLong(nIndex: Smallint): Integer;
    procedure Set_DataFloat(nIndex: Smallint; Param2: Single);
    function Get_DataFloat(nIndex: Smallint): Single;
    procedure Set_DataWord(nIndex: Smallint; Param2: Smallint);
    function Get_DataWord(nIndex: Smallint): Smallint;
    procedure Set_DataByte(nIndex: Smallint; Param2: Smallint);
    function Get_DataByte(nIndex: Smallint): Smallint;
    procedure Set_DataBit(nIndex: Smallint; Param2: WordBool);
    function Get_DataBit(nIndex: Smallint): WordBool;
  public
    procedure AboutBox;
    procedure Refresh;
    property  ControlInterface: _DASABDH read GetControlInterface;
    property  DefaultInterface: _DASABDH read GetControlInterface;
    property SlaveDataWord[nIndex: Smallint]: Smallint read Get_SlaveDataWord;
    property DataLong[nIndex: Smallint]: Integer read Get_DataLong write Set_DataLong;
    property DataFloat[nIndex: Smallint]: Single read Get_DataFloat write Set_DataFloat;
    property DataWord[nIndex: Smallint]: Smallint read Get_DataWord write Set_DataWord;
    property DataByte[nIndex: Smallint]: Smallint read Get_DataByte write Set_DataByte;
    property DataBit[nIndex: Smallint]: WordBool read Get_DataBit write Set_DataBit;
  published
    property Anchors;
    property Result: Smallint index 12 read GetSmallintProp write SetSmallintProp stored False;
    property SlaveMemStart: WideString index 15 read GetWideStringProp write SetWideStringProp stored False;
    property SlaveEnabled: WordBool index 13 read GetWordBoolProp write SetWordBoolProp stored False;
    property CommSettings: WideString index 4 read GetWideStringProp write SetWideStringProp stored False;
    property Busy: WordBool index 3 read GetWordBoolProp write SetWordBoolProp stored False;
    property NodeAddress: WideString index 11 read GetWideStringProp write SetWideStringProp stored False;
    property MemStart: WideString index 10 read GetWideStringProp write SetWideStringProp stored False;
    property Function_: TOleEnum index 8 read GetTOleEnumProp write SetTOleEnumProp stored False;
    property SlaveMemQty: Smallint index 14 read GetSmallintProp write SetSmallintProp stored False;
    property MemQty: Smallint index 9 read GetSmallintProp write SetSmallintProp stored False;
    property TimeoutConnect: Smallint index 16 read GetSmallintProp write SetSmallintProp stored False;
    property Enabled: WordBool index -514 read GetWordBoolProp write SetWordBoolProp stored False;
    property AutoPollInterval: Integer index 19 read GetIntegerProp write SetIntegerProp stored False;
    property TimeoutTrans: Smallint index 17 read GetSmallintProp write SetSmallintProp stored False;
    property AutoPollEnabled: WordBool index 18 read GetWordBoolProp write SetWordBoolProp stored False;
    property AdapterPrefix: WideString index 2 read GetWideStringProp write SetWideStringProp stored False;
    property Adapter: Smallint index 1 read GetSmallintProp write SetSmallintProp stored False;
    property DataMode: Smallint index 6 read GetSmallintProp write SetSmallintProp stored False;
    property DataString: WideString index 5 read GetWideStringProp write SetWideStringProp stored False;
    property ErrorChecking: Smallint index 7 read GetSmallintProp write SetSmallintProp stored False;
    property OnComplete: TASABDHComplete read FOnComplete write FOnComplete;
    property OnUnsolicitedMessage: TASABDHUnsolicitedMessage read FOnUnsolicitedMessage write FOnUnsolicitedMessage;
  end;

procedure Register;

resourcestring
  dtlServerPage = 'ActiveX';

  dtlOcxPage = 'ActiveX';

implementation

uses ComObj;

procedure TASABDH.InitControlData;
const
  CEventDispIDs: array [0..1] of DWORD = (
    $00000001, $00000002);
  CLicenseKey: array[0..45] of Word = ( $0043, $006F, $0070, $0079, $0072, $0069, $0067, $0068, $0074, $0020, $0028
    , $0063, $0029, $0020, $0031, $0039, $0039, $0039, $0020, $0041, $0075
    , $0074, $006F, $006D, $0061, $0074, $0065, $0064, $0020, $0053, $006F
    , $006C, $0075, $0074, $0069, $006F, $006E, $0073, $002C, $0020, $0049
    , $006E, $0063, $002E, $0020, $0000);
  CControlData: TControlData2 = (
    ClassID: '{B1EB9878-8E30-11D2-BDD4-00805F9A6AD8}';
    EventIID: '{B1EB9877-8E30-11D2-BDD4-00805F9A6AD8}';
    EventCount: 2;
    EventDispIDs: @CEventDispIDs;
    LicenseKey: @CLicenseKey;
    Flags: $00000008;
    Version: 401);
begin
  ControlData := @CControlData;
  TControlData2(CControlData).FirstEventOfs := Cardinal(@@FOnComplete) - Cardinal(Self);
end;

procedure TASABDH.CreateControl;

  procedure DoCreate;
  begin
    FIntf := IUnknown(OleObject) as _DASABDH;
  end;

begin
  if FIntf = nil then DoCreate;
end;

function TASABDH.GetControlInterface: _DASABDH;
begin
  CreateControl;
  Result := FIntf;
end;

function TASABDH.Get_SlaveDataWord(nIndex: Smallint): Smallint;
begin
    Result := DefaultInterface.SlaveDataWord[nIndex];
end;

procedure TASABDH.Set_DataLong(nIndex: Smallint; Param2: Integer);
begin
  DefaultInterface.DataLong[nIndex] := Param2;
end;

function TASABDH.Get_DataLong(nIndex: Smallint): Integer;
begin
    Result := DefaultInterface.DataLong[nIndex];
end;

procedure TASABDH.Set_DataFloat(nIndex: Smallint; Param2: Single);
begin
  DefaultInterface.DataFloat[nIndex] := Param2;
end;

function TASABDH.Get_DataFloat(nIndex: Smallint): Single;
begin
    Result := DefaultInterface.DataFloat[nIndex];
end;

procedure TASABDH.Set_DataWord(nIndex: Smallint; Param2: Smallint);
begin
  DefaultInterface.DataWord[nIndex] := Param2;
end;

function TASABDH.Get_DataWord(nIndex: Smallint): Smallint;
begin
    Result := DefaultInterface.DataWord[nIndex];
end;

procedure TASABDH.Set_DataByte(nIndex: Smallint; Param2: Smallint);
begin
  DefaultInterface.DataByte[nIndex] := Param2;
end;

function TASABDH.Get_DataByte(nIndex: Smallint): Smallint;
begin
    Result := DefaultInterface.DataByte[nIndex];
end;

procedure TASABDH.Set_DataBit(nIndex: Smallint; Param2: WordBool);
begin
  DefaultInterface.DataBit[nIndex] := Param2;
end;

function TASABDH.Get_DataBit(nIndex: Smallint): WordBool;
begin
    Result := DefaultInterface.DataBit[nIndex];
end;

procedure TASABDH.AboutBox;
begin
  DefaultInterface.AboutBox;
end;

procedure TASABDH.Refresh;
begin
  DefaultInterface.Refresh;
end;

procedure Register;
begin
  RegisterComponents('NUMMI PLC Tools', [TASABDH]);
end;

end.
