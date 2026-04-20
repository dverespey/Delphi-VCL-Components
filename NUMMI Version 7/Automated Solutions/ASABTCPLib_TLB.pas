unit ASABTCPLib_TLB;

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

// PASTLWTR : $Revision:   1.130.1.0.1.0.1.6  $
// File generated on 3/11/2004 1:25:05 PM from Type Library described below.

// ************************************************************************  //
// Type Lib: C:\Program Files\Automated Solutions\Asabtcp\asabtcp.OCX (1)
// LIBID: {8657A305-CA03-11D4-80DA-0050DA2CCA1A}
// LCID: 0
// Helpfile: C:\Program Files\Automated Solutions\Asabtcp\Asabtcp.hlp
// DepndLst: 
//   (1) v2.0 stdole, (C:\WINNT\system32\stdole2.tlb)
//   (2) v4.0 StdVCL, (C:\WINNT\System32\stdvcl40.dll)
// Errors:
//   Hint: Member 'Function' of '_DAsabtcp' changed to 'Function_'
// ************************************************************************ //
// *************************************************************************//
// NOTE:                                                                      
// Items guarded by $IFDEF_LIVE_SERVER_AT_DESIGN_TIME are used by properties  
// which return objects that may need to be explicitly created via a function 
// call prior to any access via the property. These items have been disabled  
// in order to prevent accidental use from within the object inspector. You   
// may enable them by defining LIVE_SERVER_AT_DESIGN_TIME or by selectively   
// removing them from the $IFDEF blocks. However, such items must still be    
// programmatically created via a method of the appropriate CoClass before    
// they can be used.                                                          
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
  ASABTCPLibMajorVersion = 2;
  ASABTCPLibMinorVersion = 3;

  LIBID_ASABTCPLib: TGUID = '{8657A305-CA03-11D4-80DA-0050DA2CCA1A}';

  DIID__DAsabtcp: TGUID = '{8657A306-CA03-11D4-80DA-0050DA2CCA1A}';
  DIID__DAsabtcpEvents: TGUID = '{8657A307-CA03-11D4-80DA-0050DA2CCA1A}';
  CLASS_Asabtcp: TGUID = '{8657A308-CA03-11D4-80DA-0050DA2CCA1A}';

// *********************************************************************//
// Declaration of Enumerations defined in Type Library                    
// *********************************************************************//
// Constants for enum enumFunction
type
  enumFunction = TOleEnum;
const
  FUNC_AB_PLC5_READ_WORD = $00000000;
  FUNC_AB_PLC5_WRITE_WORD = $00000001;
  FUNC_AB_PLC5_WRITE_BIT = $00000002;
  FUNC_AB_PLC5_READ_FORCES = $00000003;
  FUNC_AB_SLC500_READ_WORD = $00000010;
  FUNC_AB_SLC500_WRITE_WORD = $00000011;
  FUNC_AB_SLC500_WRITE_BIT = $00000012;
  FUNC_AB_SLC500_READ_FORCES = $00000013;
  FUNC_AB_LOGIX_READ_ELEMENT = $00000020;
  FUNC_AB_LOGIX_WRITE_ELEMENT = $00000021;
  FUNC_AB_LOGIX_WRITE_BIT = $00000022;
  FUNC_AB_PCCC_ECHO = $00000100;

type

// *********************************************************************//
// Forward declaration of types defined in TypeLibrary                    
// *********************************************************************//
  _DAsabtcp = dispinterface;
  _DAsabtcpEvents = dispinterface;

// *********************************************************************//
// Declaration of CoClasses defined in Type Library                       
// (NOTE: Here we map each CoClass to its Default Interface)              
// *********************************************************************//
  Asabtcp = _DAsabtcp;


