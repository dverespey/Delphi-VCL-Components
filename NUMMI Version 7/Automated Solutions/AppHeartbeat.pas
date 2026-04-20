unit AppHeartbeat;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, emptypanel, mrPLC, ThreadedBDEQuery,ASABTCPLib_TLB, ASABETHERNETLib_TLB, MrASABEthernet,
  ASABDHLib_TLB, MrASABDH, ThreadedADOQuery,ThreadedQueryDef;

type
	TErrorEvent			= procedure (Sender : TObject; ErrorMsg : string)   	of object;
  TComMode = (cDde,cEas,cAas,cTcp);
  TAppHeartbeat = class(TShape)
  private
    { Private declarations }
    fMrPLC: tMrPLC;
    fMrASABDH: TMrASABDH;
    fMrASABEthernet: TMrASABEthernet;
    fTcpPLC:TAsabtcp;
    fHBReadAddr: string;
    fHBWriteAddr: string;
    fHBbi: boolean;
    fEnabled:boolean;
    fLastHB: integer;
    fAppName: string;
    fTimeout: longint;
    fLastchange: TDateTime;
    fthreadedquery: TThreadedBDEQuery;
    fthreadedADOquery: TThreadedADOQuery;
    fTimer: TTimer;
    fPLCRunning: boolean;
    fHBbiValue:integer;
    FError:TErrorEvent;			// when an error occurs in the thread.
    fFirstCheck:boolean;
    fComMode: TComMode;
    fInProcess:boolean;
    fFault:boolean;
    procedure ChangeEnabled(enabled:boolean);
    procedure SetError(value :  TErrorEvent   );
    procedure SendError (msg : string);
    function ReadAddress( addr: string):integer;
    procedure WriteAddress( addr: string; data: integer);
  protected
    { Protected declarations }
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure TimerProcedure(Sender: TObject);
    procedure ManualHB;
  published
    { Published declarations }
    property TcpPLC: TAsabtcp
    read fTcpPLC
    write fTcpPLC;
    property MrDdePLC: tMrPLC
    read fMrPLC
    write fMrPLC;
    property MrASABDH: TMrASABDH
    read fMrASABDH
    write fMrASABDH;
    property MrASABEthernet: TMrASABEthernet
    read fMrASABEthernet
    write fMrASABEthernet;
    property HBReadAddr: string
    read fHBReadAddr
    write fHBReadAddr;
    property HBWriteAddr: string
    read fHBWriteAddr
    write fHBWriteAddr;
    property HBBiDirectional: boolean
    read fHBbi
    write fHBbi;
    property HBBiDirectionalValue: integer
    read fHBbiValue
    write fHBbiValue;
    property Enabled: boolean
    read fEnabled
    write ChangeEnabled;
    property ThreadedQuery: TThreadedBDEQuery
    read fThreadedQuery
    write fThreadedQuery;
    property ThreadedADOQuery: TThreadedADOQuery
    read fThreadedADOQuery
    write fThreadedADOQuery;
    property AppName: string
    read fAppName
    write fAppName;
    property Timeout: longint
    read fTimeout
    write fTimeout;
    property PLCRunning: boolean
    read fPLCRunning
    write fPLCRunning;
    property OnError:TErrorEvent
    read FError
    write SetError;
    property ComMode: TComMode
    read fComMode
    write fComMode;
    property PLCFault: boolean
    read fFault
    write fFault;
  end;

procedure Register;

implementation

const
  PLC_READ            = 32;      //Use for reading data memory form Logix family processors
  PLC_WRITE	          = 33;      //Use for writing data memory form Logix family processors


constructor TAppHeartbeat.Create(AOwner: TComponent);
begin
  Inherited Create(AOwner);
  if  UpperCase(ExtractFileName(Application.ExeName)) = 'DELPHI32.EXE' then
  begin
    Shape:=stEllipse;
    Height:=17;
    Width:=34;
    Brush.color:=clyellow;
  end;
  fTimer:=TTimer.Create(self);
  fTimer.Enabled:=False;
  fTimer.Interval:=2000;
  fTimer.OnTimer:=TimerProcedure;
  fLastchange:=now;
  fLastHB:=-1;
  fFirstCheck:=True;
  fInProcess:=False;
  fFault:=FALSE;
