{
     GALCListner.pas
     Interface to GALC for recieve

     Author: David Verespey
     Date:   03/10/05

     UPDATES:


}
unit GALCListener;

interface

uses
  SysUtils, Classes,IdBaseComponent, IdComponent, IdTCPServer, IdContext, IdException, IdGlobal, Forms,SyncObjs,GALC;

type
  // Communication Records
  //
  //  Read Message in two parts Header, get data size, then Data
  //
  TComBlock = packed record
                  LogicalDestination     : array [1..6] of char;
                  LogicalSource          : array [1..6] of char;
                  Serial                 : array [1..4] of char;
                  Mode                   : array [1..1] of char;
                  Length                 : array [1..5] of char;
                  ProcessType            : array [1..2] of char;
                  ProcessResult          : array [1..2] of char;
                  Line                   : array [1..1] of char;
                  TP                     : array [1..2] of char;
                  SeqNumber              : array [1..3] of char;
                  BodyNumber             : array [1..5] of char;
  end;

  TBCData = packed record
                  RawBC                  : array [1..32768] of char;
  end;

  //  Reply Message
  //
  TReplyBlock = packed record
                  LogicalDestination     : array [1..6] of char;
                  LogicalSource          : array [1..6] of char;
                  Serial                 : array [1..4] of char;
                  Mode                   : array [1..1] of char;
                  Length                 : array [1..5] of char;
                  ProcessType            : array [1..2] of char;
                  ProcessResult          : array [1..2] of char;
  end;

  // Process Type Messages
  TBroadcastType = ( btNormal, btRebroadcast, btShiftChange, btComment, btLog, btResvComment, btTerminalUp);
const
  SBroadcastType :  array[TBroadcastType] of string
                 = ('00', '10', 'S1', 'D0', 'L0', 'C0', 'U0');
type
  // Callback Functions
  TBroadcastData = class(TObject)
  public
    LogicalName:string;
    Line:integer;
    TP:string;
    BodyNo:string;
    SeqNo:integer;
    BroadcastType:TBroadcastType;
    Broadcast:AnsiString;
  end;

  TBroadcastProc  = procedure (Sender : TObject; Data:TBroadcastData; var CanDelete:boolean ) of object;
  TDataAvailableProc = procedure (Sender : TObject; Count:integer) of object;

  //  Object for message storage
  //
  TLogicalMessage = class(TObject)
  public
    messageheader:TComBlock;
    messagedata:TBCData;
  end;

  //  Storage Container
  //
  TMessageQue = class(TObject)
  private
    fMessageList:TStringList;
    fUseFileSave:boolean;
    fSaveStream:TFileStream;
    fMessageListLock:TCriticalsection;

    function GetMessageCount:integer;
    procedure SetUseFileSave(usefilesave:boolean);
  public
    constructor Create;
    destructor Destroy; override;

    procedure AddMessage(logicalmessage:TLogicalMessage);
    function GetMessage(process:string):TLogicalMessage;overload;
    function GetMessage:TLogicalMessage; overload;
    function GetMessageND:TLogicalMessage;
    procedure DeleteMessage(lmessage:TLogicalMessage);

    property MessageCount:integer
    read GetMessageCount;

    property UseFileSave:boolean
    read fUseFileSave
    write SetUsefileSave;
  end;

  TGALCListener = class(TGALC)
  private
    //
    // Private declarations

    // Callbacks
    fBroadcast    : TBroadcastProc;     // when a broadcast occurs
    fDataAvailable: TDataAvailableProc; // when a broadcast occures and messages are qued
    fShiftChange  : TStatusProc;        // when a shift change message is sent
    fDirectComment: TStatusProc;        // when a comment is sent

    // Message Storage
    fMessageQue: TMessageQue;
    fQueBroadcasts:boolean;
    fUsefileSave:boolean;

    // Socket info
    fTCPServer: TIdTCPServer;

    // property routines
    procedure SendError (msg : string);
    function GetBroadcastCount:integer;
    procedure SetUseFileSave(usefilesave:boolean);

    // Socket Callbacks
    procedure TCPServerConnect(AContext: TIdContext);
    procedure TCPServerDisconnect(AContext: TIdContext);
    procedure TCPServerException(AContext: TIdContext;AException: Exception);
    procedure TCPServerExecute(AContext: TIdContext);
  protected
    //
    // Protected declarations
    procedure SetEnabled(enabled:boolean); override;
    procedure SetGALCPort(galcport:integer); override;
  public
    //
    // Public declarations
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure GetBroadcast;

    property BroadcastCount:integer       // Available Braodcasts
    read GetBroadcastCount;

  published
    property UseFileSave:boolean
    read fUseFileSave
    write SetUseFileSave;

    property QueBroadcasts:boolean
    read fQueBroadcasts
    write fQueBroadcasts;

    property OnBroadcast : TBroadcastProc         // GALC Broadcast
    read fBroadcast
    write fBroadcast;

    property OnDataAvailable : TDataAvailableProc // IF QueBroadcasts, this will fire when a broadcast is received
    read fDataAvailable
    write fDataAvailable;

    property OnShiftChange : TStatusProc          // Shift Change Message from GALC
    read fShiftChange
    write fShiftChange;

    property OnDirectComment : TStatusProc        // Direct Comment from GALC
    read fDirectComment
    write fDirectComment;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('GALC Tools', [TGALCListener]);