// *********************************************************************//
// DispIntf:  _DAsabtcp
// Flags:     (4112) Hidden Dispatchable
// GUID:      {8657A306-CA03-11D4-80DA-0050DA2CCA1A}
// *********************************************************************//
  _DAsabtcp = dispinterface
    ['{8657A306-CA03-11D4-80DA-0050DA2CCA1A}']
    property Adapter: Smallint dispid 1;
    property AdapterPrefix: WideString dispid 2;
    property AutoPollEnabled: WordBool dispid 3;
    property AutoPollInterval: Integer dispid 4;
    property DataMode: Smallint dispid 5;
    property ErrorChecking: Smallint dispid 6;
    property Function_: enumFunction dispid 7;
    property MemQty: Smallint dispid 8;
    property MemStart: WideString dispid 9;
    property NodeAddress: WideString dispid 10;
    property TimeoutConnect: Smallint dispid 11;
    property TimeoutTrans: Smallint dispid 12;
    property CommSettings: WideString dispid 13;
    property Result: Smallint dispid 14;
    property Busy: WordBool dispid 15;
    property DataString: WideString dispid 16;
    property AddressType: Smallint dispid 17;
    property SlaveMemStart: WideString dispid 18;
    property SlaveEnabled: WordBool dispid 19;
    property SlaveMemQty: Smallint dispid 20;
    property MemType: WideString dispid 21;
    property ResultString: WideString dispid 42;
    property DataWord[nIndex: Smallint]: Smallint dispid 35;
    property DataFloat[nIndex: Smallint]: Single dispid 36;
    property DataLong[nIndex: Smallint]: Integer dispid 37;
    property SlaveDataWord[nIndex: Smallint]: Smallint readonly dispid 38;
    procedure Disconnect; dispid 22;
    property DataBit[nIndex: Smallint]: WordBool dispid 39;
    property DataByte[nIndex: Smallint]: Smallint dispid 40;
    property SlaveDataLong[nIndex: Smallint]: Integer readonly dispid 43;
    property SlaveDataFloat[nIndex: Smallint]: Single readonly dispid 44;
    procedure Refresh2; dispid 41;
    procedure Refresh; dispid -550;
    function GetDataBitM(nIndex: Smallint): WordBool; dispid 23;
    function GetDataByteM(nIndex: Smallint): Smallint; dispid 24;
    function GetDataFloatM(nIndex: Smallint): Single; dispid 25;
    function GetDataLongM(nIndex: Smallint): Integer; dispid 26;
    function GetDataWordM(nIndex: Smallint): Smallint; dispid 27;
    procedure SetDataBitM(nIndex: Smallint; bNewValue: WordBool); dispid 28;
    procedure SetDataByteM(nIndex: Smallint; nNewValue: Smallint); dispid 29;
    procedure SetDataWordM(nIndex: Smallint; nNewValue: Smallint); dispid 30;
    procedure SetDataFloatM(nIndex: Smallint; fNewValue: Single); dispid 31;
    procedure SetDataLongM(nIndex: Smallint; lNewValue: Integer); dispid 32;
    function GetDataPtrM(nIndex: Smallint; lVarPtr: Integer; nVarSize: Smallint; nElements: Smallint): WordBool; dispid 33;
    function SetDataPtrM(nIndex: Smallint; lVarPtr: Integer; nVarSize: Smallint; nElements: Smallint): WordBool; dispid 34;
    procedure AboutBox; dispid -552;
  end;

// *********************************************************************//
// DispIntf:  _DAsabtcpEvents
// Flags:     (4096) Dispatchable
// GUID:      {8657A307-CA03-11D4-80DA-0050DA2CCA1A}
// *********************************************************************//
  _DAsabtcpEvents = dispinterface
    ['{8657A307-CA03-11D4-80DA-0050DA2CCA1A}']
    procedure Complete(nResult: Smallint); dispid 1;
    procedure UnsolicitedMessage(const szSenderNodeAddress: WideString; 
                                 const szSlaveAddress: WideString; nSlaveMemQty: Smallint); dispid 2;
  end;


