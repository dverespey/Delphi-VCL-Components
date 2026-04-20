unit BmDtEdit;

(******************************************************************************
TBmDateEdit

Derived from
    tCustomEdit

Properties
  Not published
    DateCorrect      : boolean read FDateCorrect;
    DayArray         : array which contains all days names
    MonthArray       : array which contains all monthes names
    ValidDates       : List of valid dates (read only)
  Published
    Align,
    AutoSize,
    BorderStyle,
    Color,
    Enabled,
    Font,
    ParentFont,
    TabOrder,
    TabStop          : inherited from tCustomEdit
    BevelInner,
    BevelOuter       : properties for popup calendar
    ButtonDateStyle  : style of popup button (drop down or calendar)
    ButtonStyle      : select button style (new, win31, autodetect)
    CenturyThreshold : value when a date is set to next century (when UseThreshold is true)
    ColorCalendar    : Colors for the popup calendar (title, arrows, dates, ...)
      ColorArrow     : Color for arrow buttons of calendar
      ColorDates     : Color for dates of calendar
      ColorTitle     : Color for title of calendar
      ColorValid     : Color for valid dates of calendar
      ColorWeekEnd   : Color for week-end dates of calendar
    ColorError       : Color when date isn't correct
    Date             : Selected date as DateTime
    DateFormat       : Choose between short or long date format
    DayNames         : Names of each days
    FlatStyle        : If true, edit control is displayed flat
    KeyRepeat        : Delay when a key is repeated
    MonthNames       : Names of each monthes
    OnlyMonth        : If set to true, can select month without days.
    OnlyValidDates   : If set to true, only valid dates are allowed. Others are grayed
    Options          : Misc. options for DateEdit component
      ButtonTabStop  : choose if buttons are TabStop
      CanClear       : show (or hide) clear button
      CanPopup       : enable (or disable) popup calendar button
      CanValidate    : Show (or hide) validate button
      EmptyAsToday   : If true (and canclear is false), empty date is "today"
      FocusOnError   : If date is invalid, keep focus or not
      IsMasked       : choose if you want to use mask-edit for input
      IsModal        : choose if you want a modal popup calendar (or not)
      NumWeek        : If true, display week number on popup calendar
      PopupToday     : If true, popup calendar always start with today's date
      ShowToday      : Show today button in the calendar.
      ShowCancel     : Show cancel button in the calendar.
    ShortCuts        : ShortCuts for buttons (Clear, Popupand Validate)
      BtnClear       : Shortcut key for Clear button
      BtnPopup       : Shortcut key for Popup button
      BtnValidate    : Shortcut key for Validate button
    StartOfWeek      : First day of week
    StartOfWeekEnd   : First day of week-end: saturday, or thursday for musulmans
    Text             : Selected date as String
    TrackStyle       : Choose how to show mouse tracking (draw button, ellipse, ...)
    UseThreshold     : Use CenturyThreshold value for assign a date to next centure (or not)
    WeekEndDays      : Number of days in a week-end: 1 or 2, or more if you want!

procedures
    AddValidDate     : Add a ValidDate
    DateInList       : Check if a date is in ValidDates list
    ClearValidDates  : Clear ValidDates list
    ClearDate        : Clear date
    PopupCalendar    : Popup the calendar
    SetDateCorrect   : Set if entered date is correct (change drawing color)
    AfterClick       : function calling OnAfterClick event;
    ValidateDate     : Function calling OnValidateClick event.

events
    OnChange,
    OnEnter,
    OnExit,
    OnKeyDown,
    OnKeyPress,
    OnKeyUp          : inherited from tCustomEdit
    OnAfterClick     : When a user click for select a date.
    OnDrawTrack      : When draw mouse tracking
    OnValidateClick  : Used for validate an entered date.
    AfterNewMonth    : After changing month
    BeforeNewMonth   : Before changing month


Author name=BOURMAD Mehdi
Author E-mail=bourmad@multimania.com
Author URL=www.multimania.com/bourmad
******************************************************************************)

interface

uses
  Clipbrd,
  Dialogs,

  SysUtils, WinTypes, WinProcs, Messages,
  Buttons, Classes, Controls,
  ExtCtrls, Forms, Graphics, Menus, StdCtrls,
  BmDtMisc, BmDtFunc, BmDtPop;

