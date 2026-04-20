{***********************************************************************}
{               Components Collection                                   }
{                                                                       }
{               Copyright (C) 1996 by Artem A. Berman                   }
{               E-mail: art@aber.kherson.ua                             }
{***********************************************************************}
{ This components can be freely used and distributed in commercial and  }
{ private environments, provied this notice is not modified in any way. }
{ ----------------------------------------------------------------------}
{ Version 1.01. Date last modified:  09/27/96                           }
// changed for 32bit DMV 09/17/97
{ ----------------------------------------------------------------------}

unit Appexec;

interface

uses
  SysUtils, WinTypes, WinProcs, Messages, Classes, Controls,  Forms{, CloseApp};

type
  EAppExecWinExec = class(Exception);

  TShowType = (S_HIDE, S_MINIMIZE, S_RESTORE, S_SHOW, S_SHOWMAXIMIZED,
               S_SHOWMINIMIZED, S_SHOWMINNOACTIVE, S_SHOWNA, S_SHOWNOACTIVATE,
               S_SHOWNORMAL);

  TAppExecute = class(TComponent)
  private
    fAppName,
    fAppParam: string;
  	fExitCode: integer;
    fWaitForEnd: Boolean;
    fShowType: TShowType;
    fAppInstance: Integer;
    fOnAppExec,
    fOnClose: TNotifyEvent;
		fStartupInfo		:	TStartupInfo;
		fProcessInfo		:	TProcessInformation;
		function GetErrorString: string;
  public
    procedure Execute;
    procedure Close;
    constructor Create(aOwner: TComponent); override;
    property ExitCode: integer read fExitCode write fExitCode;
  published
    property AppName: string read fAppName write fAppName;
    property AppParam: string read fAppParam write fAppParam;
    property WaitForEnd: Boolean read fWaitForEnd write fWaitForEnd default False;
    property ShowType: TShowType read fShowType write fShowType;
    property AppInstance: Integer read fAppInstance;
    property OnExecute: TNotifyEvent read fOnAppExec write fOnAppExec;
    property OnClose: TNotifyEvent read fOnClose write fOnClose;
  end;

procedure Register;

const
 MSG_ERROR_DASH_1 = 'No execution';
 MSG_ERROR_0 = 'System was out of memory, executable file was corrupt, or relocations were invalid';
 MSG_ERROR_2 = 'File was not found';
 MSG_ERROR_3 = 'Path was not found';
 MSG_ERROR_5 = 'Attempt was made to dynamically link to a task, or there was a sharing or network-protection error';
 MSG_ERROR_6 = 'Library required separate data segments for each task';
 MSG_ERROR_8 = 'There was insufficient memory to start the application';
 MSG_ERROR_10 = 'Windows version was incorrect';
 MSG_ERROR_11 = 'Executable file was invalid. Either it was not a Windows application or there was an error in the .EXE image';
 MSG_ERROR_12 = 'Application was designed for a different operating system';
 MSG_ERROR_13 = 'Application was designed for MS-DOS 4.0';
 MSG_ERROR_14 = 'Type of executable file was unknown';
 MSG_ERROR_15 = 'Attempt was made to load a real-mode application (developed for an earlier version of Windows)';
 MSG_ERROR_16 = 'Attempt to load second instance of an executable containing multiple data segments not marked read-only';
 MSG_ERROR_19 = 'Attempt was made to load a compressed executable file. The file must be decompressed before it can be loaded';
 MSG_ERROR_20 = 'Dynamic-link library (DLL) file was invalid. One of the DLLs required to run this application was corrupt';
 MSG_ERROR_21 = 'Application requires 32-bit extensions';
 MSG_ERROR_32_AND_MORE = 'No error';

implementation

constructor TAppExecute.Create(aOwner: TComponent);
begin
  inherited Create(aOwner);
  fAppInstance := 0;
  fShowType := S_SHOW;
end;

procedure TAppExecute.Execute;
var
	zAppName			:	array [0..512] of char;
	zAppParam			:	array [0..512] of char;
