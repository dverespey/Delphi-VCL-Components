{
     GALCTalker.pas
     Interface to GALC for send

     Author: David Verespey
     Date:   04/05/05

     UPDATES:


}
unit GALCTalker;

interface

uses
  SysUtils, Classes, IdBaseComponent, IdComponent, IdTCPClient, IdContext, IdException, IdGlobal, GALC;

type
  // Communication Records
  //
  //  Write Message
  //
  TWriteBlock = packed record
                  LogicalDestination     : array [1..6] of char;
                  LogicalBase            : array [1..6] of char;
                  Serial                 : array [1..4] of char;
                  Mode                   : array [1..1] of char;
                  Length                 : array [1..5] of char;
                  ProcessType            : array [1..2] of char;
                  ProcessResult          : array [1..2] of char;
  end;

  TWriteData = packed record
                  WriteData              : array [1..32768] of char;
  end;
  //  Reply Message
  //
  TReplyBlock = packed record
                  LogicalDestination     : array [1..6] of char;
                  LogicalBase            : array [1..6] of char;
                  Serial                 : array [1..4] of char;
                  Mode                   : array [1..1] of char;
                  Length                 : array [1..5] of char;
                  ProcessType            : array [1..2] of char;
                  ProcessResult          : array [1..2] of char;
  end;

  TReplyData = packed record
                  ReplyData              : array [1..32768] of char;
  end;

  TGALCTalker = class(TGALC)
  private
    // tracking point info
    fLogicalName: string;
    ftransmissionbase:string;

    // Socket info
    fTCPClient:TIdTCPClient;
    fRetryTimeout:integer;

    // IdTCPClient Callbacks
    procedure TCPServerConnect(Sender: TObject);
    procedure TCPServerDisconnect(Sender: TObject);
    procedure SendException (ErrorMsg:string);
  protected
    // Protected declarations
    fReply    : TReplyProc;    // when a reply occurs
    procedure SetEnabled(enabled:boolean); override;
    procedure SetGALCPort(galcport:integer); override;
    procedure SetGALCIPAddr(galcipaddr:string);
    procedure InitPacketSeq; override;
  public
    // Public declarations
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;

    function SendMessage(sendmsg:string):boolean;
  published
    // Published declarations
    property RetryTimeout:integer
    read fRetryTimeout
    write fRetryTimeout;

    property GALCIPAddr:string
    read fGALCIPAddr
    write SetGALCIPaddr;

    property LogicalName:string         // limited to six characters
    read fLogicalName
    write fLogicalName;

    property TransmissionBase:string    // limited to six charaters
    read ftransmissionbase
    write ftransmissionbase;

    property OnReply : TReplyProc      // GALC Reply Message
    read fReply
    write fReply;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('GALC Tools', [TGALCTalker]);
end;

////////////////////////////////////////////////////////////////////////////////
//  Client Callbacks
//
//  Send status info to component owner and
//
//
////////////////////////////////////////////////////////////////////////////////
procedure TGALCTalker.TCPServerConnect(Sender: TObject);
begin
  InitPacketSeq;
  fReceiveErrorCount:=0; //timeout retry count if things arn't working
	if (Assigned (FConnect)) then
  	FConnect (self, 'GALC Connected from ('+GALCIPAddr+')');
  fConnected:=TRUE;
end;

procedure TGALCTalker.TCPServerDisconnect(Sender: TObject);
begin
	if (Assigned (FConnect)) then
  	FDisconnect (self, 'GALC Disconnect from ('+GALCIPAddr+')');
  fConnected:=FALSE;
end;

procedure TGALCTalker.SendException (ErrorMsg:string);
begin
  if (Assigned (FError)) then
    FError (self, ErrorMsg);
end;

////////////////////////////////////////////////////////////////////////////////
//
//  Talker
//
//
//
////////////////////////////////////////////////////////////////////////////////
constructor TGALCTalker.Create(AOwner: TComponent);
begin
	inherited Create(AOwner);

  //  Init
  //
  fGALCRetryCount:=5;
  fRetryTimeout:=5000;

  fTCPClient:=TIdTCPClient.Create(nil);
  fTCPClient.Port:=fGALCPort;
  fTCPClient.Host:=fGALCIPAddr;
  fTCPClient.ConnectTimeout:=5000; //give a bit extra time
  fTCPClient.OnConnected:=TCPServerConnect;
  fTCPClient.OnDisconnected:=TCPServerDisconnect;
  fIndyVersion:=fTCPClient.Version;
end;

destructor TGALCTalker.Destroy;
begin
  fTCPClient.Free;
  inherited Destroy;
end;

function TGALCTalker.SendMessage(sendmsg:string):boolean;
var
  writeblock:TWriteBlock;
  writedata:TWriteData;
  replyblock:TReplyBlock;
  replydata:TReplyData;
  ser,len:string;
  SendBuf, SendDataBuf, Headerbuf, Databuf:TIdBytes;
  i,retry:integer;
