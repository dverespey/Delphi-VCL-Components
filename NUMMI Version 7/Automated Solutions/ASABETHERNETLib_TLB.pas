unit ASABETHERNETLib_TLB;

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
// File generated on 11/8/2002 1:51:08 PM from Type Library described below.

// ************************************************************************  //
// Type Lib: C:\Program Files\Automated Solutions\ASABETHERNET\ASABEthernet.ocx (1)
// LIBID: {2BBA1904-7086-11D1-A6AE-444553540000}
// LCID: 0
// Helpfile: C:\Program Files\Automated Solutions\ASABETHERNET\ASABEthernet.hlp
// HelpString: Automated Solutions A-B Ethernet Control
// DepndLst: 
//   (1) v2.0 stdole, (C:\WINNT\System32\stdole2.tlb)
// Errors:
//   Hint: Member 'Function' of '_DASABEthernet' changed to 'Function_'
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
  ASABETHERNETLibMajorVersion = 1;
  ASABETHERNETLibMinorVersion = 0;

  LIBID_ASABETHERNETLib: TGUID = '{2BBA1904-7086-11D1-A6AE-444553540000}';

  DIID__DASABEthernet: TGUID = '{2BBA1905-7086-11D1-A6AE-444553540000}';
  DIID__DASABEthernetEvents: TGUID = '{2BBA1906-7086-11D1-A6AE-444553540000}';
  CLASS_ASABEthernet: TGUID = '{2BBA1907-7086-11D1-A6AE-444553540000}';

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
  SLC500ReadWord = $00000003;
  SLC500WriteWord = $00000004;
  SLC500WriteBit = $00000005;

type

// *********************************************************************//
// Forward declaration of types defined in TypeLibrary                    
// *********************************************************************//
  _DASABEthernet = dispinterface;
  _DASABEthernetEvents = dispinterface;

// *********************************************************************//
// Declaration of CoClasses defined in Type Library                       
// (NOTE: Here we map each CoClass to its Default Interface)              
// *********************************************************************//
  ASABEthernet = _DASABEthernet;


// *********************************************************************//
// DispIntf:  _DASABEthernet
// Flags:     (4112) Hidden Dispatchable
// GUID:      {2BBA1905-7086-11D1-A6AE-444553540000}
// *********************************************************************//
  _DASABEthernet = dispinterface
    ['{2BBA1905-7086-11D1-A6AE-444553540000}']
    function GetDataLong(nIndex: Smallint): Integer; dispid 16;
    procedure SetDataLong(nIndex: Smallint; lNewValue: Integer); dispid 17;
    procedure AboutBox; dispid -552;
    procedure SetDataByte(nIndex: Smallint; nNewValue: Smallint); dispid 19;
    function GetDataByte(nIndex: Smallint): Smallint; dispid 18;
    property DataFloat[index: Smallint]: Single dispid 23;
    property Data[index: Smallint]: Smallint dispid 22;
    procedure SetDataFloat(nIndex: Smallint; fNewValue: Single); dispid 15;
    function GetDataWord(nIndex: Smallint): Smallint; dispid 12;
    procedure SetDataWord(nIndex: Smallint; nNewValue: Smallint); dispid 13;
    function GetDataFloat(nIndex: Smallint): Single; dispid 14;
    procedure Refresh; dispid -550;
    function GetDataStruct(lpDest: Integer; nBytes: Smallint): WordBool; dispid 20;
    function SetDataStruct(lpSource: Integer; nBytes: Smallint): WordBool; dispid 21;
    function GetDataBit(nIndex: Smallint): WordBool; dispid 10;
    procedure SetDataBit(nIndex: Smallint; bNewValue: WordBool); dispid 11;
    property Function_: Smallint dispid 9;
    property IPAddress: WideString dispid 8;
    property TimeoutReply: Smallint dispid 4;
    property TimeoutConnect: Smallint dispid 3;
    property Busy: WordBool dispid 7;
    property DataString: WideString dispid 6;
    property Enabled: WordBool dispid -514;
    property Result: Smallint dispid 5;
    property FileSpec: WideString dispid 2;
    property WordQty: Smallint dispid 1;
  end;

// *********************************************************************//
// DispIntf:  _DASABEthernetEvents
// Flags:     (4096) Dispatchable
// GUID:      {2BBA1906-7086-11D1-A6AE-444553540000}
// *********************************************************************//
  _DASABEthernetEvents = dispinterface
    ['{2BBA1906-7086-11D1-A6AE-444553540000}']
    procedure Complete(Result: Smallint); dispid 1;
  end;