// *********************************************************************//
// OLE Control Proxy class declaration
// Control Name     : TAsabtcp
// Help String      : Asabtcp Control
// Default Interface: _DAsabtcp
// Def. Intf. DISP? : Yes
// Event   Interface: _DAsabtcpEvents
// TypeFlags        : (38) CanCreate Licensed Control
// *********************************************************************//
  TAsabtcpComplete = procedure(Sender: TObject; nResult: Smallint) of object;
  TAsabtcpUnsolicitedMessage = procedure(Sender: TObject; const szSenderNodeAddress: WideString; 
                                                          const szSlaveAddress: WideString; 
                                                          nSlaveMemQty: Smallint) of object;

  TAsabtcp = class(TOleControl)
  private
    FOnComplete: TAsabtcpComplete;
    FOnUnsolicitedMessage: TAsabtcpUnsolicitedMessage;
    FIntf: _DAsabtcp;
    function  GetControlInterface: _DAsabtcp;
  protected
    procedure CreateControl;
    procedure InitControlData; override;
    function Get_DataWord(nIndex: Smallint): Smallint;
    procedure Set_DataWord(nIndex: Smallint; Param2: Smallint);
    function Get_DataFloat(nIndex: Smallint): Single;
    procedure Set_DataFloat(nIndex: Smallint; Param2: Single);
    function Get_DataLong(nIndex: Smallint): Integer;
    procedure Set_DataLong(nIndex: Smallint; Param2: Integer);
    function Get_SlaveDataWord(nIndex: Smallint): Smallint;
    function Get_DataBit(nIndex: Smallint): WordBool;
    procedure Set_DataBit(nIndex: Smallint; Param2: WordBool);
    function Get_DataByte(nIndex: Smallint): Smallint;
    procedure Set_DataByte(nIndex: Smallint; Param2: Smallint);
    function Get_SlaveDataLong(nIndex: Smallint): Integer;
    function Get_SlaveDataFloat(nIndex: Smallint): Single;
  public
    procedure Disconnect;
    procedure Refresh2;
    procedure Refresh;
    function GetDataBitM(nIndex: Smallint): WordBool;
    function GetDataByteM(nIndex: Smallint): Smallint;
    function GetDataFloatM(nIndex: Smallint): Single;
    function GetDataLongM(nIndex: Smallint): Integer;
    function GetDataWordM(nIndex: Smallint): Smallint;
    procedure SetDataBitM(nIndex: Smallint; bNewValue: WordBool);
    procedure SetDataByteM(nIndex: Smallint; nNewValue: Smallint);
    procedure SetDataWordM(nIndex: Smallint; nNewValue: Smallint);
    procedure SetDataFloatM(nIndex: Smallint; fNewValue: Single);
    procedure SetDataLongM(nIndex: Smallint; lNewValue: Integer);
    function GetDataPtrM(nIndex: Smallint; lVarPtr: Integer; nVarSize: Smallint; nElements: Smallint): WordBool;
    function SetDataPtrM(nIndex: Smallint; lVarPtr: Integer; nVarSize: Smallint; nElements: Smallint): WordBool;
    procedure AboutBox;
    property  ControlInterface: _DAsabtcp read GetControlInterface;
    property  DefaultInterface: _DAsabtcp read GetControlInterface;
    property DataWord[nIndex: Smallint]: Smallint read Get_DataWord write Set_DataWord;
    property DataFloat[nIndex: Smallint]: Single read Get_DataFloat write Set_DataFloat;
    property DataLong[nIndex: Smallint]: Integer read Get_DataLong write Set_DataLong;
    property SlaveDataWord[nIndex: Smallint]: Smallint read Get_SlaveDataWord;
    property DataBit[nIndex: Smallint]: WordBool read Get_DataBit write Set_DataBit;
    property DataByte[nIndex: Smallint]: Smallint read Get_DataByte write Set_DataByte;
    property SlaveDataLong[nIndex: Smallint]: Integer read Get_SlaveDataLong;
    property SlaveDataFloat[nIndex: Smallint]: Single read Get_SlaveDataFloat;
  published
    property Adapter: Smallint index 1 read GetSmallintProp write SetSmallintProp stored False;
    property AdapterPrefix: WideString index 2 read GetWideStringProp write SetWideStringProp stored False;
    property AutoPollEnabled: WordBool index 3 read GetWordBoolProp write SetWordBoolProp stored False;
    property AutoPollInterval: Integer index 4 read GetIntegerProp write SetIntegerProp stored False;
    property DataMode: Smallint index 5 read GetSmallintProp write SetSmallintProp stored False;
    property ErrorChecking: Smallint index 6 read GetSmallintProp write SetSmallintProp stored False;
    property Function_: TOleEnum index 7 read GetTOleEnumProp write SetTOleEnumProp stored False;
    property MemQty: Smallint index 8 read GetSmallintProp write SetSmallintProp stored False;
    property MemStart: WideString index 9 read GetWideStringProp write SetWideStringProp stored False;
    property NodeAddress: WideString index 10 read GetWideStringProp write SetWideStringProp stored False;
    property TimeoutConnect: Smallint index 11 read GetSmallintProp write SetSmallintProp stored False;
    property TimeoutTrans: Smallint index 12 read GetSmallintProp write SetSmallintProp stored False;
    property CommSettings: WideString index 13 read GetWideStringProp write SetWideStringProp stored False;
    property Result: Smallint index 14 read GetSmallintProp write SetSmallintProp stored False;
    property Busy: WordBool index 15 read GetWordBoolProp write SetWordBoolProp stored False;
    property DataString: WideString index 16 read GetWideStringProp write SetWideStringProp stored False;
    property AddressType: Smallint index 17 read GetSmallintProp write SetSmallintProp stored False;
    property SlaveMemStart: WideString index 18 read GetWideStringProp write SetWideStringProp stored False;
    property SlaveEnabled: WordBool index 19 read GetWordBoolProp write SetWordBoolProp stored False;
    property SlaveMemQty: Smallint index 20 read GetSmallintProp write SetSmallintProp stored False;
    property MemType: WideString index 21 read GetWideStringProp write SetWideStringProp stored False;
    property ResultString: WideString index 42 read GetWideStringProp write SetWideStringProp stored False;
    property OnComplete: TAsabtcpComplete read FOnComplete write FOnComplete;
    property OnUnsolicitedMessage: TAsabtcpUnsolicitedMessage read FOnUnsolicitedMessage write FOnUnsolicitedMessage;
  end;

