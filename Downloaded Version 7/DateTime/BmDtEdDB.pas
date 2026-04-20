unit BmDtEdDB;

(******************************************************************************
TBmDbDateEdit

Derived from
    tBmDateEdit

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
  Dialogs, Forms, StdCtrls, Buttons, Db, DbCtrls, DbTables, BmDtEdit, BmDtMisc;

type
  TBmDbDateEdit = class(TBmDateEdit)
  private
    FDataLink: TFieldDataLink;
    FCanvas: TControlCanvas;
    FAlignment: TAlignment;
    FFocused: Boolean;
    procedure DataChange(Sender: TObject);
    procedure EditingChange(Sender: TObject);
    function GetDataField: string;
    function GetDataSource: TDataSource;
    function GetField: TField;
    function GetReadOnly: Boolean;
    procedure SetDataField(const Value: string);
    procedure SetDataSource(Value: TDataSource);
    procedure SetFocused(Value: Boolean);
    procedure SetReadOnly(Value: Boolean);
    procedure UpdateData(Sender: TObject);
    procedure WMCut(var message: TMessage); message WM_CUT;
    procedure WMPaste(var message: TMessage); message WM_PASTE;
    procedure CMEnter(var Message: TCMEnter); message CM_ENTER;
    procedure CMExit(var Message: TCMExit); message CM_EXIT;
  protected
    function GetDate: TDateTime;
    procedure SetDate(dtArg: TDateTime);
    procedure ClearDate;
    procedure Change; override;
    procedure KeyPress(var Key: char); override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
{$IFDEF VER92} {C++Builder 1}
    procedure Loaded;
{$ELSE}
{$IFDEF VER110} {C++Builder 3}
    procedure Loaded;
{$ELSE}
    procedure Loaded; override;
{$ENDIF}
{$ENDIF}
    property Field: TField read GetField;
    property Date: TDateTime read GetDate write SetDate;
  published
    property DataField: string read GetDataField write SetDataField;
    property DataSource: TDataSource read GetDataSource write SetDataSource;
    property ReadOnly: Boolean read GetReadOnly write SetReadOnly default False;
  end;

implementation

{-------------------------------------------------------------}
{-------------------- TBmDbDateEdit --------------------------}
{-------------------------------------------------------------}
constructor TBmDbDateEdit.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  inherited ReadOnly := True;
  FDataLink := TFieldDataLink.Create;
  FDataLink.Control := Self;
  FDataLink.OnDataChange := DataChange;
  FDataLink.OnEditingChange := EditingChange;
  FDataLink.OnUpdateData := UpdateData;
end;

destructor TBmDbDateEdit.Destroy;
begin
  FDataLink.Free;
  FDataLink := nil;
  FCanvas.Free;
  inherited Destroy;
end;

procedure TBmDbDateEdit.Loaded;
begin
  inherited Loaded;
  if (csDesigning in ComponentState)
    then DataChange(Self);
end;

procedure TBmDbDateEdit.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if (Operation = opRemove) and (FDataLink <> nil) and
     (AComponent = DataSource) then DataSource := nil;
end;

function TBmDbDateEdit.GetDate: TDateTime;
begin
  GetDate := inherited Date;
end;

procedure TBmDbDateEdit.SetDate(dtArg: TDateTime);
begin
  inherited SetDate(dtArg);
  if dtArg<>FDataLink.Field.AsDateTime
  then begin
    FDataLink.Edit;
    if dtArg<>0
      then FDataLink.Field.AsDateTime := dtArg
      else FDataLink.Field.Clear;
    FDataLink.Modified;
  end;
end;

procedure TBmDbDateEdit.ClearDate;
begin
  if not FDataLink.Field.IsNull then
  begin
    FDataLink.Field.Clear;
    FDataLink.Modified;
  end;
end;

procedure TBmDbDateEdit.KeyPress(var Key: char);
var
  Res : LongInt;
  SelDeb,
  SelFin : Word;
begin
  if FDataLink.DataSet.CanModify
  then begin
    if (FDataLink.Field <> nil) and not FDataLink.Field.IsValidChar(Key)
    then begin
      MessageBeep(0);
      Key := #0;
    end;

    case Key of
      ^H, ^V, ^X,
      '0'..'9': begin
                    Res := Perform (em_GetSel, 0, 0);
                    SelDeb := LoWord (Res);
                    SelFin := HiWord (Res);
                    FDataLink.Edit;
                  {$IFNDEF WIN32}
                    Perform (em_SetSel, 0, MakeLong(SelDeb, SelFin));
                  {$ELSE}
                    Perform (em_SetSel, SelDeb, SelFin);
                  {$ENDIF}
                end;
      #27     : begin
                  inherited SetDateCorrect(True);
                  FDataLink.Reset;
                  SelectAll;
                  Key := #0;
                end;
    end;
  end;

  inherited KeyPress(Key);
end;

procedure TBmDbDateEdit.KeyDown(var Key: Word; Shift: TShiftState);
begin
  {handle shortcuts}
  if FDataLink.Editing
    then inherited KeyDown(Key, Shift)
  else
  begin
    if (Key <> ShortCuts.BtnClear) and
       (Key <> ShortCuts.BtnPopup) and
       (Key <> ShortCuts.BtnValidate)
    then inherited KeyDown(Key, Shift);
  end;

  if (Key = VK_DELETE) or ((Key = VK_INSERT) and (ssShift in Shift))
  and FDataLink.DataSet.CanModify
    then FDataLink.Edit;
end;

procedure TBmDbDateEdit.SetFocused(Value: Boolean);
begin
  if FFocused <> Value then
  begin
    FFocused := Value;
    if (FAlignment <> taLeftJustify)
      then Invalidate;
{    FDataLink.Reset;   {comment, because raise problem when clear a date}
  end;
end;

procedure TBmDbDateEdit.Change;
begin
  FDataLink.Modified;
  inherited Change;
end;

procedure TBmDbDateEdit.DataChange(Sender: TObject);
begin
  if Assigned(FBtnClear)
    then FBtnClear.Enabled := FDataLink.Active;
  if (Assigned(FBtnPopup)) and (doCanPopup in Options)
    then FBtnPopup.Enabled := FDataLink.Active;
  if Assigned(FBtnValidate)
    then FBtnValidate.Enabled := FDataLink.Active;

  if FDataLink.Field <> nil then
  begin
    if FAlignment <> FDataLink.Field.Alignment then
    begin
      Text := '';  {forces update}
      FAlignment := FDataLink.Field.Alignment;
    end;

    if FDataLink.Field.AsDateTime = 0
    then Text := ''
    else begin
      inherited Date := FDataLink.Field.AsDateTime;
    end;
  end
  else begin
    FAlignment := taLeftJustify;
    MaxLength := 0;
    if csDesigning in ComponentState
      then Text := Name
    else Text := '';
  end;


  if FDataLink.Editing
  then begin
    {Transform date to number before edit necessary if
     the cursor is already on the edit box}
    if Focused
      then DateToNum;
  end;
end;

procedure TBmDbDateEdit.EditingChange(Sender: TObject);
begin
  inherited ReadOnly := not FDataLink.Editing;
end;

procedure TBmDbDateEdit.UpdateData(Sender: TObject);
begin
  if FDataLink.DataSet.CanModify
  and (FDataLink.Field.AsDateTime<>Date)
  and FDataLink.Edit
  then begin
    try
      DoDate;
      if (Date <> 0)
      then begin
        SetDate(StrToDate(Text));
        SetDateCorrect(True);
      end
      else begin
        ClearDate;
        SetDateCorrect(True);
      end;
    except
      Text := DateToStr(Date);
      DateToNum;
      SetDateCorrect(False);
      SelectAll;
      SetFocus;
      raise;
    end;
  end
  else begin
    Date := FDataLink.Field.AsDateTime;
    Text := DateToStr(Date);
  end;
end;

procedure TBmDbDateEdit.WMPaste(var message: TMessage);
begin
  if FDataLink.DataSet.CanModify
    then FDataLink.Edit;
  inherited;
end;

procedure TBmDbDateEdit.WMCut(var message: TMessage);
begin
  if FDataLink.DataSet.CanModify
    then FDataLink.Edit;
  inherited;
end;

procedure TBmDbDateEdit.CMEnter(var Message: TCMEnter);
begin
  SetFocused(True);
  inherited;
end;

procedure TBmDbDateEdit.CMExit(var Message: TCMExit);
begin
  inherited;
  if DateCorrect
  then begin
    FDataLink.UpdateRecord;
    SetFocused(False);
  end;
end;

function TBmDbDateEdit.GetDataSource: TDataSource;
begin
  Result := FDataLink.DataSource;
end;

procedure TBmDbDateEdit.SetDataSource(Value: TDataSource);
begin
  FDataLink.DataSource := Value;
end;

function TBmDbDateEdit.GetDataField: string;
begin
  Result := FDataLink.FieldName;
end;

procedure TBmDbDateEdit.SetDataField(const Value: string);
begin
  FDataLink.FieldName := Value;
end;

function TBmDbDateEdit.GetReadOnly: Boolean;
begin
  Result := FDataLink.ReadOnly;
end;

procedure TBmDbDateEdit.SetReadOnly(Value: Boolean);
begin
  FDataLink.ReadOnly := Value;
end;

function TBmDbDateEdit.GetField: TField;
begin
  Result := FDataLink.Field;
end;

end.

