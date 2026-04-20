{
     GALC.pas
     Base Class for GALC Talker/Listener Compoenents

     Author: David Verespey
     Date:   04/05/05

     UPDATES:


}
unit GALC;

interface

uses
  SysUtils, Classes;

type
	TErrorProc        = procedure (Sender : TObject; ErrorMsg : string) of object;
  TStatusProc       = procedure (Sender : TObject; StatusMsg : string) of object;
  TReplyProc        = procedure (Sender : TObject; ProcessResult : string; Reply : string) of object;

  TGALC = class(TComponent)
  private
    // Private declarations
  protected
    { Protected declarations }

    // Callbacks
    FError      :	TErrorProc;			// when an error occurs in the thread.
    fConnect    : TStatusProc;    // when a connect occurs
    fDisconnect : TStatusProc;    // when a disconnect occurs

    //Broadcast Info
    fPacketSequence:integer;
    fReceiveErrorCount:integer;
    fGALCRetryCount:integer;

    // Socket info
    fEnabled:boolean;
    fConnected:boolean;
    fGALCPort:integer;
    fGALCIPAddr:string;
    fIndyVersion:string;


    procedure SetEnabled(enabled:boolean); virtual; abstract;
    procedure SetGALCPort(galcport:integer); virtual; abstract;

    // Support
    function FindString (value : string; table : array of string) : integer;
    procedure InitPacketSeq; virtual;
    procedure UpdatePacketSeq;
  public
    { Public declarations }
    property Connected:boolean            // True when GLAC connected
    read fConnected;

    property Enabled:boolean              // Set component in mode to accept GLAC connection and broadcasts
    read fEnabled
    write SetEnabled;

    property IndyVersion:string
    read fIndyVersion;

  published
    { Published declarations }
    property GALCPort:integer          // Port for socket communication
    read fGALCPort
    write SetGALCPort;

    property OnError : TErrorProc         // Error callback if defined
    read fError
    write fError;

    property OnConnect : TStatusProc      // GALC Connected
    read fConnect
    write fConnect;

    property OnDisconnect : TStatusProc   // GALC Disconnect
    read fDisconnect
    write fDisconnect;

    property GALCRetryCount : integer     // Number of attempts to retry on error
    read fGALCRetryCount
    write fGALCRetryCount
    default 5;
  end;


implementation

procedure TGALC.InitPacketSeq;
begin
  fPacketSequence:=0;
end;

procedure TGALC.UpdatePacketSeq;
begin
  INC(fPacketSequence);
  if fPacketSequence > 9999 then
    fPacketSequence := 1;
end;

function TGALC.FindString (value : string; table : array of string) : integer;
var
	ix		:	integer;
begin
	result := -1;
  for ix := low (table) to high (table) do
  begin
    if (uppercase (trim (value)) = uppercase (trim (table [ix]))) then
    begin
    	result := ix;
      break;
    end;
  end;
end;

end.
