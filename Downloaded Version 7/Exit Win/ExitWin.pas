{
 TExitWin version 1.1 copyright © 1996 by Alexander Meeder
 Encapsulates the Win32 API "ExitWindowsEx' function
 Very easy to use, just place it on your form, choose the appropriate action
 with the ExitWinType-property, call the ExitWin1.Execute function which returns
 false if something went wrong. You can then use the LastError property

 Version 1.0: september 1996
 Version 1.1: june 1997

 please mail me if you use it or have some suggestions: ameeder@dds.nl

 Slightly altered by Wolfgang Kleinrath 1997-06-27 to implement
 the accumulated options of Shutdown...( "or"):
 1) TExitWinType now is a "set of"-type
 2) Therefore adapted:
    "Default"-section of published property
    "Create"-method
    "Execute"-method
 3) All lines originally found in Alexander's Version and now changed are
    marked with prefix "// AM: ".
 4) All changed lines are preceeded by "// WK" and followed by "// wk"
 5) I join the copyrights of Alexander: So this comp ist still HIS work.
    As he donated it to free use (and included full source), so do I.
 6) Use this peace of code at Your own risk!
 7) Let's say THANKS to Alexander!
 Enjoy!
 Wolfgang Kleinrath, Vienna, Austria
 email: wkleinrath@xpoint.at

 Ever more slightly modified by David Verespey 1999-03-05
 1) implement Win NT shutdown
 2) OS version listed as property

 email dverespey@nummi.com
}

unit ExitWin;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs;

type
  // Different options to Shutdown/Logoff Windows95/NT
  // AM: TExitWinType = (ewLogoff, ewReboot, ewShutDown, ewPowerOff, ewForce);
  // WK
  TExitWinType = set of (ewLogoff, ewReboot, ewShutDown, ewPowerOff, ewForce);
  // wk
  TWinVersion = (os311,os95,os98,osNT);

  // New component, encapsulates Win32 API ExitWindowsEx
  TExitWin = class(TComponent)
  private
    { Private declarations }
    FExitWinType: TExitWinType;
    FLastError: string;
    //fVersion : Word;
    //fSubVersion : Word;
    fWinVersion: TWinVersion;
    procedure SetExitWinType(Value: TExitWinType);
    function SetPrivilege(privilegeName: string; enable: boolean): boolean;
    function GetVersion: TWinVersion;
    procedure SetVersion(version: TWinVersion);
  protected
    { Protected declarations }
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function Execute: boolean;
  published
    { Published declarations }
    property LastError: string
    read FLastError;

    property OSVersion: TWinVersion
    read GetVersion
    write SetVersion;

    property ExitWinType: TExitWinType
    read FExitWinType
    write SetExitWinType
    default [ewLogoff];
  end;

procedure Register;

implementation

// Override 'create-method'
constructor TExitWin.Create(AOwner: TComponent);
begin
  inherited;
  FExitWinType := [ewLogoff];
end;

// Override 'destroy-method'
destructor TExitWin.Destroy;
begin
  inherited;
end;

function TExitWin.GetVersion: TWinVersion;
var
   VersionInfo : TOSVersionInfo;
begin
  Result := os95;
  // set the size of the record
  VersionInfo.dwOSVersionInfoSize := SizeOf( TOSVersionInfo );

  if Windows.GetVersionEx( VersionInfo ) then
  begin
    with VersionInfo do
    begin
      case dwPlatformId of
        VER_PLATFORM_WIN32s	       : result := os311;
        VER_PLATFORM_WIN32_WINDOWS : result := os95;
        VER_PLATFORM_WIN32_NT      : result := osNT;
      end; // case dwPlatformId
    end; // with VersionInfo
  end; // if GetVersionEx
  fWinVersion:=result;
end;

procedure TExitWin.SetVersion(version: TWinVersion);
begin
  fWinVersion:=fWinVersion;
end;

function TExitWin.SetPrivilege(privilegeName: string; enable: boolean): boolean;
var
  tpPrev,
  tp         : TTokenPrivileges;
  token      : THandle;
  dwRetLen   : DWord;
begin
  result := False;

  OpenProcessToken(GetCurrentProcess, TOKEN_ADJUST_PRIVILEGES or TOKEN_QUERY, token);

  tp.PrivilegeCount := 1;
  if LookupPrivilegeValue(nil, pchar(privilegeName), tp.Privileges[0].LUID) then
  begin
    if enable then
      tp.Privileges[0].Attributes := SE_PRIVILEGE_ENABLED
    else
      tp.Privileges[0].Attributes := 0;

    dwRetLen := 0;
    result := AdjustTokenPrivileges(token, False, tp, SizeOf(tpPrev), tpPrev, dwRetLen);
  end;
  CloseHandle(token);
end;

// Property ExitWinType procedure
procedure TExitWin.SetExitWinType(Value: TExitWinType);
begin
  if Value <> FExitWinType then
  begin
    FExitWinType := Value;
  end;
end;

// The functionality of this component is build in this routine
function TExitWin.Execute: boolean;
// WK
Var ExWinExParam: Integer;
// wk
begin
  result:=false;
  { AM: case FExitWinType of
       ewLogoff   : Result := ExitWindowsEx(EWX_LOGOFF, 0);
       ewReboot   : Result := ExitWindowsEx(EWX_REBOOT, 0);
       ewShutDown : Result := ExitWindowsEx(EWX_SHUTDOWN, 0);
       ewPowerOff : Result := ExitWindowsEx(EWX_POWEROFF, 0);
       ewForce    : Result := ExitWindowsEx(EWX_FORCE, 0);
  end; }
  // WK
  ExWinExParam := 0; // init
  // If ewLogoff   In FExitWinType Then ExWinExParam := ExWinExParam + EWX_LOGOFF;
  // Line above is not necessary because EWX_LOGOFF is aequivalent to zero...
  If ewReboot   In FExitWinType Then ExWinExParam := ExWinExParam + EWX_REBOOT;
  If ewShutDown In FExitWinType Then ExWinExParam := ExWinExParam + EWX_SHUTDOWN;
  If ewPowerOff In FExitWinType Then ExWinExParam := ExWinExParam + EWX_POWEROFF;
  If ewForce    In FExitWinType Then ExWinExParam := ExWinExParam + EWX_FORCE;
  if getVersion = osNT then
  begin
    // allow nt logoff privlige
    if SetPrivilege('SeShutdownPrivilege', true) then
    begin
      Result := ExitWindowsEx(ExWinExParam, 0);
      // wk
      // If somthing went wrong, set property 'LastError'
      if not Result then
         FLastError := 'Error: ' + IntToStr(GetLastError);
      SetPrivilege('SeShutdownPrivilege', False);
    end
    else
    begin
      FLastError := 'Error: ' + IntToStr(GetLastError);
    end;
  end
  else
  begin
    Result := ExitWindowsEx(ExWinExParam, 0);
    if not Result then
      FLastError := 'Error: ' + IntToStr(GetLastError);
  end;
end;

procedure Register;
begin
  RegisterComponents('Downloaded Tools', [TExitWin]);
end;

end.
