unit BmDtPop;

(******************************************************************************
tBmDtCalPop

This form unit is used by the BmDateEdit component.

Author name=BOURMAD Mehdi
Author E-mail=bourmad@multimania.com
Author URL=www.multimania.com/bourmad
******************************************************************************)

interface

uses
  SysUtils, WinTypes, WinProcs, Messages, Classes, Graphics, Controls,
  Dialogs, Forms, StdCtrls, ExtCtrls,
  BmDtCal, BmDtFunc, BmDtMisc;

type
  tBmDtCalPop = class(TForm)
    Calendar: TBmCalendar;
    procedure FormShow(Sender: TObject);
    procedure CalendarKeyCancel(Sender: TObject);
    procedure CalendarKeyEnter(Sender: TObject);
    procedure CalendarDateClick(Sender: TObject);
    procedure CalendarKillFocus(Sender: TObject);
  private
    procedure ClosePopup;
    procedure WMMouseActivate(var Message: TWMActivate); Message WM_MOUSEACTIVATE;
    procedure WMGetDlgCode(var Message: TWMGetDlgCode); message WM_GETDLGCODE;
  protected
  public
    MemorizedDate : tDateTime;
    aDateParent: tWinControl;
    cancel: boolean;
    constructor Create(AOwner: TComponent); override;
  end;

implementation

uses
  BmDtEdit;

{$R *.DFM}

{************************** Create ************************}
constructor tBmDtCalPop.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  if assigned(aOwner)
  and (aOwner is tWinControl)
  then begin
    aDateParent := aOwner as tWinControl;
    Parent := aDateParent.Parent;
  end
  else begin
    aDateParent := nil;
    Parent := nil;
  end;
  Calendar.ShowCancel := true;
end;

procedure tBmDtCalPop.FormShow(Sender: TObject);
var
  RectPlace  : tRect;
  nPoint, ptUpper, ptLower: TPoint;
begin
  Calendar.SetIdealSize;
  {Initialize form Height & Width based on Font }
  {Dynamically set the size and position}
  if assigned(aDateParent)
  then begin
    RectPlace := aDateParent.ClientRect;

    PtUpper.X := RectPlace.Left;
    PtUpper.Y := RectPlace.Top;
    PtUpper := aDateParent.ClientToScreen(PtUpper);
    PtLower.X := RectPlace.Right;
    PtLower.Y := RectPlace.Bottom;
    PtLower := aDateParent.ClientToScreen(PtLower);
    {if too far down, pop the calendar above the control}
    if PtUpper.X + 1 + Width > Screen.Width
      then nPoint.X := Screen.Width - Width - 1
      else nPoint.X := PtUpper.X + 1;
    if PtLower.Y + 1 + Height > Screen.Height
      then nPoint.Y := ptUpper.Y - Height
      else nPoint.Y := PtLower.Y + 1;

{    SetBounds (nPoint.X, nPoint.Y,
               Width-ClientWidth+Calendar.Width,
               Height-ClientHeight+Calendar.Height);}
    Left := nPoint.X;
    Top := nPoint.Y;
    ClientWidth := Calendar.Width;
    ClientHeight := Calendar.Height;
  end
  else begin
    ClientWidth := Calendar.Width;
    ClientHeight := Calendar.Height;
  end;
  cancel := false;
  MemorizedDate := Calendar.Date;
end;

procedure tBmDtCalPop.ClosePopup;
begin
  Close;
  if Cancel
  then begin
    ModalResult := mrCancel;
    Calendar.Date := MemorizedDate;
  end
  else
    ModalResult := mrOk;
end;

{********************** WMMouseActivate *******************
 ***  These functions hide calendar when it loose focus ***
 **********************************************************}
procedure tBmDtCalPop.WMMouseActivate(var Message: TWMActivate);
begin
  inherited;
  Message.Result := MA_NOACTIVATE;
end;

procedure tBmDtCalPop.WMGetDlgCode(var Message: TWMGetDlgCode);
begin
  Message.Result := DLGC_WANTARROWS;
end;

procedure tBmDtCalPop.CalendarKeyCancel(Sender: TObject);
begin
  Cancel := true;
  ClosePopup;
end;

procedure tBmDtCalPop.CalendarKeyEnter(Sender: TObject);
begin
  Cancel := false;
  ClosePopup;
end;

procedure tBmDtCalPop.CalendarDateClick(Sender: TObject);
begin
  Cancel := false;
  ClosePopup;
end;

procedure tBmDtCalPop.CalendarKillFocus(Sender: TObject);
begin
{  Cancel := false;}
  if Visible
    then ClosePopup;
end;

end.