procedure Register;

resourcestring
  dtlServerPage = 'ActiveX';

implementation

uses ComObj;

procedure TAsabtcp.InitControlData;
const
  CEventDispIDs: array [0..1] of DWORD = (
    $00000001, $00000002);
  CLicenseKey: array[0..104] of Word = ( $0043, $006F, $0070, $0079, $0072, $0069, $0067, $0068, $0074, $0020, $0028
    , $0063, $0029, $0020, $0032, $0030, $0030, $0031, $0020, $0041, $0075
    , $0074, $006F, $006D, $0061, $0074, $0065, $0064, $0020, $0053, $006F
    , $006C, $0075, $0074, $0069, $006F, $006E, $0073, $002C, $0020, $0049
    , $006E, $0063, $002E, $0020, $0041, $006C, $006C, $0020, $0052, $0069
    , $0067, $0068, $0074, $0073, $0020, $0052, $0065, $0073, $0065, $0072
    , $0076, $0065, $0064, $002E, $0020, $007B, $0033, $0030, $0039, $0041
    , $0030, $0035, $0038, $0031, $002D, $0033, $0030, $0034, $0042, $002D
    , $0031, $0031, $0064, $0035, $002D, $0038, $0031, $0031, $0032, $002D
    , $0030, $0030, $0035, $0030, $0044, $0041, $0032, $0043, $0043, $0041
    , $0031, $0041, $007D, $0000);
  CControlData: TControlData2 = (
    ClassID: '{8657A308-CA03-11D4-80DA-0050DA2CCA1A}';
    EventIID: '{8657A307-CA03-11D4-80DA-0050DA2CCA1A}';
    EventCount: 2;
    EventDispIDs: @CEventDispIDs;
    LicenseKey: @CLicenseKey;
    Flags: $00000000;
    Version: 401);
begin
  ControlData := @CControlData;
  TControlData2(CControlData).FirstEventOfs := Cardinal(@@FOnComplete) - Cardinal(Self);
end;

procedure TAsabtcp.CreateControl;

  procedure DoCreate;
  begin
    FIntf := IUnknown(OleObject) as _DAsabtcp;
  end;

begin
  if FIntf = nil then DoCreate;
end;

function TAsabtcp.GetControlInterface: _DAsabtcp;
begin
  CreateControl;
  Result := FIntf;
end;

function TAsabtcp.Get_DataWord(nIndex: Smallint): Smallint;
begin
    Result := DefaultInterface.DataWord[nIndex];
end;

procedure TAsabtcp.Set_DataWord(nIndex: Smallint; Param2: Smallint);
begin
  DefaultInterface.DataWord[nIndex]:=Param2;
end;

function TAsabtcp.Get_DataFloat(nIndex: Smallint): Single;
begin
    Result := DefaultInterface.DataFloat[nIndex];
end;

procedure TAsabtcp.Set_DataFloat(nIndex: Smallint; Param2: Single);
begin
  DefaultInterface.DataFloat[nIndex]:=Param2;
end;