end;
////////////////////////////////////////////////////////////////////////////////
//
//  Message Container
//
//
//
////////////////////////////////////////////////////////////////////////////////
constructor TMessageQue.Create;
begin
  fMessageList:=TStringList.Create;
  fMessageListLock:=TCriticalSection.Create;
end;

destructor TMessageQue.Destroy;
var
  i:integer;
begin
  if assigned(fMessageList) then
  begin
    for i:=0 to fMessageList.Count - 1 do
    begin
      TLogicalMessage(fMessageList.Objects[i]).Free;
    end;
    fMessageList.Clear;
    fMessageList.Free;
  end;
  if assigned(fMessageListLock) then
    fMessageListLock.Free;
  if assigned(fSaveStream) then
  begin
    fSaveStream.Free;
  end;
  inherited Destroy;
end;

procedure TMessageQue.SetUseFileSave(usefilesave:boolean);
var
  lmessage:TLogicalMessage;
  x:integer;                                     
begin
  if usefilesave then
  begin
    // Opens File
    try
      fSaveStream:=TFileStream.Create(ExtractFilePath(Application.ExeName)+'SaveGALCBroadcasts.txt',fmOpenRead);
      lmessage:=TLogicalMessage.Create;
      while fSaveStream.Read(lmessage.messageheader, SizeOf(lmessage.messageheader)) = SizeOf(lmessage.messageheader) do
      begin
        if Assigned(fMessageList) then
        begin
          fSaveStream.Read(lmessage.messagedata, SizeOf(lmessage.messagedata));
          fMessageList.AddObject(lmessage.messageheader.LogicalDestination,lmessage);
        end;
        lmessage:=TLogicalMessage.Create;
      end;
      lmessage.Free;
      fSaveStream.Free;
    except
    end;

    fSaveStream:=TFileStream.Create(ExtractFilePath(Application.ExeName)+'SaveGALCBroadcasts.txt',fmCreate);
    for x:=0 to fmessagelist.Count - 1 do
    begin
      lmessage:=TLogicalMessage(fmessagelist.Objects[x]);
      fSaveStream.Write(lmessage.messageheader,sizeof(lmessage.messageheader));
      fSaveStream.Write(lmessage.messageData,sizeof(lmessage.messagedata));
    end;
  end
  else
  begin
    DeleteFile(ExtractFilePath(Application.ExeName)+'SaveGALCBroadcasts.txt');
  end;
  fUseFileSave:=usefilesave;
end;

function TMessageQue.GetMessageCount:integer;
begin
  if Assigned(fMessageList) then
    result:=fMessageList.Count
  else
    result:=0;
end;