begin
	StrPCopy (zAppName,fAppName);
	StrPCopy (zAppParam,fAppParam);
  StrCat(zAppName,' ');
  StrCat(zAppName,zAppParam);

	FillChar (fStartupInfo,Sizeof(fStartupInfo),#0);

  with fStartupInfo do
  begin
		cb 					:= Sizeof (fStartupInfo);
		dwFlags 		:= STARTF_USESHOWWINDOW;
  	case fShowType of
    	S_HIDE              : wShowWindow := SW_HIDE;
    	S_MINIMIZE          : wShowWindow := SW_MINIMIZE;
    	S_RESTORE           : wShowWindow := SW_RESTORE;
    	S_SHOW              : wShowWindow := SW_SHOW;
    	S_SHOWMAXIMIZED     : wShowWindow := SW_SHOWMAXIMIZED;
    	S_SHOWMINIMIZED     : wShowWindow := SW_SHOWMINIMIZED;
    	S_SHOWMINNOACTIVE   : wShowWindow := SW_SHOWMINNOACTIVE;
    	S_SHOWNA            : wShowWindow := SW_SHOWNA;
    	S_SHOWNOACTIVATE    : wShowWindow := SW_SHOWNOACTIVATE;
    	S_SHOWNORMAL        : wShowWindow := SW_SHOWNORMAL;
  	end;
  end;

  if Assigned(fOnAppExec) then fOnAppExec(Self);

  fExitCode:=0;
	if CreateProcess (
  		nil,
      zAppName,                     { pointer to command line string }
      nil,                          { pointer to process security attributes }
      nil,                          { pointer to thread security attributes }
      false,                        { handle inheritance flag }
      CREATE_NEW_CONSOLE or         { creation flags }
      NORMAL_PRIORITY_CLASS,
      nil,                          { pointer to new environment block }
      nil,                          { pointer to current directory name }
      fStartupInfo,                  { pointer to STARTUPINFO }
      fProcessInfo) then  					{ pointer to PROCESS_INF }
  begin
  	if fWaitForEnd then
    begin
			WaitforSingleObject(fProcessInfo.hProcess,INFINITE);
      {repeat
      	GetExitCodeProcess(fProcessInfo.hProcess,fExitCode);
        application.processmessages;
        sleep(100);
			until (fExitCode <> 259) or (not fWaitForEnd);}

			CloseHandle( fProcessInfo.hProcess );
			CloseHandle( fProcessInfo.hThread );
    end
	end
  else
  begin
    FExitCode := GetLastError();
    raise EAppExecWinExec.Create(GetErrorString);
  end;
end;

procedure TAppExecute.Close;
begin
    if Assigned(fOnClose) then fOnClose(Self);
    fExitCode:=1;
    if WaitforSingleObject(fProcessInfo.hProcess,10) > -1 then
      TerminateProcess(fProcessInfo.hProcess, fExitCode);
end;

function TAppExecute.GetErrorString: string;
begin
  case FExitCode of
    -1:
      Result := MSG_ERROR_DASH_1;
    0:
      Result := MSG_ERROR_0;
    2:
      Result := MSG_ERROR_2;
    3:
      Result := MSG_ERROR_3;
    5:
      Result := MSG_ERROR_5;
    6:
      Result := MSG_ERROR_6;
    8:
      Result := MSG_ERROR_8;
    10:
      Result := MSG_ERROR_10;
    11:
      Result := MSG_ERROR_11;
    12:
      Result := MSG_ERROR_12;
    13:
      Result := MSG_ERROR_13;
    14:
      Result := MSG_ERROR_14;
    15:
      Result := MSG_ERROR_15;
    16:
      Result := MSG_ERROR_16;
    19:
      Result := MSG_ERROR_19;
    20:
      Result := MSG_ERROR_20;
    21:
      Result := MSG_ERROR_21;
    32..MaxInt:
      Result := MSG_ERROR_32_AND_MORE;
  end;
end;

procedure Register;
begin
  RegisterComponents('Downloaded Tools', [TAppExecute]);
end;

end.