function TAsabtcp.Get_DataLong(nIndex: Smallint): Integer;
begin
    Result := DefaultInterface.DataLong[nIndex];
end;

procedure TAsabtcp.Set_DataLong(nIndex: Smallint; Param2: Integer);
begin
  DefaultInterface.DataLong[nIndex]:=Param2;
end;

function TAsabtcp.Get_SlaveDataWord(nIndex: Smallint): Smallint;
begin
    Result := DefaultInterface.SlaveDataWord[nIndex];
end;

function TAsabtcp.Get_DataBit(nIndex: Smallint): WordBool;
begin
    Result := DefaultInterface.DataBit[nIndex];
end;

procedure TAsabtcp.Set_DataBit(nIndex: Smallint; Param2: WordBool);
begin
  DefaultInterface.DataBit[nIndex]:=Param2;
end;

function TAsabtcp.Get_DataByte(nIndex: Smallint): Smallint;
begin
    Result := DefaultInterface.DataByte[nIndex];
end;

procedure TAsabtcp.Set_DataByte(nIndex: Smallint; Param2: Smallint);
begin
  DefaultInterface.DataByte[nIndex]:=Param2;
end;

function TAsabtcp.Get_SlaveDataLong(nIndex: Smallint): Integer;
begin
    Result := DefaultInterface.SlaveDataLong[nIndex];
end;

function TAsabtcp.Get_SlaveDataFloat(nIndex: Smallint): Single;
begin
    Result := DefaultInterface.SlaveDataFloat[nIndex];
end;

procedure TAsabtcp.Disconnect;
begin
  DefaultInterface.Disconnect;
end;

procedure TAsabtcp.Refresh2;
begin
  DefaultInterface.Refresh2;
end;

procedure TAsabtcp.Refresh;
begin
  DefaultInterface.Refresh;
end;

function TAsabtcp.GetDataBitM(nIndex: Smallint): WordBool;
begin
  Result := DefaultInterface.GetDataBitM(nIndex);
end;

function TAsabtcp.GetDataByteM(nIndex: Smallint): Smallint;
begin
  Result := DefaultInterface.GetDataByteM(nIndex);
end;

function TAsabtcp.GetDataFloatM(nIndex: Smallint): Single;
begin
  Result := DefaultInterface.GetDataFloatM(nIndex);
end;

function TAsabtcp.GetDataLongM(nIndex: Smallint): Integer;
begin
  Result := DefaultInterface.GetDataLongM(nIndex);
end;

function TAsabtcp.GetDataWordM(nIndex: Smallint): Smallint;
begin
  Result := DefaultInterface.GetDataWordM(nIndex);
end;

procedure TAsabtcp.SetDataBitM(nIndex: Smallint; bNewValue: WordBool);
begin
  DefaultInterface.SetDataBitM(nIndex, bNewValue);
end;

procedure TAsabtcp.SetDataByteM(nIndex: Smallint; nNewValue: Smallint);
begin
  DefaultInterface.SetDataByteM(nIndex, nNewValue);
end;

procedure TAsabtcp.SetDataWordM(nIndex: Smallint; nNewValue: Smallint);
begin
  DefaultInterface.SetDataWordM(nIndex, nNewValue);
end;

procedure TAsabtcp.SetDataFloatM(nIndex: Smallint; fNewValue: Single);
begin
  DefaultInterface.SetDataFloatM(nIndex, fNewValue);
end;

procedure TAsabtcp.SetDataLongM(nIndex: Smallint; lNewValue: Integer);
begin
  DefaultInterface.SetDataLongM(nIndex, lNewValue);
end;

function TAsabtcp.GetDataPtrM(nIndex: Smallint; lVarPtr: Integer; nVarSize: Smallint;
                              nElements: Smallint): WordBool;
begin
  Result := DefaultInterface.GetDataPtrM(nIndex, lVarPtr, nVarSize, nElements);
end;

function TAsabtcp.SetDataPtrM(nIndex: Smallint; lVarPtr: Integer; nVarSize: Smallint;
                              nElements: Smallint): WordBool;
begin
  Result := DefaultInterface.SetDataPtrM(nIndex, lVarPtr, nVarSize, nElements);
end;

procedure TAsabtcp.AboutBox;
begin
  DefaultInterface.AboutBox;
end;

procedure Register;
begin
  RegisterComponents('NUMMI PLC Tools',[TAsabtcp]);
end;

end.