procedure TMessageQue.AddMessage(logicalmessage:TLogicalMessage);
begin
  fMessageListLock.Acquire;
  try
    if Assigned(fMessageList) then
    begin
      fMessageList.AddObject(logicalmessage.messageheader.LogicalDestination,logicalmessage);
    end;

    if fUseFileSave then
    begin
      if Assigned(fSaveStream) then
      begin
        fSaveStream.Write(logicalmessage.messageheader,sizeof(logicalmessage.messageheader));
        fSaveStream.Write(logicalmessage.messageData,sizeof(logicalmessage.messagedata));
      end;
    end;
  finally
    fMessageListLock.Release;
  end;
end;

function TMessageQue.GetMessage(process:string):TLogicalMessage;
var
  lmessage:TLogicalMessage;
  i:integer;
begin
  fMessageListLock.Acquire;
  try
    result:=nil;
    if Assigned(fMessageList) then
    begin
      for i:=0 to fMessageList.Count - 1 do
      begin
        if fMessageList[i]=process then
        begin
          result:=TLogicalMessage(fMessageList.Objects[i]);
          fMessageList.Delete(i);
          break;
        end;
      end;
      //
      //  Recreate save list with one less
      //
      if fUseFileSave then
      begin
        fSaveStream.Free;
        DeleteFile(ExtractFilePath(Application.ExeName)+'SaveGALCBroadcasts.txt');
        fSaveStream:=TFileStream.Create(ExtractFilePath(Application.ExeName)+'SaveGALCBroadcasts.txt',fmCreate);
        if fMessageList.Count > 0 then
        begin
          for i:=1 to fMessageList.Count - 1 do
          begin
            lmessage:=TLogicalMessage(fMessageList.Objects[i]);
            fSaveStream.Write(lmessage.messageheader,sizeof(lmessage.messageheader));
            fSaveStream.Write(lmessage.messageData,sizeof(lmessage.messagedata));
          end;
        end;
      end;
    end
    else
      result:=nil;
  finally
    fMessageListLock.Release;
  end;
end;

function TMessageQue.GetMessage:TLogicalMessage;
var
  lmessage:TLogicalMessage;
  i:integer;
begin
  fMessageListLock.Acquire;
  result:=nil;
  try
    if Assigned(fMessageList) then
    begin
      if fMessageList.Count > 0 then
      begin
        result:=TLogicalMessage(fMessageList.Objects[0]);
        fMessageList.Delete(0);

        //
        //  Recreate save list with one less
        //
        if fUseFileSave then
        begin
          fSaveStream.Free;
          DeleteFile(ExtractFilePath(Application.ExeName)+'SaveGALCBroadcasts.txt');
          fSaveStream:=TFileStream.Create(ExtractFilePath(Application.ExeName)+'SaveGALCBroadcasts.txt',fmCreate);
          if fMessageList.Count > 0 then
          begin
            for i:=1 to fMessageList.Count - 1 do
            begin
              lmessage:=TLogicalMessage(fMessageList.Objects[i]);
              fSaveStream.Write(lmessage.messageheader,sizeof(lmessage.messageheader));
              fSaveStream.Write(lmessage.messageData,sizeof(lmessage.messagedata));
            end;
          end;
        end;
      end;
    end;
  finally
    fMessageListLock.Release;
  end;
end;

function TMessageQue.GetMessageND:TLogicalMessage;
begin
  fMessageListLock.Acquire;
  result:=nil;
  try
    if Assigned(fMessageList) then
    begin
      if fMessageList.Count > 0 then
      begin
        result:=TLogicalMessage(fMessageList.Objects[0]);
      end;
    end;
  finally
    fMessageListLock.Release;
  end;
end;

procedure TMessageQue.DeleteMessage(lmessage:TLogicalMessage);
var
  smessage:TLogicalMessage;
  i:integer;