end;

destructor TAppHeartbeat.Destroy;
begin
  fTimer.Free;
  Inherited destroy;
end;

procedure TAppHeartbeat.ChangeEnabled(enabled:boolean);
begin
  fEnabled:=enabled;
  if enabled and (fTimer.enabled = false) then
  begin
    fTimer.Enabled:=True;
  end;
end;

procedure TAppHeartbeat.ManualHB;
begin
  TimerProcedure(self);
  fTimer.enabled:=False;
end;

function TAppHeartbeat.ReadAddress( addr: string):integer;
begin
  result:=-1;
  if fComMode=cDde then
  begin
    if Assigned(MrDdePLC) then
    begin
      fMrPLC.Address:=addr;
      result:=fMrPLc.AsInteger;
    end;
  end
  else if fComMode=cAas then
  begin
    if Assigned(fMrASABDH) then
    begin
      fMrASABDH.Address:=addr;
      result:=fMrASABDH.AsInteger;
    end;
  end
  else if fComMode=cEas then
  begin
    if Assigned(fMrASABEthernet) then
    begin
      fMrASABEthernet.Address:=addr;
      result:=fMrASABEthernet.AsInteger;
    end;
  end
  else
  begin
    if Assigned(fTcpPLC) then
    begin
      // do plc read
      fTcpPLC.Function_:=PLC_READ;
      fTcpPLC.MemType:='B';
      fTcpPLC.MemStart:=addr;
      fTcpPLC.MemQty:=1;
      fTcpPLC.Refresh;
      while fTcpPLC.Busy do
        application.ProcessMessages;

      if fTcpPLC.Result = 0 then
      begin
        if fTcpPLC.GetDataBitM(0) then
          result:=1
        else
          result:=0;
        fFault:=FALSE;
      end
      else
      begin
        fFault:=TRUE;
      end;
    end;
  end;
end;

procedure TAppHeartbeat.WriteAddress( addr: string; data: integer);
begin
  if fComMode=cDde then
  begin
    if Assigned(MrDdePLC) then
    begin
      fMrPLC.Address:=addr;
      fMrPLc.AsInteger:=data;
    end;
  end
  else if fComMode=cAas then
  begin
    if Assigned(fMrASABDH) then
    begin
      fMrASABDH.Address:=addr;
      fMrASABDH.AsInteger:=data;
    end;
  end
  else if fComMode=cEas then
  begin
    if Assigned(fMrASABEthernet) then
    begin
      fMrASABEthernet.Address:=addr;
      fMrASABEthernet.AsInteger:=data;
    end;
  end
  else
  begin
    if Assigned(fTcpPLC) then
    begin
      // do plc read
      fTcpPLC.Function_:=PLC_WRITE;
      fTcpPLC.MemType:='B';
      fTcpPLC.MemStart:=addr;
      fTcpPLC.MemQty:=1;
      if data <> 0 then
        fTcpPLC.SetDataBitM(0,TRUE)
      else
        fTcpPLC.SetDataBitM(0,FALSE);

      fTcpPLC.Refresh;

      while fTcpPLC.Busy do
        application.ProcessMessages;

      if fTcpPLC.Result = 0 then
      begin
        fFault:=FALSE;
      end
      else
      begin
        fFault:=TRUE;
      end;
    end;
  end;
end;

procedure TAppHeartbeat.TimerProcedure(Sender: TObject);
const
  SQLUpdate = 'UPDATE PEWS set PLC = ''%s'' where App_From = ''%s''';
var
  plc: integer;
  status:string;
	temp: Extended;
  temp1: longint;
