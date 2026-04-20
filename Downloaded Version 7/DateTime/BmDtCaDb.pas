unit BmDtCaDb;

(******************************************************************************
TBmDbCalendar

Derived from
    tBmCalendar

Properties
    DataSource, DataField : Database informations
    ReadOnly : Can modify field

Author name=BOURMAD Mehdi
Author E-mail=bourmad@multimania.com
Author URL=www.multimania.com/bourmad
******************************************************************************)

interface

uses
  SysUtils, WinTypes, WinProcs, Messages, Classes, Graphics, Controls,
  Dialogs, Forms, StdCtrls, Buttons, Db, DbCtrls, DbTables,
  BmDtCal, BmDtMisc;

type
  TBmDbCalendar = class(TBmCalendar)
  private
    FDataLink: TFieldDataLink;
    FCanvas: TControlCanvas;
    procedure DataChange(Sender: TObject);
    function GetDataField: string;
    function GetDataSource: TDataSource;
    function GetField: TField;
    function GetReadOnly: Boolean;
    procedure SetDataField(const Value: string);
    procedure SetDataSource(Value: TDataSource);
    procedure SetReadOnly(Value: Boolean);
    procedure CMExit(var Message: TCMExit); message CM_EXIT;
  protected
    function GetDate: TDateTime;
    procedure SetDate(dtArg: TDateTime);
    procedure DateChange(Sender: TObject);
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Field: TField read GetField;
    property Date: TDateTime read GetDate write SetDate;
  published
    property DataField: string read GetDataField write SetDataField;
    property DataSource: TDataSource read GetDataSource write SetDataSource;
    property ReadOnly: Boolean read GetReadOnly write SetReadOnly default False;
  end;

implementation

{-------------------------------------------------------------}
{-------------------- TBmDbCalendar --------------------------}
{-------------------------------------------------------------}
constructor TBmDbCalendar.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FDataLink := TFieldDataLink.Create;
  FDataLink.Control := Self;
  FDataLink.OnDataChange := DataChange;
  OnDateChange := DateChange;
  {$IFDEF WIN32}
  ControlStyle := ControlStyle + [csReplicatable];
  {$ENDIF}
end;

destructor TBmDbCalendar.Destroy;
begin
  FDataLink.Free;
  FDataLink := nil;
  FCanvas.Free;
  inherited Destroy;
end;

procedure TBmDbCalendar.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if (Operation = opRemove) and (FDataLink <> nil) and
     (AComponent = DataSource) then DataSource := nil;
end;

function TBmDbCalendar.GetDate: TDateTime;
begin
  GetDate := inherited Date;
end;

procedure TBmDbCalendar.SetDate(dtArg: TDateTime);
begin
  inherited SetDate(dtArg);
  if FDataLink.DataSet.CanModify
  and (FDataLink.Field.AsDateTime <> dtArg)
  then begin
    if dtArg<>0
      then FDataLink.Field.AsDateTime := dtArg
      else FDataLink.Field.Clear;
    FDataLink.Modified;
  end;
end;

procedure TBmDbCalendar.DateChange(Sender: TObject);
var
  aDate : tDateTime;
begin
  if FDataLink.Field <> nil then
  begin
    aDate := GetDate;
    FDataLink.Edit;
    SetDate (aDate);
  end;
end;

procedure TBmDbCalendar.DataChange(Sender: TObject);
begin
  if FDataLink.Field <> nil then
  begin
    inherited Date := FDataLink.Field.AsDateTime;
  end;
end;

procedure TBmDbCalendar.CMExit(var Message: TCMExit);
begin
  FDataLink.UpdateRecord;
  inherited;
end;

function TBmDbCalendar.GetDataSource: TDataSource;
begin
  Result := FDataLink.DataSource;
end;

procedure TBmDbCalendar.SetDataSource(Value: TDataSource);
begin
  FDataLink.DataSource := Value;
end;

function TBmDbCalendar.GetDataField: string;
begin
  Result := FDataLink.FieldName;
end;

procedure TBmDbCalendar.SetDataField(const Value: string);
begin
  FDataLink.FieldName := Value;
end;

function TBmDbCalendar.GetReadOnly: Boolean;
begin
  Result := FDataLink.ReadOnly;
end;

procedure TBmDbCalendar.SetReadOnly(Value: Boolean);
begin
  FDataLink.ReadOnly := Value;
end;

function TBmDbCalendar.GetField: TField;
begin
  Result := FDataLink.Field;
end;

end.