begin
  fMessageListLock.Acquire;
  try
    for i:=0 to fMessageList.Count - 1 do
    begin
      smessage:=TLogicalMessage(fMessageList.Objects[i]);
      if smessage.messageheader.Serial=lmessage.messageheader.Serial then
      begin
        fMessageList.Delete(i);
        break;
      end;
    end;
    //
    //  Recreate save list with one less
    //
    if fUseFileSave then
    begin
      fSaveStream.Free;
      DeleteFile(ExtractFilePath(Application.ExeName)+'SaveGALCBroadcasts.txt');
      fSaveStream:=TFileStream.Create(ExtractFilePath(Application.ExeName)+'SaveGALCBroadcasts.txt',fmCreate);
      if fMessageList.Count > 0 then
      begin
        for i:=1 to fMessageList.Count - 1 do
        begin
          smessage:=TLogicalMessage(fMessageList.Objects[i]);
          fSaveStream.Write(smessage.messageheader,sizeof(smessage.messageheader));
          fSaveStream.Write(smessage.messageData,sizeof(smessage.messagedata));
        end;
      end;
    end;
  finally
    fMessageListLock.Release;
  end;
end;

////////////////////////////////////////////////////////////////////////////////
//  Server Callbacks
//
//  Send status info to component owner and
//  process broadcast messages
//
////////////////////////////////////////////////////////////////////////////////
procedure TGALCListener.TCPServerConnect(AContext: TIdContext);
begin
  InitPacketSeq; // Always zero at session start (1-9999 there after)
  fReceiveErrorCount:=0; //timeout retry count if things arn't working
	if (Assigned (FConnect)) then
  	FConnect (self, 'GALC Connected from ('+AContext.Connection.Socket.Binding.PeerIP+')');
  fGALCIPAddr:=AContext.Connection.Socket.Binding.PeerIP;
  fConnected:=TRUE;
end;

procedure TGALCListener.TCPServerDisconnect(AContext: TIdContext);
begin
	if (Assigned (FConnect)) then
  	FDisconnect (self, 'GALC Disconnect from ('+fGALCIPAddr+')');
  fConnected:=FALSE;
end;

procedure TGALCListener.TCPServerException(AContext: TIdContext;
  AException: Exception);
begin
  if enabled then
	  if (Assigned (FError)) then
  	  FError (self, AException.Message);
end;

procedure TGALCListener.TCPServerExecute(AContext: TIdContext);
var
  lmessage:TLogicalMessage;
  Reply:TReplyBlock;
  BroadcastData:TBroadcastData;
  s:widestring;
  oldcount, i:integer;
  oldserial,Serial,Length,ProcessType:string;
  SendBuf, Headerbuf, Databuf:TIdBytes;
  candelete:boolean;