// *********************************************************************//
// OLE Control Proxy class declaration
// Control Name     : TASABEthernet
// Help String      : ASABEthernet Control
// Default Interface: _DASABEthernet
// Def. Intf. DISP? : Yes
// Event   Interface: _DASABEthernetEvents
// TypeFlags        : (38) CanCreate Licensed Control
// *********************************************************************//
  TASABEthernetComplete = procedure(ASender: TObject; Result: Smallint) of object;

  TASABEthernet = class(TOleControl)
  private
    FOnComplete: TASABEthernetComplete;
    FIntf: _DASABEthernet;
    function  GetControlInterface: _DASABEthernet;
  protected
    procedure CreateControl;
    procedure InitControlData; override;
    procedure Set_DataFloat(index: Smallint; Param2: Single);
    function Get_DataFloat(index: Smallint): Single;
    procedure Set_Data(index: Smallint; Param2: Smallint);
    function Get_Data(index: Smallint): Smallint;
  public
    function GetDataLong(nIndex: Smallint): Integer;
    procedure SetDataLong(nIndex: Smallint; lNewValue: Integer);
    procedure AboutBox;
    procedure SetDataByte(nIndex: Smallint; nNewValue: Smallint);
    function GetDataByte(nIndex: Smallint): Smallint;
    procedure SetDataFloat(nIndex: Smallint; fNewValue: Single);
    function GetDataWord(nIndex: Smallint): Smallint;
    procedure SetDataWord(nIndex: Smallint; nNewValue: Smallint);
    function GetDataFloat(nIndex: Smallint): Single;
    procedure Refresh;
    function GetDataStruct(lpDest: Integer; nBytes: Smallint): WordBool;
    function SetDataStruct(lpSource: Integer; nBytes: Smallint): WordBool;
    function GetDataBit(nIndex: Smallint): WordBool;
    procedure SetDataBit(nIndex: Smallint; bNewValue: WordBool);
    property  ControlInterface: _DASABEthernet read GetControlInterface;
    property  DefaultInterface: _DASABEthernet read GetControlInterface;
    property DataFloat[index: Smallint]: Single read Get_DataFloat write Set_DataFloat;
    property Data[index: Smallint]: Smallint read Get_Data write Set_Data;
  published
    property Anchors;
    property  TabStop;
    property  Align;
    property  DragCursor;
    property  DragMode;
    property  ParentShowHint;
    property  PopupMenu;
    property  ShowHint;
    property  TabOrder;
    property  Visible;
    property  OnDragDrop;
    property  OnDragOver;
    property  OnEndDrag;
    property  OnEnter;
    property  OnExit;
    property  OnStartDrag;
    property Function_: Smallint index 9 read GetSmallintProp write SetSmallintProp stored False;
    property IPAddress: WideString index 8 read GetWideStringProp write SetWideStringProp stored False;
    property TimeoutReply: Smallint index 4 read GetSmallintProp write SetSmallintProp stored False;
    property TimeoutConnect: Smallint index 3 read GetSmallintProp write SetSmallintProp stored False;
    property Busy: WordBool index 7 read GetWordBoolProp write SetWordBoolProp stored False;
    property DataString: WideString index 6 read GetWideStringProp write SetWideStringProp stored False;
    property Enabled: WordBool index -514 read GetWordBoolProp write SetWordBoolProp stored False;
    property Result: Smallint index 5 read GetSmallintProp write SetSmallintProp stored False;
    property FileSpec: WideString index 2 read GetWideStringProp write SetWideStringProp stored False;
    property WordQty: Smallint index 1 read GetSmallintProp write SetSmallintProp stored False;
    property OnComplete: TASABEthernetComplete read FOnComplete write FOnComplete;
  end;

procedure Register;

resourcestring
  dtlServerPage = 'ActiveX';

  dtlOcxPage = 'ActiveX';

implementation

uses ComObj;