begin
  fTimer.enabled:=False;
  fInProcess:=True;
  // Get PLC info
  if Assigned(ThreadedQuery) then
  begin
    try
      if fHBBi then
      begin
        plc:=ReadAddress(fHBReadAddr);
        if fLastHB <> plc then
        begin
          WriteAddress(fHBWriteAddr,fHBBiValue);
          if Brush.color=clyellow then
            Brush.color:=clLime
          else
            Brush.color:=clyellow;
          fLastchange:=now;
          fLastHB:=fHBBiValue;
          status:='UP';
          if (not fPLCRunning) or fFirstCheck then
          begin
            fThreadedQuery.RunMode:=runOneShot;
            fThreadedQuery.QryCommand:=qryExec;
            fThreadedQuery.SQL.Clear;
            fThreadedQuery.SQL.Add(Format(SQLUpdate,[status,fAppName]));
            fThreadedQuery.Exec;
            fPLCRunning:=true;
            fFirstCheck:=False;
          end;
        end
        else
        begin
          if fPLCRunning or (BRush.color = clyellow) then
          begin
            temp:= now - fLastChange;
            temp1:= trunc(temp*86400);
            if temp1 > fTimeout then
            begin
              Brush.color:=clred;
              fPLCRunning:=False;
              status:='DOWN';
              fThreadedQuery.RunMode:=runOneShot;
              fThreadedQuery.QryCommand:=qryExec;
              fThreadedQuery.SQL.Clear;
              fThreadedQuery.SQL.Add(Format(SQLUpdate,[status,fAppName]));
              fThreadedQuery.Exec;
              fPLCRunning:=false;;
            end;
          end;
        end;
      end
      else
      begin
        plc:=ReadAddress(fHBReadAddr);
        if fLastHB <> plc then
        begin
          if Brush.color=clyellow then
            Brush.color:=clLime
          else
            Brush.color:=clyellow;
          fLastchange:=now;
          fLastHB:=plc;
          status:='UP';
          if (not fPLCRunning) or fFirstCheck then
          begin
            fThreadedQuery.RunMode:=runOneShot;
            fThreadedQuery.QryCommand:=qryExec;
            fThreadedQuery.SQL.Clear;
            fThreadedQuery.SQL.Add(Format(SQLUpdate,[status,fAppName]));
            fThreadedQuery.Exec;
            fPLCRunning:=true;
            fFirstCheck:=False;
          end;
        end
        else
        begin
          if fPLCRunning or (BRush.color = clyellow) then
          begin
            temp:= now - fLastChange;
            temp1:= trunc(temp*86400);
            if temp1 > fTimeout then
            begin
              Brush.color:=clred;
              fPLCRunning:=False;
              status:='DOWN';
              fThreadedQuery.RunMode:=runOneShot;
              fThreadedQuery.QryCommand:=qryExec;
              fThreadedQuery.SQL.Clear;
              fThreadedQuery.SQL.Add(Format(SQLUpdate,[status,fAppName]));
              fThreadedQuery.Exec;
              fPLCRunning:=false;;
            end;
          end;
        end;
      end;
    except
      on e:exception do
      begin
        SendError(e.message);
        Brush.color:=clred;
        fPLCRunning:=False;
        status:='DOWN';
        fThreadedADOQuery.RunMode:=runOneShot;
        fThreadedADOQuery.QryCommand:=qryExec;
        fThreadedADOQuery.SQL.Clear;
        fThreadedADOQuery.SQL.Add(Format(SQLUpdate,[status,fAppName]));
        fThreadedADOQuery.Exec;
        fPLCRunning:=false;;
        fEnabled:=False;
      end;
    end;
  end
  else if Assigned(ThreadedADOQuery) then
  begin
    try
      if fHBBi then
      begin
        plc:=ReadAddress(fHBReadAddr);
        if fLastHB <> plc then
        begin
          fFault:=FALSE;
          WriteAddress(fHBWriteAddr,fHBBiValue);
          if Brush.color=clyellow then
            Brush.color:=clLime
          else
            Brush.color:=clyellow;
          fLastchange:=now;
          fLastHB:=fHBBiValue;
          status:='UP';
          if (not fPLCRunning) or fFirstCheck then
          begin
            fThreadedADOQuery.RunMode:=runOneShot;
            fThreadedADOQuery.QryCommand:=qryExec;
            fThreadedADOQuery.SQL.Clear;
            fThreadedADOQuery.SQL.Add(Format(SQLUpdate,[status,fAppName]));
            fThreadedADOQuery.Exec;
            fPLCRunning:=true;
            fFirstCheck:=False;
          end;
        end
        else
        begin
          if fPLCRunning or (BRush.color = clyellow) then
          begin
            fFault:=TRUE;
            temp:= now - fLastChange;
            temp1:= trunc(temp*86400);
            if temp1 > fTimeout then
            begin
              Brush.color:=clred;
              fPLCRunning:=False;
              status:='DOWN';
              fThreadedADOQuery.RunMode:=runOneShot;
              fThreadedADOQuery.QryCommand:=qryExec;
              fThreadedADOQuery.SQL.Clear;
              fThreadedADOQuery.SQL.Add(Format(SQLUpdate,[status,fAppName]));
              fThreadedADOQuery.Exec;
              fPLCRunning:=false;;
            end;
          end;
        end;
      end
      else
      begin
        plc:=ReadAddress(fHBReadAddr);
        if fLastHB <> plc then
        begin
          fFault:=FALSE;
          if Brush.color=clyellow then
            Brush.color:=clLime
          else
            Brush.color:=clyellow;
          fLastchange:=now;
          fLastHB:=plc;
          status:='UP';
          if (not fPLCRunning) or fFirstCheck then
          begin
            fThreadedADOQuery.RunMode:=runOneShot;
            fThreadedADOQuery.QryCommand:=qryExec;
            fThreadedADOQuery.SQL.Clear;
            fThreadedADOQuery.SQL.Add(Format(SQLUpdate,[status,fAppName]));
            fThreadedADOQuery.Exec;
            fPLCRunning:=true;
            fFirstCheck:=False;
          end;
        end
        else
        begin
          if fPLCRunning or (BRush.color = clyellow) then
          begin
            fFault:=TRUE;
            temp:= now - fLastChange;
            temp1:= trunc(temp*86400);
            if temp1 > fTimeout then
            begin
              Brush.color:=clred;
              fPLCRunning:=False;
              status:='DOWN';
              fThreadedADOQuery.RunMode:=runOneShot;
              fThreadedADOQuery.QryCommand:=qryExec;
              fThreadedADOQuery.SQL.Clear;
              fThreadedADOQuery.SQL.Add(Format(SQLUpdate,[status,fAppName]));
              fThreadedADOQuery.Exec;
              fPLCRunning:=false;
            end;
          end;
        end;
      end;
    except
      on e:exception do
      begin
        SendError(e.message);
        Brush.color:=clred;
        fPLCRunning:=False;
        status:='DOWN';
        fThreadedADOQuery.RunMode:=runOneShot;
        fThreadedADOQuery.QryCommand:=qryExec;
        fThreadedADOQuery.SQL.Clear;
        fThreadedADOQuery.SQL.Add(Format(SQLUpdate,[status,fAppName]));
        fThreadedADOQuery.Exec;
        fPLCRunning:=false;;
        fEnabled:=False;
      end;
    end;
  end;
  fInProcess:=False;
  fTimer.enabled:=fEnabled;
end;

procedure TAppHeartbeat.SetError(value : TErrorEvent);
begin
  FError:= value;
end;

procedure TAppHeartbeat.SendError (msg : string);
begin
  if not application.terminated then
  begin
	  if (Assigned (FError)) then
  	  FError (self, msg);
  end;
end;

procedure Register;
begin
  RegisterComponents('NUMMI PLC Tools', [TAppHeartbeat]);
end;

end.