begin
  try
    if AContext.Connection.Connected then
    begin
      oldcount:=fReceiveErrorCount;
      lmessage:=TLogicalMessage.Create;

      AContext.Connection.IOHandler.ReadBytes(Headerbuf,sizeof(lmessage.messageheader));
      move(Headerbuf[0],lmessage.messageheader,sizeof(lmessage.messageheader));

      // Temp header storage
      //
      BroadcastData:=TBroadcastData.Create;
      BroadcastData.LogicalName:=string(lmessage.messageheader.LogicalSource);
      BroadcastData.Line:=StrToInt(string(lmessage.messageheader.Line));
      BroadcastData.TP:=string(lmessage.messageheader.TP);
      BroadcastData.BodyNo:=string(lmessage.messageheader.BodyNumber);
      if not tryStrToInt(string(lmessage.messageheader.SeqNumber),BroadcastData.SeqNo) then
        BroadcastData.SeqNo:=0;
      //BroadcastData.SeqNo:=StrToInt(string(lmessage.messageheader.SeqNumber));
      BroadcastData.BroadcastType:=TBroadcastType(FindString(string(lmessage.messageheader.ProcessType),SBroadcastType));

      Serial:=string(lmessage.messageheader.Serial);
      length:=string(lmessage.messageheader.Length);
      ProcessType:=string(lmessage.messageheader.ProcessType);

      AContext.Connection.IOHandler.ReadBytes(Databuf,StrToInt(length)+27-38);
      move(Databuf[0],lmessage.messagedata.RawBC,StrToInt(length)+27-38);

      s:=lmessage.messagedata.RawBC;
      BroadcastData.Broadcast:=s;

      //  Error Check
      //
      if fPacketSequence <> StrToInt(Serial) then
      begin
        //  Unexpected serial number
        //
        Reply.ProcessResult[1]:='7';
        Reply.ProcessResult[2]:='5';
        oldserial:=format('%4d',[fPacketSequence]);
        Reply.Serial[1]:=oldserial[1];
        Reply.Serial[2]:=oldserial[2];
        Reply.Serial[3]:=oldserial[3];
        Reply.Serial[4]:=oldserial[4];
        INC(fReceiveErrorCount);
      end
      else
      begin
        //  Good Record
        //
        for i:=low(Reply.ProcessResult) to high(Reply.ProcessResult) do
        begin
          Reply.ProcessResult[i]:='0';
        end;
        for i:=low(Reply.Serial) to high(Reply.Serial) do
        begin
          Reply.Serial[i]:=lmessage.messageheader.Serial[i];
        end;
        UpdatePacketSeq;
        fReceiveErrorCount:=0;
      end;

      //  Create reply record( Ok or Error )
      //
      for i:=low(Reply.LogicalDestination) to high(Reply.LogicalDestination) do
      begin
        Reply.LogicalDestination[i]:=lmessage.messageheader.LogicalSource[i];
        Reply.LogicalSource[i]:=lmessage.messageheader.LogicalDestination[i];
      end;
      Reply.Mode[1]:='0';
      for i:=low(Reply.Length) to high(Reply.Length) do
      begin
        Reply.Length[i]:='0';
      end;
      for i:=low(Reply.ProcessType) to high(Reply.ProcessType) do
      begin
        Reply.ProcessType[i]:=lmessage.messageheader.ProcessType[i];;
      end;

      // Send Reply
      //
      SendBuf:=RawToBytes(Reply,sizeof(TReplyBlock));
      AContext.Connection.IOHandler.Write(SendBuf);

      // if no error occured pass on the broadcast
      //
      if oldcount = fReceiveErrorCount then
      begin
        //  Check for broadcast/rebroadcast, if so either add to que or use call back
        //
        if (string(lmessage.messageheader.ProcessType) = '00') or (string(lmessage.messageheader.ProcessType) = '10') then
        begin
          if fQueBroadcasts then
          begin
            if assigned(fMessageQue) then
            begin
              fMessageQue.AddMessage(lmessage);
              if (Assigned (fDataAvailable)) then
                fDataAvailable(self, fmessageque.MessageCount);
            end;
          end
          else
          begin
            if (Assigned (fBroadcast)) then
              FBroadcast (self, BroadcastData,candelete);
            lmessage.Free;
          end;
        end
        else if string(lmessage.messageheader.ProcessType) = 'S1' then
        begin
          // Shift Change
          if (Assigned (fShiftChange)) then
            fShiftChange (self, s);
        end
        else if string(lmessage.messageheader.ProcessType) = 'D0' then
        begin
          // Direct Comment
          if (Assigned (fDirectComment)) then
            fDirectComment (self, s);
        end;
      end;

      //  Check retry and disconnect if over limit
      //
      if fReceiveErrorCount >= GALCRetryCount then
      begin
        SendError('Exceeded GALC error retry count, disconnecting');
        AContext.Connection.Disconnect;
      end;
    end;
  except
    on e:EIdConnClosedGracefully do
    begin
      AContext.Connection.Disconnect;
      exit;
    end;
    on e:exception do
    begin
      //Treat all exceptions as fatal errors
      if fenabled then
      begin
        SendError('Failure on broadcast receive, '+e.Message);
        AContext.Connection.Disconnect;
      end;
    end;
  end;
end;