procedure TASABEthernet.InitControlData;
const
  CEventDispIDs: array [0..0] of DWORD = (
    $00000001);
  CLicenseKey: array[0..52] of Word = ( $0043, $006F, $0070, $0079, $0072, $0069, $0067, $0068, $0074, $0020, $0028
    , $0063, $0029, $0020, $0031, $0039, $0039, $0038, $0020, $0041, $0075
    , $0074, $006F, $006D, $0061, $0074, $0065, $0064, $0020, $0053, $006F
    , $006C, $0075, $0074, $0069, $006F, $006E, $0073, $002C, $0020, $0049
    , $006E, $0063, $002E, $0020, $0046, $0050, $0032, $0034, $0031, $0032
    , $0021, $0000);
  CControlData: TControlData2 = (
    ClassID: '{2BBA1907-7086-11D1-A6AE-444553540000}';
    EventIID: '{2BBA1906-7086-11D1-A6AE-444553540000}';
    EventCount: 1;
    EventDispIDs: @CEventDispIDs;
    LicenseKey: @CLicenseKey;
    Flags: $00000008;
    Version: 401);
begin
  ControlData := @CControlData;
  TControlData2(CControlData).FirstEventOfs := Cardinal(@@FOnComplete) - Cardinal(Self);
end;

procedure TASABEthernet.CreateControl;

  procedure DoCreate;
  begin
    FIntf := IUnknown(OleObject) as _DASABEthernet;
  end;

begin
  if FIntf = nil then DoCreate;
end;

function TASABEthernet.GetControlInterface: _DASABEthernet;
begin
  CreateControl;
  Result := FIntf;
end;

procedure TASABEthernet.Set_DataFloat(index: Smallint; Param2: Single);
begin
  DefaultInterface.DataFloat[index] := Param2;
end;

function TASABEthernet.Get_DataFloat(index: Smallint): Single;
begin
    Result := DefaultInterface.DataFloat[index];
end;

procedure TASABEthernet.Set_Data(index: Smallint; Param2: Smallint);
begin
  DefaultInterface.Data[index] := Param2;
end;

function TASABEthernet.Get_Data(index: Smallint): Smallint;
begin
    Result := DefaultInterface.Data[index];
end;

function TASABEthernet.GetDataLong(nIndex: Smallint): Integer;
begin
  Result := DefaultInterface.GetDataLong(nIndex);
end;

procedure TASABEthernet.SetDataLong(nIndex: Smallint; lNewValue: Integer);
begin
  DefaultInterface.SetDataLong(nIndex, lNewValue);
end;

procedure TASABEthernet.AboutBox;
begin
  DefaultInterface.AboutBox;
end;

procedure TASABEthernet.SetDataByte(nIndex: Smallint; nNewValue: Smallint);
begin
  DefaultInterface.SetDataByte(nIndex, nNewValue);
end;

function TASABEthernet.GetDataByte(nIndex: Smallint): Smallint;
begin
  Result := DefaultInterface.GetDataByte(nIndex);
end;

procedure TASABEthernet.SetDataFloat(nIndex: Smallint; fNewValue: Single);
begin
  DefaultInterface.SetDataFloat(nIndex, fNewValue);
end;

function TASABEthernet.GetDataWord(nIndex: Smallint): Smallint;
begin
  Result := DefaultInterface.GetDataWord(nIndex);
end;

procedure TASABEthernet.SetDataWord(nIndex: Smallint; nNewValue: Smallint);
begin
  DefaultInterface.SetDataWord(nIndex, nNewValue);
end;

function TASABEthernet.GetDataFloat(nIndex: Smallint): Single;
begin
  Result := DefaultInterface.GetDataFloat(nIndex);
end;

procedure TASABEthernet.Refresh;
begin
  DefaultInterface.Refresh;
end;

function TASABEthernet.GetDataStruct(lpDest: Integer; nBytes: Smallint): WordBool;
begin
  Result := DefaultInterface.GetDataStruct(lpDest, nBytes);
end;

function TASABEthernet.SetDataStruct(lpSource: Integer; nBytes: Smallint): WordBool;
begin
  Result := DefaultInterface.SetDataStruct(lpSource, nBytes);
end;

function TASABEthernet.GetDataBit(nIndex: Smallint): WordBool;
begin
  Result := DefaultInterface.GetDataBit(nIndex);
end;

procedure TASABEthernet.SetDataBit(nIndex: Smallint; bNewValue: WordBool);
begin
  DefaultInterface.SetDataBit(nIndex, bNewValue);
end;

procedure Register;
begin
  RegisterComponents('NUMMI PLC Tools', [TASABEthernet]);
end;

end.