begin
  result:=TRUE;
  //
  // send Message and wait for reply

  try
    if fConnected then
    begin
      // Build send packet
      for i:=1 to 6 do
        writeblock.LogicalDestination[i]:=flogicalname[i];

      for i:=1 to 6 do
        writeblock.LogicalBase[i]:=fTransmissionBase[i];

      ser:=format('%.4d',[fpacketsequence]);
      for i:=1 to 4 do
        writeblock.Serial[i]:=ser[i];

      writeblock.Mode[1]:='1';

      len:=format('%.5d',[length(sendmsg)]);
      for i:=1 to 5 do
        writeblock.Length[i]:=len[i];

      writeblock.ProcessType[1]:='0';
      writeblock.ProcessType[2]:='0';
      writeblock.ProcessResult[1]:=' ';
      writeblock.ProcessResult[2]:=' ';

      //SetLength(writeblock.SendData,length(sendmsg));
      for i:=1 to length(sendmsg) do
        writeData.WriteData[i]:=sendmsg[i];

      // Send
      SendBuf:=RawToBytes(writeblock,sizeof(writeblock));
      SendDataBuf:=RawToBytes(writedata,length(sendmsg));

      retry:=1;
      repeat
        fTCPClient.Socket.WriteDirect(SendBuf);
        fTCPClient.Socket.WriteDirect(SendDataBuf);

        // GetReply
        if fTCPClient.Socket.Readable(fRetryTimeout) then
        begin

          fTCPClient.Socket.ReadBytes(HeaderBuf,sizeof(TReplyBlock));
          move(Headerbuf[0],replyblock,sizeof(TReplyBlock));

          len:=string(replyblock.Length);
          fTCPClient.Socket.ReadBytes(Databuf,StrToInt(len));
          move(Databuf[0],replydata.ReplyData,StrToInt(len));

          // Check serial number
          if string(writeblock.Serial) = string(replyblock.Serial) then
          begin
            // Use Process result to determine if it went ok and update fields
            if replyblock.ProcessResult[1] <> '7' then
            begin
              // If a good reply then update to next packet
              UpdatePacketSeq;

              // Send Reply
              if assigned(fReply) then
              begin
                fReply(self, string(replyblock.ProcessResult), string(replydata.replydata));
              end;

              // exit retry loop
              break;
            end;
          end
          else
          begin
            // serial failure
            INC(retry);
          end;
        end
        else
        begin
          // timeout failure
          INC(retry);
        end;
      until retry > fGALCRetryCount;

      if retry > fGALCRetryCount then
      begin
        if (sizeof(Headerbuf)=0) or (sizeof(Databuf)=0) then
        begin
            SendException('Send error, no reply from GALC');
        end
        else
        begin
          // Send Failure info
          if string(writeblock.Serial) <> string(replyblock.Serial) then
          begin
            SendException('Send error, packet serial number invalid expected('+string(writeblock.Serial)+'), received('+string(replyblock.Serial)+')');
          end;

          if replyblock.ProcessResult[1] = '7' then
          begin
            SendException('GALC responded with data no good, Process Result('+string(replyblock.ProcessResult)+')');
          end;
        end;
        result:=FALSE;
      end;
    end
    else
    begin
      SendException('Send error, not connected to GALC');
      result:=FALSE;
    end;
  except
    on e:EIdConnClosedGracefully do
    begin
      fTCPClient.Disconnect;
      exit;
    end;
    on e:exception do
    begin
      SendException('Exception on client send, '+e.Message);
      result:=FALSE;
    end;
  end;
end;

procedure TGALCTalker.SetEnabled(enabled:boolean);
begin
  //  Connect to GALC for send
  //
  try
    if enabled and (not fTCPClient.Connected) then
    begin
      fTCPClient.Connect;
    end;
    if (not enabled) and fTCPClient.Connected then
    begin
      fTCPClient.Disconnect;
    end;
    fenabled:=enabled;
  except
    on e:exception do
    begin
      SendException('Exception on client enable, '+e.Message);
    end;
  end;
end;

procedure TGALCTalker.SetGALCIPAddr(galcipaddr:string);
begin
  //  Set Socket IP
  //
  try
    fGALCIPAddr:=galcipaddr;
    if assigned(fTCPClient) then
    begin
      if fTCPClient.Connected then
      begin
        fTCPClient.Disconnect;
        fTCPClient.Host:=GALCIPAddr;
        fTCPClient.Connect
      end
      else
        fTCPClient.Host:=galcipaddr;
    end;
  except
    on e:exception do
    begin
      SendException('Exception on IP Addr change for TCP Client, '+e.Message);
    end;
  end;
end;

procedure TGALCTalker.SetGALCPort(galcport:integer);
begin
  //  Set Socket port number
  //
  try
    fGALCIPAddr:=galcipaddr;
    if assigned(fTCPClient) then
    begin
      if fTCPClient.Connected then
      begin
        fTCPClient.Disconnect;
        fTCPClient.Port:=galcport;
        fTCPClient.Connect
      end
      else
        fTCPClient.Port:=galcport;
    end;
  except
    on e:exception do
    begin
      SendException('Exception on port change for TCP Client, '+e.Message);
    end;
  end;
end;

procedure TGALCTalker.InitPacketSeq;
begin
  fPacketSequence:=0;
end;

end.