type
{******************** BmDateEdit Component *************************}
  TBmDateEdit = class(TCustomEdit)
  private
    //FAbout: TAboutMeProperty;
    FAlignment: TAlignment;
    FBevelInner: tPanelBevel;
    FBevelOuter: tPanelBevel;
    FBtnDateStyle: tDateBtnStyle;
    FBtnStyle: tButtonStyle;
    {FCanvas MUST be a global variable}
    FCanvas: TControlCanvas;
    FCenturyThreshold: byte;
    FColorCalendar: TCalendarColors;
    FColorError,
    FColorNormal: TColor;
    FDate: TDateTime;
    FDateCorrect: boolean;
    FDateFormat: TDateFormat; 
    FDayName: TDayName;
{$IFNDEF BMSUITE_OLD}
    FFlatStyle: boolean;
{$ENDIF}
    FKeyRepeat: Word;
    FDayArray: TDayArray;
    FMonthArray: TMonthArray;
    FMonthName: TMonthName;
    FOnlyMonth: Boolean;
    FOnlyValidDates: Boolean;
    FStartOfWeek,
    FStartOfWeekEnd: TDayOfWeek;
    FTrackStyle : TTrackStyle;
    FWeekEndDays: Byte;
    FNewShortDateFormat: string;
    FOnAfterClick,
    FOnValidated: TNotifyEvent;
    FOnDrawTrack : TDrawTrackEvent;
    FOptions: tDateOptions;
    FShortCuts: TButtonsShortCut;
    FUseThreshold: Boolean;
    FrmCalendar: tBmDtCalPop;
    FBeforeNewMonth: TNewMonthEvent;
    FAfterNewMonth: TNewMonthEvent;
{$IFNDEF BMSUITE_OLD}
    FMouseInControl: Boolean;
{$ENDIF}
  protected
    FBtnPopup,
    FBtnValidate,
    FBtnClear: tBitBtn;
    Procedure ClosePopFct (Sender: TObject; var Action: TCloseAction);
    procedure CreateFormCalendar;
    procedure InitFormCalendar;
    function RemoveChr (aChar: Char; aStr: String): String;
    function PadDate (aStr: String): String;
    function InterPretDate (TextDate: string): string;
    function NumToDate : String;
    procedure DateToNum;
    procedure DayNameChange(ADayName : TObject);
    procedure MonthNameChange(AMonthName : TObject);
    function GetDayArray: PDayArray;
    function GetMonthArray: PMonthArray;
    function GetValidDates: tStringList;
    function GetTextMargins: TPoint;
    procedure SetAlignment(value: TAlignment);
    procedure SetBevelInner(Value: TPanelBevel);
    procedure SetBevelOuter(Value: TPanelBevel);
    procedure SetBtnDateStyle (value: tDateBtnStyle);
    procedure SetBtnStyle (value: tButtonStyle);
    procedure SetDate(value: TDateTime);
    procedure SetDateFormat (value: TDateFormat);
    procedure SetTextFromDate;
{$IFNDEF BMSUITE_OLD}
    procedure SetFlatStyle (value: boolean);
{$ENDIF}
    procedure SetKeyRepeat (value: word);
    procedure SetOnlyMonth (value: boolean);
    procedure SetOnlyValidDates (value: boolean);
    procedure SetTrackStyle(Value : TTrackStyle);
    procedure SetOptions (value: tDateOptions);
    procedure SetStartOfWeek(Value: TDayOfWeek);
    procedure SetStartOfWeekEnd(Value: TDayOfWeek);
    procedure SetWeekEndDays (value: byte);
{$IFNDEF BMSUITE_OLD}
    procedure RedrawBorder (const Clip: HRGN);
    procedure WMNCPaint (var Message: TMessage); message WM_NCPAINT;
    procedure WMSetFocus (var Message: TWMSetFocus); message WM_SETFOCUS;
    procedure WMKillFocus (var Message: TWMKillFocus); message WM_KILLFOCUS;
    procedure CMMouseEnter (var Message: TMessage); message CM_MOUSEENTER;
    procedure CMMouseLeave (var Message: TMessage); message CM_MOUSELEAVE;
{$ENDIF}
    procedure CMEnabledChanged(var Message: TMessage); message CM_ENABLEDCHANGED;
    procedure WMSize(var message: TWMSize); message WM_SIZE;
    procedure WMPaint(var Message: TWMPaint); message WM_PAINT;
    procedure KeyPress(var Key: char); override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure DoEnter; override;
    procedure DoExit; override;
    procedure FireBeforeNewMonthEvent(Sender: TObject; FromDate, TillDate: TDateTime);
    procedure FireAfterNewMonthEvent(Sender: TObject; FromDate, TillDate: TDateTime);
    procedure FireOnDrawTrack(Sender : TObject; Canvas : tCanvas; TrackRect : tRect; IsUp : Boolean);
  public
    procedure Loaded; override;
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure CreateParams(var Params: TCreateParams); override;
    function DateInList(dt: TDateTime): Boolean;
    procedure AddValidDate(dt: TDateTime);
    procedure ClearValidDates;
    procedure ClearDate(Sender: TObject); virtual;
    procedure PopupCalendar(Sender: TObject); virtual;
    procedure SetDateCorrect(pValue: boolean);
    procedure AfterClick(Sender: TObject);
    procedure ValidateDate(Sender: TObject);
    procedure DoDate;
{    procedure DoEdit;}
    {properties}
    property DateCorrect: boolean read FDateCorrect;
    property DayArray: PDayArray read GetDayArray;
    property MonthArray: PMonthArray read GetMonthArray;
    property ValidDates: tStringList read GetValidDates;
  published
    {properties}
    property Align;
    property AutoSize;
    property BorderStyle;
    property Color;
    property Enabled;
    property Font;
    property ParentFont;
    property TabOrder;
    property TabStop;
    //property About: TAboutMeProperty read FAbout write FAbout;
    {actually, Alignment doesn't works correctly}
    property Alignment: TAlignment read FAlignment write SetAlignment default taLeftJustify;
    property BevelInner: tPanelBevel read FBevelInner write SetBevelInner default bvNone;
    property BevelOuter: tPanelBevel read FBevelOuter write SetBevelOuter default bvRaised;
    property ButtonDateStyle: tDateBtnStyle read FBtnDateStyle write SetBtnDateStyle default btsCalendar;
    property ButtonStyle: tButtonstyle read FBtnStyle write SetBtnStyle default bsAutodetect;
    property CenturyThreshold: byte read FCenturyThreshold write FCenturyThreshold default 50;
    property ColorCalendar: tCalendarColors read FColorCalendar write FColorCalendar;
    property ColorError: tColor read FColorError write FColorError default clRed;
    property Date: TDateTime read FDate write SetDate;
    property DateFormat: tDateFormat read FDateFormat write SetDateFormat default dtfShort;
    property DayNames: TDayName read FDayName write FDayName;
{$IFNDEF BMSUITE_OLD}
    property FlatStyle: boolean read FFlatStyle write SetFlatStyle default false;
{$ENDIF}
    property KeyRepeat: Word read FKeyRepeat write SetKeyRepeat default 100;
    property MonthNames: TMonthName read FMonthName write FMonthName;
    property OnlyMonth: boolean read FOnlyMonth write SetOnlyMonth default false;
    property OnlyValidDates: boolean read FOnlyValidDates write SetOnlyValidDates default false;
    property Options: tDateOptions read FOptions write SetOptions;
    property ShortCuts: TButtonsShortCut read FShortCuts write FShortCuts;
    property StartOfWeek: TDayOfWeek read FStartOfWeek write SetStartOfWeek default 1;
    property StartOfWeekend: TDayOfWeek read FStartOfWeekEnd write SetStartOfWeekEnd default 6;
    property TrackStyle : TTrackStyle read FTrackStyle write SetTrackStyle default tsButton;
    property UseThreshold: Boolean read FUseThreshold write FUseThreshold default false;
    property WeekEndDays: byte read FWeekEndDays write SetWeekEndDays default 2;
    {events}
    property OnChange;
    property OnEnter;
    property OnExit;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnAfterClick: TNotifyEvent read FOnAfterClick write FOnAfterClick;
    property OnDrawTrack: TDrawTrackEvent read FOnDrawTrack write FOnDrawTrack;
    property OnValidateClick: TNotifyEvent read FOnValidated write FOnValidated;
    property AfterNewMonth: TNewMonthEvent read FAfterNewMonth write FAfterNewMonth;
    property BeforeNewMonth: TNewMonthEvent read FBeforeNewMonth write FBeforeNewMonth;
  end;

implementation

{$IFNDEF WIN32}
  {$R *.R16}
{$ELSE}
  {$R *.R32}
{$ENDIF}

{-------------------------------------------------------------}
{---------------------- TBmDateEdit --------------------------}
{-------------------------------------------------------------}
constructor TBmDateEdit.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Parent := tWinControl (aOwner);
  FrmCalendar := nil;

{$IFNDEF BMSUITE_OLD}
  ControlStyle := ControlStyle - [csFramed]; {fixes a VCL bug with Win 3.x}
{$ENDIF}  
  ControlStyle := ControlStyle - [csSetCaption]
                 {$IFDEF WIN32}+ [csReplicatable]{$ENDIF};

  FAlignment := taLeftJustify;
  FBtnDateStyle := btsCalendar;
  FBtnStyle := bsAutodetect;
  FOptions := [doButtonTabStop, doCanClear, doCanPopup,
               doIsMasked, doShowCancel, doShowToday];
  FColorError := clRed;
  FBevelInner := bvNone;
  FBevelOuter := bvRaised;
  FDateFormat := dtfShort;
{$IFNDEF BMSUITE_OLD}
  FFlatStyle := false;
{$ENDIF}
  FKeyRepeat := 100;
  FOnlyMonth := false;
  FOnlyValidDates := false;
  FStartOfWeek := 1;
  FStartOfWeekend := 6;
  FTrackStyle := tsButton;
  FUseThreshold := false;
  FCenturyThreshold := 50;
  FWeekEndDays := 2;

  FNewShortDateFormat := PadDate (RemoveChr (DateSeparator, ShortDateFormat));

  FColorCalendar := TCalendarColors.Create;
  FDayName := TDayName.Create;
  FDayName.OnChange := DayNameChange;
  FMonthName := TMonthName.Create;
  FMonthName.OnChange := MonthNameChange;
  FShortCuts := TButtonsShortCut.Create;

  SetDate(0);
  SetDateCorrect(True);

  if doCanClear in FOptions
  then begin
    FBtnClear := tBitBtn.Create (Self);
    FBtnClear.ControlStyle := FBtnClear.ControlStyle - [csSetCaption]
                              {$IFDEF WIN32}+ [csReplicatable]{$ENDIF};
    FBtnClear.Visible := True;
    FBtnClear.Parent := Self;
    DeleteObject (FBtnClear.Glyph.Handle);
    FBtnClear.Glyph.ReleaseHandle;
    FBtnClear.Glyph.Handle := LoadBitmap(hInstance, 'BTNCLEAR');
    FBtnClear.NumGlyphs := 2;
    FBtnClear.OnClick := ClearDate;
    FBtnClear.TabStop := doButtonTabStop in FOptions;
  end;

  if doCanValidate in FOptions
  then begin
    FBtnValidate := tBitBtn.Create (Self);
    FBtnValidate.ControlStyle := FBtnValidate.ControlStyle - [csSetCaption]
                                 {$IFDEF WIN32}+ [csReplicatable]{$ENDIF};
    FBtnValidate.Visible := True;
    FBtnValidate.Parent := Self;
    DeleteObject (FBtnValidate.Glyph.Handle);
    FBtnValidate.Glyph.ReleaseHandle;
    FBtnValidate.Glyph.Handle := LoadBitmap(hInstance, 'BTNVALIDATE');
    FBtnValidate.NumGlyphs := 2;
    FBtnValidate.OnClick := ValidateDate;
    FBtnValidate.TabStop := doButtonTabStop in FOptions;
  end;

  FBtnPopup := tBitBtn.Create (Self);
  FBtnPopup.ControlStyle := FBtnPopup.ControlStyle - [csSetCaption]
                            {$IFDEF WIN32}+ [csReplicatable]{$ENDIF};
  FBtnPopup.Visible := True;
  FBtnPopup.Parent := Self;
  DeleteObject (FBtnPopup.Glyph.Handle);
  FBtnPopup.Glyph.ReleaseHandle;
  FBtnPopup.Glyph.Handle := LoadBitmap(hInstance, 'BTNPOPUP');
  FBtnPopup.NumGlyphs := 2;
  FBtnPopup.OnClick := PopupCalendar;
  FBtnPopup.TabStop := doButtonTabStop in FOptions;

  CreateFormCalendar;

// disable because conflicts with BmDateFromTo...
//  Perform (WM_SIZE, SIZE_RESTORED, MAKELONG(width, height));
end;

{ create the Calendar }
procedure TBmDateEdit.Loaded;
begin
  inherited Loaded;
  FColorNormal := Font.Color;
  InitFormCalendar;
end;

procedure TBmDateEdit.CreateFormCalendar;
begin
  {Create Form}
  FrmCalendar := tBmDtCalPop.Create (nil);
end;

procedure TBmDateEdit.InitFormCalendar;
begin
  FrmCalendar.Font := Self.Font;
  FrmCalendar.Calendar.Font := Self.Font;
  FrmCalendar.aDateParent := Self;
  FrmCalendar.Calendar.Colors.Assign( ColorCalendar);
  FrmCalendar.Calendar.DayNames.Assign( DayNames);
  FrmCalendar.Calendar.MonthNames.Assign( MonthNames);
  FrmCalendar.Calendar.BeforeNewMonth := FireBeforeNewMonthEvent;
  FrmCalendar.Calendar.AfterNewMonth := FireAfterNewMonthEvent;
  FrmCalendar.Calendar.OnDrawTrack := FireOnDrawTrack;
  FrmCalendar.OnClose := ClosePopFct;
  FrmCalendar.Visible := False;
end;

Procedure TBmDateEdit.ClosePopFct (Sender: TObject; var Action: TCloseAction);
var
  aFrmCalendar: tBmDtCalPop;
begin
  aFrmCalendar := (Sender as tBmDtCalPop);
  if not aFrmCalendar.Cancel
    then SetDate (aFrmCalendar.Calendar.Date);
  ValidateDate(Sender);
{  SetFocus;}
end;

procedure TBmDateEdit.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  Params.Style := Params.Style or WS_CLIPCHILDREN;
  case FAlignment of
    taLeftJustify  : Params.Style := Params.Style or (ES_LEFT {or Es_MULTILINE});
    taRightJustify : Params.Style := Params.Style or (ES_RIGHT {or ES_MULTILINE});
    taCenter       : Params.Style := Params.Style or (ES_CENTER {or Es_MULTILINE});
  end;
end;

destructor TBmDateEdit.Destroy;
begin
  if Assigned(fBtnClear)
  then begin
    FBtnClear.Free;
    FBtnClear := nil;
  end;
  if Assigned(fBtnValidate)
  then begin
    FBtnValidate.Free;
    FBtnValidate := nil;
  end;
  if Assigned(fBtnPopup)
  then begin
    FBtnPopup.Free;
    FBtnPopup := nil;
  end;

{  ClearValidDates;     {done by FrmCalendar.Free}
  FColorCalendar.Free;
  FDayName.Free;
  FMonthName.Free;
  FrmCalendar.Free;

  FShortCuts.Free;

  inherited Destroy;
end;

(*********************************************
Show (or hide) Popup Calendar when click
*********************************************)
procedure TBmDateEdit.PopupCalendar (Sender: TObject);
begin
  Click;
  if Assigned(FrmCalendar)
  then begin
    if not FrmCalendar.Visible
    then begin
      AfterClick(Sender);
      {Transform the number in date to assign it to variables}
      DoDate;
      {check if we need to assign a date, or assign "now"}
      if (Length(Text)=0)
      or (doPopupToday in Options)
      then begin
        FrmCalendar.Calendar.Date := Now;
      end
      else
        try
          FrmCalendar.Calendar.Date := FDate
        except
          FrmCalendar.Calendar.Date := Now;
        end;
      {show modal or not ?}
      if doIsModal in FOptions
        then begin
          FrmCalendar.ShowModal;
        end
        else begin
          FrmCalendar.Show;
          SendMessage(Handle,WM_KILLFOCUS,0,0);
        end;
    end
    else begin
      FrmCalendar.Hide;
    end;
  end;
end;

(*********************************************
Clear the Date field
*********************************************)
procedure TBmDateEdit.ClearDate(Sender: TObject);
begin
  Click;
  SetDate(0);
  ValidateDate(Sender);
  SetDateCorrect(True);
  SetFocus;
end;

procedure TBmDateEdit.ValidateDate(Sender: TObject);
begin
  if Assigned(FOnValidated)
    then FOnValidated(Sender)
    else SendMessage(TWinControl(Owner).Handle, WM_NEXTDLGCTL, 0, 0);
end;

procedure TBmDateEdit.AfterClick(Sender: TObject);
begin
  if Assigned(FOnAfterClick)
    then FOnAfterClick(Self);
end;

procedure TBmDateEdit.FireBeforeNewMonthEvent(Sender: TObject; FromDate, TillDate: TDateTime);
begin
 if Assigned(FBeforeNewMonth)
   then FBeforeNewMonth(Sender, FromDate, TillDate);
end;

procedure TBmDateEdit.FireAfterNewMonthEvent(Sender: TObject; FromDate, TillDate: TDateTime);
begin
 if Assigned(FAfterNewMonth)
   then FAfterNewMonth(Sender, FromDate, TillDate);
end;

procedure TBmDateEdit.FireOnDrawTrack(Sender : TObject; Canvas : tCanvas; TrackRect : tRect; IsUp : Boolean);
begin
 if Assigned(FOnDrawTrack)
   then FOnDrawTrack(Sender, Canvas, TrackRect, IsUp);
end;

{$IFNDEF BMSUITE_OLD}
procedure TBmDateEdit.RedrawBorder (const Clip: HRGN);
var
  DC: HDC;
  R: TRect;
  NewClipRgn: HRGN;
  BtnFaceBrush, WindowBrush: HBRUSH;
begin
  if FFlatStyle then
  begin
    DC := GetWindowDC(Handle);
    try
      { Use update region }
      if (Clip <> 0) and (Clip <> 1) then
      begin
        GetWindowRect (Handle, R);
        if SelectClipRgn(DC, Clip) = ERROR then
        begin
          NewClipRgn := CreateRectRgnIndirect(R);
          SelectClipRgn (DC, NewClipRgn);
          DeleteObject (NewClipRgn);
        end;
        OffsetClipRgn (DC, -R.Left, -R.Top);
      end;

      { This works around WM_NCPAINT problem described at top of source code }
      {no!  R := Rect(0, 0, Width, Height);}
      GetWindowRect (Handle, R);  OffsetRect (R, -R.Left, -R.Top);
      BtnFaceBrush := GetSysColorBrush(COLOR_BTNFACE);
      WindowBrush := GetSysColorBrush(COLOR_WINDOW);
      if ((csDesigning in ComponentState) and Enabled) or
         (not(csDesigning in ComponentState) and
          (Focused or (FMouseInControl and
           not(Screen.ActiveControl = Self)))) then
{      if ((csDesigning in ComponentState) and Enabled) or
         (not(csDesigning in ComponentState) and
          (Focused or (FMouseInControl and
           not(Screen.ActiveControl is TBmDateEdit)))) then}
      begin
        DrawEdge (DC, R, BDR_SUNKENOUTER, BF_RECT or BF_ADJUST);
        with R do
        begin
          FillRect (DC, Rect(Left, Top, Left+1, Bottom-1), BtnFaceBrush);
          FillRect (DC, Rect(Left, Top, Right-1, Top+1), BtnFaceBrush);
        end;
        DrawEdge (DC, R, BDR_SUNKENINNER, BF_BOTTOMRIGHT);
        InflateRect (R, -1, -1);
        FrameRect (DC, R, WindowBrush);
      end
      else begin
        FrameRect (DC, R, BtnFaceBrush);
        InflateRect (R, -1, -1);
        FrameRect (DC, R, BtnFaceBrush);
        InflateRect (R, -1, -1);
        FrameRect (DC, R, WindowBrush);
      end;
    finally
      ReleaseDC (Handle, DC);
    end;
  end;
end;

procedure TBmDateEdit.WMNCPaint (var Message: TMessage);
begin
  inherited;
  RedrawBorder (HRGN(Message.WParam));
end;

procedure TBmDateEdit.WMSetFocus (var Message: TWMSetFocus);
begin
  inherited;
  if not(csDesigning in ComponentState) then
    RedrawBorder (0);
end;

procedure TBmDateEdit.WMKillFocus (var Message: TWMKillFocus);
begin
  inherited;
  if not(csDesigning in ComponentState) then
    RedrawBorder (0);
end;

procedure TBmDateEdit.CMMouseEnter (var Message: TMessage);
begin
  inherited;
  FMouseInControl := True;
  RedrawBorder (0);
end;

procedure TBmDateEdit.CMMouseLeave (var Message: TMessage);
begin
  inherited;
  FMouseInControl := False;
  RedrawBorder (0);
end;
{$ENDIF}

procedure TBmDateEdit.CMEnabledChanged(var Message: TMessage);
begin
  if Assigned (FBtnClear) and (doCanClear in FOptions)
    then FBtnClear.Enabled := Enabled;
  if Assigned (FBtnPopup) and (doCanPopup in FOptions)
    then FBtnPopup.Enabled := Enabled;
  if Assigned (FBtnValidate) and (doCanValidate in FOptions)
    then FBtnValidate.Enabled := Enabled;
  inherited;
end;

procedure TBmDateEdit.WMSize(var message: TWMSize);
var
  aLeft: integer;
begin
  aLeft := ClientWidth - ClientHeight - 3;
  if Assigned(FBtnValidate)
  then begin
    FBtnValidate.SetBounds (aLeft, 1, ClientHeight + 2, ClientHeight - 2);
//    FBtnValidate.Refresh;
    aLeft := aLeft-FBtnValidate.Width;
  end;
  if Assigned(FBtnPopup)
  then begin
    FBtnPopup.SetBounds (aLeft, 1, ClientHeight + 2, ClientHeight - 2);
//    FBtnPopup.Refresh;
    aLeft := aLeft-FBtnPopup.Width;
  end;
  if Assigned(fBtnClear)
  then begin
    FBtnClear.SetBounds (aLeft, 1, ClientHeight + 2, ClientHeight - 2);
//    FBtnClear.Refresh;
  end;
end;

procedure TBmDateEdit.WMPaint(var Message: TWMPaint);
var Left       : Integer;
    Margins    : TPoint;
    R          : TRect;
    PS         : TPaintStruct;
    OldAlignment,
    AAlignment : TAlignment;
    CanvasDC   : HDC;
    S          : string;
    DrawingWidth : Word;
begin
  inherited;
  OldAlignment := FAlignment;
  if Focused and (FAlignment<>taLeftJustify)
  then begin
    Alignment := taLeftJustify;
  end;
  AAlignment := FAlignment;
{ Since edit controls do not handle justification unless multi-line
(and then only poorly) we will draw right and center justify manually
unless the edit has the focus. }
  if FCanvas = nil then
  begin
    FCanvas := TControlCanvas.Create;
    FCanvas.Control := Self;
  end;
  CanvasDC := Message.DC;
  if CanvasDC = 0 then
    CanvasDC := BeginPaint(Handle, PS);
  FCanvas.Handle := CanvasDC;
  try
    FCanvas.Font := Font;
    R := ClientRect;
{$IFNDEF WIN32}
    if {not (NewStyleControls and Ctl3D) and }(BorderStyle = bsSingle) then
    begin
      FCanvas.Brush.Color := clWindowFrame;
      FCanvas.FrameRect(R);
      FCanvas.InflateRect(R, -1, -1);
    end;
{$ENDIF}
    FCanvas.Brush.Color := Color;
    if not Enabled then
      FCanvas.Font.Color := clWindowText;
    S := Text;
{      if (csPaintCopy in ControlState) then
    begin}
    case CharCase of
      ecUpperCase: S := AnsiUpperCase(S);
      ecLowerCase: S := AnsiLowerCase(S);
    end;
{    end;}
    if PasswordChar <> #0 then
      FillChar(S[1], Length(S), PasswordChar);
    Margins := GetTextMargins;

    DrawingWidth := ClientWidth;
    if Assigned(FBtnValidate)
    then begin
      DrawingWidth := FBtnValidate.Left
    end;
    if Assigned(FBtnPopup)
    then begin
      DrawingWidth := FBtnPopup.Left;
    end;
    if Assigned(fBtnClear)
    then begin
      DrawingWidth := FBtnClear.Left;
    end;

    case AAlignment of
      taLeftJustify  :
        Left := Margins.X;
      taRightJustify :
        Left := DrawingWidth - FCanvas.TextWidth(S) - Margins.X - 1;
      else
        Left := (DrawingWidth - FCanvas.TextWidth(S)) div 2;
    end;
    FCanvas.TextRect(R, Left, Margins.Y, S);
  finally
    FCanvas.Handle := 0;
    if Message.DC = 0
      then EndPaint(Handle, PS);
    FCanvas.Free;
    FCanvas := nil;
  end;
  if Focused
  then begin
    FAlignment := OldAlignment;
  end;
{$IFNDEF BMSUITE_OLD}
  RedrawBorder(0);
{$ENDIF}  
end;

{$IFNDEF BMSUITE_OLD}
procedure TBmDateEdit.SetFlatStyle (value: boolean);
begin
  if Value <> FFlatStyle
  then begin
    FFlatStyle := value;
    RedrawBorder(0);
  end;
end;
{$ENDIF}

procedure TBmDateEdit.SetKeyRepeat (value: word);
begin
  if Value <> FKeyRepeat
  then begin
    FKeyRepeat := value;
    FrmCalendar.Calendar.KeyRepeat := FKeyRepeat;
  end;
end;

procedure TBmDateEdit.SetOnlyMonth (value: boolean);
begin
  if FOnlyMonth <> value
  then begin
    FOnlyMonth := value;
    FrmCalendar.Calendar.OnlyMonth := Value;
  end;
end;

procedure TBmDateEdit.SetOnlyValidDates (value: boolean);
begin
  if FOnlyValidDates <> value
  then begin
    FOnlyValidDates := value;
    FrmCalendar.Calendar.OnlyValidDates := Value;
  end;
end;

procedure TBmDateEdit.SetTrackStyle(Value : TTrackStyle);
begin
  if Value <> FTrackStyle
  then begin
    FTrackStyle := value;
    FrmCalendar.Calendar.TrackStyle := FTrackStyle;
  end;
end;

procedure TBmDateEdit.SetDate(value: TDateTime);
begin
  FDate := value;
  SetTextFromDate;
  SetDateCorrect(True);
  Modified := True;
end;

procedure TBmDateEdit.SetDateFormat (value: TDateFormat);
begin
  if Value <> FDateFormat
  then begin
    FDateFormat := value;
    SetTextFromDate;
  end;
end;

procedure TBmDateEdit.SetTextFromDate;
var
  FullYear: boolean;
  CurrYear,
  jj, mm, aa: word;
begin
  if FDate = 0 then
    Text := ''
  else begin
    DecodeDate (Now, CurrYear, mm, jj);
    DecodeDate (FDate, aa, mm, jj);
    {if Date century<>Current century, then FullYear=true
    (ie. show century when draw date)}
    if (aa div 100) <> (CurrYear div 100)
    then FullYear := true
    else FullYear := false;

    case FDateFormat of
      dtfShort: begin
                  if (FullYear and (Length(ShortDateFormat) <= 8))
                    then Text := FormatDateTime(PadDate (ShortDateFormat), FDate)
                    else Text := FormatDateTime(ShortDateFormat, FDate);
                end;
      dtfLong: begin
                 Text := FormatDateTime(LongDateFormat, FDate);
               end;
    end;
{    if (FullYear and (Length(ShortDateFormat) <= 8))
      then Text := FormatDateTime(PadDate (ShortDateFormat), FDate)
      else Text := FormatDateTime(ShortDateFormat, FDate);}
{    if (FullYear and (Length(ShortDateFormat) <= 8))
      then Text := FormatDateTime(PadDate (LongDateFormat), FDate)
      else Text := FormatDateTime(LongDateFormat, FDate);}
  end;
  Refresh;
end;

procedure TBmDateEdit.SetDateCorrect (pValue: boolean);
begin
  FDateCorrect := pValue;
  if FDateCorrect
   then
    Font.Color := FColorNormal
  else
    Font.Color := FColorError;
end;

procedure TBmDateEdit.DayNameChange(ADayName : TObject);
begin
  FrmCalendar.Calendar.DayNames.Assign(ADayName as TDayName);
end;

procedure TBmDateEdit.MonthNameChange(AMonthName : TObject);
begin
  FrmCalendar.Calendar.MonthNames.Assign(AMonthName as TMonthName);
end;

function TBmDateEdit.GetDayArray: PDayArray;
begin
  FDayArray[1] := DayNames.Monday;
  FDayArray[2] := DayNames.Tuesday;
  FDayArray[3] := DayNames.Wednesday;
  FDayArray[4] := DayNames.Thursday;
  FDayArray[5] := DayNames.Friday;
  FDayArray[6] := DayNames.Saturday;
  FDayArray[7] := DayNames.Sunday;
  Result := @FDayArray;
end;

function TBmDateEdit.GetMonthArray: PMonthArray;
begin
  FMonthArray[01] := MonthNames.January;
  FMonthArray[02] := MonthNames.February;
  FMonthArray[03] := MonthNames.March;
  FMonthArray[04] := MonthNames.April;
  FMonthArray[05] := MonthNames.May;
  FMonthArray[06] := MonthNames.June;
  FMonthArray[07] := MonthNames.July;
  FMonthArray[08] := MonthNames.August;
  FMonthArray[09] := MonthNames.September;
  FMonthArray[10] := MonthNames.October;
  FMonthArray[11] := MonthNames.November;
  FMonthArray[12] := MonthNames.December;
  Result := @FMonthArray;
end;

function TBmDateEdit.GetValidDates: tStringList;
begin
  Result := FrmCalendar.Calendar.ValidDates;
end;

function TBmDateEdit.GetTextMargins: TPoint;
const
  EM_GETMARGINS = 212;
var
  I          : Integer;
begin
  if BorderStyle = bsNone
  then
    I := 0
  else
  {$IFNDEF WIN32}
    I := 2;
  Result.X := I;
  {$ELSE}
  {$IFDEF VER92} {C++Builder 1}
    I := 2;
  Result.X := I;
  {$ELSE}
  {$IFDEF VER92} {C++Builder 1}
    I := 2;
  Result.X := I;
  {$ELSE}
    I := 1;
  Result.X := SendMessage(Handle, EM_GETMARGINS, 0, 0) and $0000FFFF + I;
  {$ENDIF}
  {$ENDIF}
  {$ENDIF}
  Result.Y := I;
end;

procedure TBmDateEdit.SetBtnStyle (value: tButtonStyle);
begin
  FBtnStyle := value;
  if Assigned (FBtnClear)
    then FBtnClear.Style := FBtnStyle;
  if Assigned (FBtnPopup)
    then FBtnPopup.Style := FBtnStyle;
  if Assigned (FBtnValidate)
    then FBtnValidate.Style := FBtnStyle;
end;

procedure TBmDateEdit.SetBtnDateStyle (value: tDateBtnStyle);
begin
  if value<>FBtnDateStyle
  then begin
    FBtnDateStyle := value;
    Case value of
      btsDropDown: begin
                     DeleteObject (FBtnPopup.Glyph.Handle);
                     FBtnPopup.Glyph.ReleaseHandle;
                     FBtnPopup.Glyph.Handle := LoadBitmap(0, pChar(OBM_COMBO));
                     FBtnPopup.NumGlyphs := 1;
                   end;
      btsCalendar: begin
                     DeleteObject (FBtnPopup.Glyph.Handle);
                     FBtnPopup.Glyph.ReleaseHandle;
                     FBtnPopup.Glyph.Handle := LoadBitmap(hInstance, 'BTNPOPUP');
                     FBtnPopup.NumGlyphs := 2;
                   end;
    end;
  end;
end;

procedure TBmDateEdit.DoEnter;
begin
  DateToNum;
  { Act like standard edit controls }
  SelectAll;
  inherited DoEnter;
end;

procedure TBmDateEdit.DoExit;
begin
  DoDate;
  inherited DoExit;
end;

(*********************************************
Like DoEnter without Selectall
*********************************************)
{procedure TBmDateEdit.DoEdit;
begin
  DateToNum;
  inherited DoEnter;
end;}

(*********************************************
Transform number in date and assign values
*********************************************)
procedure TBmDateEdit.DoDate;
var
  jj, mm, aa : word;
begin
  if (Length(Text) = 0)
  then begin
    if doEmptyAsToday in FOptions
      then SetDate(Date)
      else SetDate(0);
    SetDateCorrect(True);
  end
  else begin
    {interpret the date, add month and/or year when missing}
    Text := InterpretDate(Text);

    try
      if (Length(Text) < 6) then
        raise EConvertError.Create(ErrDateTooShort);

      {Convert number to date, and correct invalid dates}
      SetDate(TextToDate(NumToDate));
      SetDateCorrect(True);

      if (Length(Text) < 10) {full date is 10 char : dd/mm/yyyy}
      and FUseThreshold
      then begin
        DecodeDate (FDate, aa, mm, jj);
        if (((aa/100)-(aa div 100))*100)<=FCenturyThreshold
        then begin
          aa := aa+100;
          FDate := EncodeDate (aa, mm, jj);
          SetDate(FDate);
          SetDateCorrect(True);
        end
      end;

    except
      if doFocusOnError in FOptions
        then SetFocus;

      SetDateCorrect(False);
    end;
  end;
end;

(*********************************************
Remove a character from a string
*********************************************)
function TBmDateEdit.RemoveChr (aChar: Char; aStr: String): String;
var
  i: Integer;
begin
  Result := aStr;
  i := Pos(aChar, Result);
  while i<>0 do
  begin
    Result := Copy (Result, 1, i-1) + Copy (Result, i+1, Length(Result)-i+1);
    i := Pos(aChar, Result);
  end;
end;

(*********************************************
Update local ShortDateFormat with 4digits years
*********************************************)
Function TBmDateEdit.PadDate (aStr: String): String;
var
  Count,
  i: integer;
  AddStr: String[3];
begin
  {Pad year to 4 digits}
  Count := 0;
  for i := 1 to Length(aStr) do
    if aStr[i] in ['y', 'Y']
      then inc(Count);
  AddStr := '';
  for i := Count+1 to 4 do
    AddStr := AddStr + 'y';
  i := pos ('Y', UpperCase(aStr));
  Result := Copy (aStr, 1, i-1)+AddStr+Copy (aStr, i, Length(aStr)-i+1);

  {Pad month to 2 digits}
  i := Pos('M', UpperCase(Result));
  if (i = length(Result)) or (UpCase(Result[i + 1]) <> 'M') then
    Insert(Result[i], Result, i);

  {Pad day to 2 digits}
  i := Pos('D', UpperCase(Result));
  if (i = length(Result)) or (UpCase(Result[i + 1]) <> 'D') then
    Insert(Result[i], Result, i);
end;

(*********************************************
Interpret missing fields in date
*********************************************)
function TBmDateEdit.InterpretDate (TextDate: string): string;
var
  DateHour: TDateTime;
  StrFormat: String;
begin
  DateHour := SysUtils.Date;
  StrFormat := '%s%s%s';
{  if doIsMasked in Options
  then
    StrFormat := '%s%s%s'
  else
    StrFormat := '%s'+DateSeparator+'%s'+DateSeparator+'%s';}

  case Length(TextDate) of
    2: begin {dd}
         result := Format(StrFormat,[TextDate,FormatDateTime('mm',DateHour),FormatDateTime('yyyy',DateHour)]);
         exit;
       end;
    4: begin {ddmm}
         result := Format(StrFormat,[Copy(TextDate,1,2),Copy(TextDate,3,2),FormatDateTime('yyyy',DateHour)]);
         exit;
       end;
    5: begin {dd/mm}
         result := Format(StrFormat,[Copy(TextDate,1,2),Copy(TextDate,4,2),FormatDateTime('yyyy',DateHour)]);
         exit;
       end;
    6: begin {ddmmyy}
         result := Format(StrFormat,[Copy(TextDate,1,2),Copy(TextDate,3,2),Copy(TextDate,5,2)]);
         exit;
       end;
    8: begin {ddmmyyyy}
         result := Format(StrFormat,[Copy(TextDate,1,2),Copy(TextDate,3,2),Copy(TextDate,5,4)]);
         exit;
       end;
    else
       begin
         result := Text;
       end;
  end;
end;

(*********************************************
Transform number in date
*********************************************)
function TBmDateEdit.NumToDate : String;
var
  su, sv, sw,
  u, v, w: string;
  lu, lv, lw,
  i, j: integer;
begin
  Result := Text;
  if (doIsMasked in FOptions)
  and (Pos(DateSeparator, Text) = 0)
  and (length(Text)<=8)
  then begin
    try
      i := Pos(DateSeparator, ShortDateFormat);
      j := Pos(DateSeparator, Copy(ShortDateFormat, i + 1, Length(ShortDateFormat)-i)) + i;
      {extract day, month and year from ShortDateFormat}
      su := Copy(ShortDateFormat, 1, i - 1);
      sv := Copy(ShortDateFormat, i + 1, j - i - 1);
      sw := Copy(ShortDateFormat, j + 1, 4);

      {Because we don't know where is year in DateFormat, we need to check it}
      {in all 3 values}
      if (su[1] in ['y', 'Y'])
      then lu := 4
      else lu := 2;
      if (sv[1] in ['y', 'Y'])
      then lv := 4
      else lv := 2;
      if (sw[1] in ['y', 'Y'])
      then lw := 4
      else lw := 2;

      u := Copy(Text, 1, lu);
      v := Copy(Text, lu + 1, lv);
      w := Copy(Text, lu + lv + 1, lw);

      Result := u + DateSeparator + v + DateSeparator + w;
    except
    end;
  end;
end;

(*********************************************
Transform date in number
*********************************************)
procedure TBmDateEdit.DateToNum;
begin
  if (doIsMasked in FOptions)
  and (Pos(DateSeparator, Text) > 0)
    then Text := FormatDateTime (FNewShortDateFormat, FDate);
end;

(*********************************************
Is the supplied data in the date list?
*********************************************)
function TBmDateEdit.DateInList(dt: TDateTime): Boolean;
begin
  Result := FrmCalendar.Calendar.DateInList (dt);
end;

(*********************************************
Maintain list of valid dates.
*********************************************)
procedure TBmDateEdit.AddValidDate(dt: TDateTime);
begin
  FrmCalendar.Calendar.AddValidDate (dt);
end;

procedure TBmDateEdit.ClearValidDates;
begin
  FrmCalendar.Calendar.ClearValidDates;
end;

procedure TBmDateEdit.KeyPress(var Key: Char);
begin
  if (doIsMasked in Options)
    and not (Key in ['0'..'9', #8, #27, #13])
    then Key := #0;

  inherited KeyPress(Key);
end;

(*********************************************
handling procedure (SHORTCUTKEYS)
*********************************************)
procedure TBmDateEdit.KeyDown(var Key: Word; Shift: TShiftState);
var
  KeyShortCut: tShortCut;
begin
  KeyShortCut := ShortCut(Key, Shift);
  if (KeyShortCut = FShortCuts.BtnClear) and Assigned(FBtnClear)
  then
    FBtnClear.Click
  else
    if (KeyShortCut = FShortCuts.BtnPopup) and Assigned(FBtnPopup)
  then
    FBtnPopup.Click
  else
    if (KeyShortCut = FShortCuts.BtnValidate) and Assigned(FBtnValidate)
  then
    FBtnValidate.Click;

  inherited KeyDown(Key, Shift);
end;

procedure TBmDateEdit.SetAlignment(value: TAlignment);
begin
  if value <> FAlignment then
  begin
    FAlignment := value;
    RecreateWnd;
  end;
end;

procedure TBmDateEdit.SetBevelInner(Value: TPanelBevel);
begin
  if FBevelInner <> Value
  then begin
    FBevelInner := Value;
    FrmCalendar.Calendar.BevelInner := FBevelInner;
  end;
end;

procedure TBmDateEdit.SetBevelOuter(Value: TPanelBevel);
begin
  if FBevelOuter <> Value
  then begin
    FBevelOuter := Value;
    FrmCalendar.Calendar.BevelOuter := FBevelOuter;
  end;
end;

procedure TBmDateEdit.SetStartOfWeek(Value: TDayOfWeek);
begin
  if FStartOfWeek <> Value
  then begin
    FStartOfWeek := Value;
    FrmCalendar.Calendar.StartOfWeek := FStartOfWeek;
  end;
end;

procedure TBmDateEdit.SetStartOfWeekEnd(Value: TDayOfWeek);
begin
  if FStartOfWeekEnd <> Value
  then begin
    FStartOfWeekEnd := Value;
    FrmCalendar.Calendar.StartOfWeekEnd := FStartOfWeekEnd;
  end;
end;

procedure TBmDateEdit.SetWeekEndDays(Value: byte);
begin
  if FWeekEndDays <> Value
  then begin
    FWeekEndDays := Value;
    FrmCalendar.Calendar.WeekEndDays := FWeekEndDays;
  end;
end;

(*********************************************
Set Options
*********************************************)
procedure TBmDateEdit.SetOptions (value: tDateOptions);
begin
  {BtnTabStop}
  if (doButtonTabStop in Value)<>(doButtonTabStop in FOptions)
  then begin
    if Assigned (FBtnClear)
      then FBtnClear.TabStop := doButtonTabStop in Value;
    if Assigned (FBtnPopup)
      then FBtnPopup.TabStop := doButtonTabStop in Value;
    if Assigned (FBtnValidate)
      then FBtnValidate.TabStop := doButtonTabStop in Value;
  end;
  {CanPopup}
  if (doCanPopup in Value)<>(doCanPopup in FOptions)
  then begin
    FBtnPopup.Enabled := doCanPopup in Value;
  end;
  {CanClear}
  if (doCanClear in Value)<>(doCanClear in FOptions)
  then begin
    if doCanClear in Value
    then begin
      if not Assigned (FBtnClear)
        then FBtnClear := tBitBtn.Create (Self);
      FBtnClear.ControlStyle := FBtnClear.ControlStyle - [csSetCaption]
                                {$IFDEF WIN32}+ [csReplicatable]{$ENDIF};
      FBtnClear.Visible := True;
      FBtnClear.Parent := Self;
      DeleteObject (FBtnClear.Glyph.Handle);
      FBtnClear.Glyph.ReleaseHandle;
      FBtnClear.Glyph.Handle := LoadBitmap(hInstance, 'BTNCLEAR');
      FBtnClear.NumGlyphs := 2;
      FBtnClear.OnClick := ClearDate;
      FBtnClear.TabStop := doButtonTabStop in Value;
    end
    else begin
      if Assigned(fBtnClear)
      then begin
        FBtnClear.Free;
        FBtnClear := nil;
      end;
    end;
  end;
  {CanValidate}
  if (doCanValidate in Value)<>(doCanValidate in FOptions)
  then begin
    if doCanValidate in Value
    then begin
      if not Assigned (FBtnValidate)
        then FBtnValidate := tBitBtn.Create (Self);
      FBtnValidate.ControlStyle := FBtnValidate.ControlStyle - [csSetCaption]
                                   {$IFDEF WIN32}+ [csReplicatable]{$ENDIF};
      FBtnValidate.Visible := True;
      FBtnValidate.Parent := Self;
      DeleteObject (FBtnValidate.Glyph.Handle);
      FBtnValidate.Glyph.ReleaseHandle;
      FBtnValidate.Glyph.Handle := LoadBitmap(hInstance, 'BTNVALIDATE');
      FBtnValidate.NumGlyphs := 2;
      FBtnValidate.OnClick := ValidateDate;
      FBtnValidate.TabStop := doButtonTabStop in Value;
    end
    else begin
      if Assigned(FBtnValidate)
      then begin
        FBtnValidate.Free;
        FBtnValidate := nil;
      end;
    end;
  end;

  {ShowCancel}
  if (doShowCancel in Value)<>(doShowCancel in FOptions)
  then begin
    FrmCalendar.Calendar.ShowCancel := (doShowCancel in Value);
  end;

  {ShowNumWeek}
  if (doShowNumWeek in Value)<>(doShowNumWeek in FOptions)
  then begin
    FrmCalendar.Calendar.ShowNumWeek := (doShowNumWeek in Value);
  end;

  {ShowToday}
  if (doShowToday in Value)<>(doShowToday in FOptions)
  then begin
    FrmCalendar.Calendar.ShowToday := (doShowToday in Value);
  end;

  FOptions := Value;
  Perform (WM_SIZE, SIZE_RESTORED, MAKELONG(width, height));
end;

end.