////////////////////////////////////////////////////////////////////////////////
//  Listener
//
//
////////////////////////////////////////////////////////////////////////////////
constructor TGALCListener.Create(AOwner: TComponent);
begin
	inherited Create(AOwner);
  //  Init
  //
  fGALCRetryCount:=5;
  fGALCPort:=22222;

  //  Indy TCP Server Component
  //
  if (not (csDesigning in ComponentState)) then
  begin
    fTCPServer:=TIdTCPServer.Create(nil);
    fTCPServer.OnConnect:=TCPServerConnect;
    fTCPServer.OnDisconnect:=TCPServerDisconnect;
    fTCPServer.OnException:=TCPServerException;
    fTCPServer.OnExecute:=TCPServerExecute;
    fIndyVersion:=fTCPServer.Version;

    // Broadcast message container
    //
    fMessageQue:=TMessageQue.Create;
  end;
end;

destructor TGALCListener.Destroy;
begin
  if assigned(fTCPServer) then
    fTCPServer.Free;

  if assigned(fMessageQue) then
    fMessageQue.Free;

  inherited Destroy;
end;

procedure TGALCListener.SetUseFileSave(usefilesave:boolean);
begin
  if (assigned(fMessageQue)) and (not (csDesigning in ComponentState)) then
    fMessageQue.UseFileSave:=usefilesave;
  fUseFileSave:=usefilesave;
end;

function TGALCListener.GetBroadcastCount:integer;
begin
  //  Count of broadcasts in que
  //
  if Assigned(fMessageQue) then
    result:=fMessageQue.MessageCount
  else
    result:=0;
end;

procedure TGALCListener.SetEnabled(enabled:boolean);
var
  c:integer;
begin
  //  Set Socket ready for GALC to connect
  //
  try
    fEnabled:=enabled;
    if assigned(fTCPServer) then
    begin
      if fTCPServer.Active then
      begin
        with fTCPServer.Contexts.LockList do
        try
          for c := 0 to Count - 1 do begin
            TIdContext(Items[c]).Connection.Disconnect(False);
          end;
        finally
          fTCPServer.Contexts.UnLockList;
        end;
      end;

      fTCPServer.Active:=enabled;
    end;
  except
    on e:exception do
    begin
      if enabled then
        SendError('Failure on enabling TCP Server, '+e.Message);
    end;
  end;
end;

procedure TGALCListener.SetGALCPort(galcport:integer);
begin
  //  Set Socket port number
  //
  try
    fGALCPort:=galcport;
    if assigned(fTCPServer) then
    begin
      if fTCPServer.Active then
      begin
        fTCPServer.Active:=FALSE;
        fTCPServer.DefaultPort:=galcport;
        fTCPServer.Active:=TRUE;
      end
      else
        fTCPServer.DefaultPort:=galcport;
    end;
  except
    on e:exception do
    begin
      SendError('Failure on port change for TCP Server, '+e.Message);
    end;
  end;
end;

procedure TGALCListener.SendError (msg : string);
begin
  //  All errors are passed up from here
  //
	if (Assigned (FError)) then
  	FError (self, msg);
end;

procedure TGALCListener.GetBroadcast;
var
  lmessage:TLogicalMessage;
  BroadcastData:TBroadcastData;
  candelete:boolean;
begin
  if assigned(fMessageQue) then
  begin
    if fMessageQue.MessageCount > 0 then
    begin
      if (Assigned (fBroadcast)) then
      begin
        lMessage:=fMessageQue.GetMessage;

        BroadcastData:=TBroadcastData.Create;
        BroadcastData.LogicalName:=lmessage.messageheader.LogicalDestination;
        BroadcastData.Line:=StrToInt(lmessage.messageheader.Line);
        BroadcastData.TP:=lmessage.messageheader.TP;
        BroadcastData.BodyNo:=lmessage.messageheader.BodyNumber;
        if not tryStrToInt(lmessage.messageheader.SeqNumber,BroadcastData.SeqNo) then
          BroadcastData.SeqNo:=0;
        BroadcastData.BroadcastType:=TBroadcastType(FindString(string(lmessage.messageheader.ProcessType),SBroadcastType));
        BroadcastData.Broadcast:=AnsiString(lmessage.messagedata.RawBC);

        FBroadcast (self, BroadcastData, candelete);

        if candelete then
          fMessageQue.DeleteMessage(lmessage);

        lmessage.Free;
      end
      else
        SendError('No Broadcast receive callback assigned');
    end;
  end;
end;

end.
