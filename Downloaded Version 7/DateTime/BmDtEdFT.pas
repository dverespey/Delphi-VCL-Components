unit BmDtEdFT;

(******************************************************************************
TBmDateFromTo

Derived from
    tCustomPanel

Properties
    TabOrder, BevelInner, BevelOuter,
    BorderStyle, BorderWidth : Derived from tCustomPanel
    DateFrom, DateTo : Dates selected
    PanelOrientation : select type of panel (horizontal or vertical)
    TextFrom : Caption 'From'
    TextTo : Caption 'To'
    and all properties from BmDateEdit

procedures
    ClearDate: Clear dates from DateFrom and DateTo

Event
    OnChangeFrom : when DateFrom is changed
    OnChangeTo   : when DateTo is changed
    OnDrawTrack  : When draw mouse tracking

Author name=BOURMAD Mehdi
Author E-mail=bourmad@multimania.com
Author URL=www.multimania.com/bourmad
******************************************************************************)

interface

uses
  WinTypes, WinProcs, Buttons, Classes, Controls, ExtCtrls, Forms, Graphics,
  Messages, StdCtrls, SysUtils, BmDtEdit, BmDtMisc;


type
  TOrientation = (oHorizontal, oVertical);

  TBmDateFromTo = class(TCustomPanel)
  private
    { Private declarations }
    //FAbout : TAboutMeProperty;
    FColorCalendar : TCalendarColors;
    FDateFrom,
    FDateTo   : TBmDateEdit;
    FDayName : TDayName;
    FLabelFrom,
    FLabelTo   : TLabel;
    FMonthName : TMonthName;
    FOrientation : tOrientation;
    FOnDrawTrack : TDrawTrackEvent;
    procedure PlaceComponents;
    procedure FireOnDrawTrack(Sender : TObject; Canvas : tCanvas; TrackRect : tRect; IsUp : Boolean);
    function GetOnChangeFrom : tNotifyEvent;
    procedure SetOnChangeFrom (value : tNotifyEvent);
    function GetOnChangeTo : tNotifyEvent;
    procedure SetOnChangeTo (value : tNotifyEvent);
    procedure SetOrientation (value : tOrientation);
    function GetLabelFrom : string;
    function GetLabelTo : string;
    procedure SetLabelFrom (value : string);
    procedure SetLabelTo (value : string);
    function GetDateFrom : tDateTime;
    function GetDateTo : tDateTime;
    procedure SetDateFrom (value : tDateTime);
    procedure SetDateTo (value : tDateTime);
    function GetDateFormat : tDateFormat;
    procedure SetDateFormat (value : tDateFormat);
{$IFNDEF BMSUITE_OLD}
    function GetFlatStyle : boolean;
    procedure SetFlatStyle (value : boolean);
{$ENDIF}
//    function GetColorCalendar : tCalendarColors;
    function GetColorError : tColor;
//    procedure SetColorCalendar (value : tCalendarColors);
    procedure ColorCalendarChange(AColorCalendar : TObject);
    procedure SetColorError (value : tColor);
    function GetAutoSize : boolean;
    procedure SetAutoSizex (value : boolean);
    function GetBtnDateStyle : tDateBtnStyle;
    procedure SetBtnDateStyle (value : tDateBtnStyle);
    function GetBtnBorderStyle : tBorderStyle;
    procedure SetBtnBorderStyle (value : tBorderStyle);
    function GetBtnStyle : tButtonStyle;
    procedure SetBtnStyle (value : tButtonstyle);
    function GetOptions : TDateOptions;
    procedure SetOptions (value : tDateOptions);
    procedure DayNameChange(ADayName : TObject);
    procedure MonthNameChange(AMonthName : TObject);
    function GetShortCuts : tButtonsShortCut;
    procedure SetShortCuts (value : tButtonsShortCut);
    function GetStartOfWeek : tDayOfWeek;
    procedure SetStartOfWeek (value : tDayOfWeek);
    function GetStartOfWeekEnd : tDayOfWeek;
    procedure SetStartOfWeekEnd (value : tDayOfWeek);
    function GetTrackStyle : TTrackStyle;
    procedure SetTrackStyle (value : TTrackStyle);
    procedure ValidateDateFromTo(Sender: TObject);
  protected
    { Protected declarations }
    procedure CMEnabledChanged(var Message: TMessage); message CM_ENABLEDCHANGED;
  public
    { Public declarations }
    Constructor Create(AOwner:TComponent); override;
    Destructor Destroy; override;
    Procedure Loaded; override;
    procedure ClearDate (Sender: TObject);
    property DTEdFrom: TBmDateEdit read FDateFrom write FDateFrom;
    property DTEdTo: TBmDateEdit read FDateTo write FDateTo;
  published
    { Published declarations }
    Property BevelInner;
    Property BevelOuter;
    Property BorderStyle;
    Property BorderWidth;
    Property Font;
    Property TabOrder;
    Property TabStop;
    //property About: TAboutMeProperty read FAbout write FAbout;
    property AutoSize: boolean read GetAutoSize write SetAutoSizex default true;
    property ButtonBorderStyle: tBorderStyle read GetBtnBorderStyle write SetBtnBorderStyle default bsSingle;
    property ButtonDateStyle: tDateBtnStyle read GetBtnDateStyle write SetBtnDateStyle default btsCalendar;
    property ButtonStyle : tButtonStyle read GetBtnStyle write SetBtnStyle default bsAutodetect;
//    property ColorCalendar : tCalendarColors read FColorCalendar write SetColorCalendar;
    property ColorCalendar : tCalendarColors read FColorCalendar write FColorCalendar;
    property ColorError : tColor read GetColorError write SetColorError default clRed;
    property DateFrom: tDateTime read GetDateFrom write SetDateFrom;
    property DateTo: tDateTime read GetDateTo write SetDateTo;
    property DayNames: TDayName read FDayName write FDayName;
    property DateFormat: tDateFormat read GetDateFormat write SetDateFormat default dtfShort;
{$IFNDEF BMSUITE_OLD}
    property FlatStyle: boolean read GetFlatStyle write SetFlatStyle;
{$ENDIF}
    property MonthNames: TMonthName read FMonthName write FMonthName;
    property Options : tDateOptions read GetOptions write SetOptions;
    property ShortCuts: tButtonsShortCut read GetShortCuts write SetShortCuts;
    property StartOfWeek: TDayOfWeek read GetStartOfWeek write SetStartOfWeek default 1;
    property StartOfWeekEnd: TDayOfWeek read GetStartOfWeekEnd write SetStartOfWeekEnd default 6;
    property TrackStyle: TTrackStyle read GetTrackStyle write SetTrackStyle default tsButton;
    property OnChangeFrom : TNotifyEvent read GetOnChangeFrom write SetOnChangeFrom;
    property OnChangeTo : TNotifyEvent read GetOnChangeTo write SetOnChangeTo;
    property OnDrawTrack: TDrawTrackEvent read FOnDrawTrack write FOnDrawTrack;
    property PanelOrientation : tOrientation read FOrientation write SetOrientation default oHorizontal;
    property TextFrom: String read GetLabelFrom write SetLabelFrom;
    property TextTo: String read GetLabelTo write SetLabelTo;
  end;

implementation

Constructor TBmDateFromTo.Create(AOwner:TComponent);
Begin
  inherited Create(AOwner);

  ParentFont := true;

  FDayName := TDayName.Create;
  FDayName.OnChange := DayNameChange;
  FMonthName := TMonthName.Create;
  FMonthName.OnChange := MonthNameChange;

  FColorCalendar := TCalendarColors.Create;
  FColorCalendar.OnChange := ColorCalendarChange;

  FLabelFrom:=TLabel.Create(Self);
  FLabelFrom.Parent := Self;
  FLabelFrom.Caption:=IdsFrom;

  FDateFrom:=TBmDateEdit.Create(Self);
  FDateFrom.Parent := Self;
  FDateFrom.Date := Date;
  FDateFrom.OnValidateClick := ValidateDateFromTo;

  FLabelTo:=TLabel.Create(Self);
  FLabelTo.Parent := Self;
  FLabelTo.Caption:=IdsTo;

  FDateTo:=TBmDateEdit.Create(Self);
  FDateTo.Parent := Self;
  FDateTo.Date := Date;
  FDateTo.OnValidateClick := ValidateDateFromTo;

  FDateFrom.OnDrawTrack := FireOnDrawTrack;
  FDateTo.OnDrawTrack := FireOnDrawTrack;

  ControlStyle := ControlStyle - [csSetCaption];

  PanelOrientation := oHorizontal;
  PlaceComponents;
End;

Procedure TBmDateFromTo.Loaded;
Begin
  inherited Loaded;
  FDateFrom.Font := Font;
  FDateFrom.Loaded;
  FDateTo.Font := Font;
  FDateTo.Loaded;
  PlaceComponents;
  Caption:='';
  FDateTo.Parent := Self;
end;

destructor TBmDateFromTo.Destroy;
begin
  FDayName.Free;
  FMonthName.Free;
  FColorCalendar.Free;
  FDateFrom.Free;
  FDateTo.Free;
  FLabelFrom.Free;
  FLabelTo.Free;
  inherited Destroy;
end;

procedure TBmDateFromTo.CMEnabledChanged(var Message: TMessage);
begin
  FDateFrom.Enabled := Enabled;
  FDateTo.Enabled := Enabled;
  Invalidate;
end;

procedure TBmDateFromTo.ClearDate (Sender: TObject);
begin
  FDateFrom.ClearDate (Sender);
  FDateTo.ClearDate (Sender);
end;

procedure TBmDateFromTo.PlaceComponents;
begin
  Case FOrientation of
    oHorizontal : begin
                    FLabelFrom.Top := 8;
                    FLabelFrom.Left := 8;
                    FDateFrom.Top := 8;
                    FDateFrom.Left := FLabelFrom.Left+FLabelFrom.Width+8;
                    FLabelTo.Top := 8;
                    FLabelTo.Left := FDateFrom.Left+FDateFrom.Width+8;
                    FDateTo.Top := 8;
                    FDateTo.Left := FLabelTo.Left+FLabelTo.Width+8;
                  end;
    oVertical   : begin
                    FLabelFrom.Top := 8;
                    FLabelFrom.Left := 8;
                    FDateFrom.Top := FLabelFrom.Top+FLabelFrom.Height+8;
                    FDateFrom.Left := 16;
                    FLabelTo.Top := FDateFrom.Top+FDateFrom.Height+8;
                    FLabelTo.Left := 8;
                    FDateTo.Top := FLabelTo.Top+FLabelTo.Height+8;
                    FDateTo.Left := 16;
                  end;
  end;
  Width := FDateTo.Left+FDateTo.Width+8;
  Height := FDateTo.Top+FDateTo.Height+8;
end;

procedure TBmDateFromTo.FireOnDrawTrack(Sender : TObject; Canvas : tCanvas; TrackRect : tRect; IsUp : Boolean);
begin
 if Assigned(FOnDrawTrack)
   then FOnDrawTrack(Sender, Canvas, TrackRect, IsUp);
end;

function TBmDateFromTo.GetOnChangeFrom : tNotifyEvent;
begin
  Result := FDateFrom.Onchange;
end;

procedure TBmDateFromTo.SetOnChangeFrom (value : tNotifyEvent);
begin
  FDateFrom.OnChange := value;
end;

function TBmDateFromTo.GetOnChangeTo : tNotifyEvent;
begin
  Result := FDateTo.Onchange;
end;

procedure TBmDateFromTo.SetOnChangeTo (value : tNotifyEvent);
begin
  FDateTo.OnChange := value;
end;

procedure TBmDateFromTo.SetOrientation (value : tOrientation);
begin
  if FOrientation <> value
  then begin
    FOrientation := value;
    PlaceComponents;
  end;
end;

function TBmDateFromTo.GetLabelFrom : string;
begin
  Result := FLabelFrom.Caption;
end;

function TBmDateFromTo.GetLabelTo : string;
begin
  Result := FLabelTo.Caption;
end;

procedure TBmDateFromTo.SetLabelFrom (value : string);
begin
  FLabelFrom.Caption := value;
  PlaceComponents;
end;

procedure TBmDateFromTo.SetLabelTo (value : string);
begin
  FLabelTo.Caption := value;
  PlaceComponents;
end;

function TBmDateFromTo.GetDateFrom : tDateTime;
begin
  Result := FDateFrom.Date;
end;

function TBmDateFromTo.GetDateTo : tDateTime;
begin
  Result := FDateTo.Date;
end;

procedure TBmDateFromTo.SetDateFrom (value : tDateTime);
begin
  FDateFrom.Date := value;
  Update;
end;

procedure TBmDateFromTo.SetDateTo (value : tDateTime);
begin
  FDateTo.Date := value;
  Update;
end;

function TBmDateFromTo.GetDateFormat : tDateFormat;
begin
  Result := FDateFrom.DateFormat;
end;

procedure TBmDateFromTo.SetDateFormat (value : tDateFormat);
begin
  FDateFrom.DateFormat := value;
  FDateTo.DateFormat := value;
end;

{$IFNDEF BMSUITE_OLD}
function TBmDateFromTo.GetFlatStyle : boolean;
begin
  Result := FDateFrom.FlatStyle;
end;

procedure TBmDateFromTo.SetFlatStyle (value : boolean);
begin
  FDateFrom.FlatStyle := value;
  FDateTo.FlatStyle := value;
end;
{$ENDIF}

//function TBmDateFromTo.GetColorCalendar : tCalendarColors;
//begin
//  Result := FDateFrom.ColorCalendar;
//end;

function TBmDateFromTo.GetColorError : tColor;
begin
  Result := FDateFrom.ColorError;
end;

//procedure TBmDateFromTo.SetColorCalendar (value : tCalendarColors);
//begin
//  FColorCalendar.Assign(value);
//  FDateFrom.ColorCalendar.Assign(FColorCalendar);
//  FDateTo.ColorCalendar.Assign(FColorCalendar);
//  PlaceComponents;
//end;

procedure TBmDateFromTo.ColorCalendarChange(AColorCalendar : TObject);
begin
  FColorCalendar.Assign(AColorCalendar as TCalendarColors);
  FDateFrom.ColorCalendar.Assign(AColorCalendar as TCalendarColors);
  FDateFrom.ColorCalendar.OnChange (FColorCalendar);
  FDateTo.ColorCalendar.Assign(AColorCalendar as TCalendarColors);
  FDateTo.ColorCalendar.OnChange (FColorCalendar);
end;

procedure TBmDateFromTo.SetColorError (value : tColor);
begin
  FDateFrom.ColorError := value;
  FDateTo.ColorError := value;
  PlaceComponents;
end;

function TBmDateFromTo.GetBtnBorderStyle : tBorderStyle;
begin
  Result := FDateFrom.BorderStyle;
end;

procedure TBmDateFromTo.SetBtnBorderStyle (value : tBorderStyle);
begin
  FDateFrom.BorderStyle := value;
  FDateTo.BorderStyle := value;
end;

function TBmDateFromTo.GetAutoSize : boolean;
begin
  Result := FDateFrom.AutoSize;
end;

procedure TBmDateFromTo.SetAutoSizex (value : boolean);
begin
  FDateFrom.AutoSize := value;
  FDateTo.AutoSize := value;
end;

function TBmDateFromTo.GetBtnDateStyle : tDateBtnStyle;
begin
  Result := FDateFrom.ButtonDateStyle;
end;

procedure TBmDateFromTo.SetBtnDateStyle (value : tDateBtnStyle);
begin
  FDateFrom.ButtonDateStyle := value;
  FDateTo.ButtonDateStyle := value;
end;

function TBmDateFromTo.GetBtnStyle : tButtonstyle;
begin
  Result := FDateFrom.ButtonStyle;
end;

procedure TBmDateFromTo.SetBtnStyle (value : tButtonstyle);
begin
  FDateFrom.ButtonStyle := value;
  FDateTo.ButtonStyle := value;
end;

function TBmDateFromTo.GetOptions : TDateOptions;
begin
  Result := FDateFrom.Options;
end;

procedure TBmDateFromTo.SetOptions (value : tDateOptions);
begin
  FDateFrom.Options := value;
  FDateTo.Options := value;
end;

procedure TBmDateFromTo.DayNameChange(ADayName : TObject);
begin
  FDayName.Assign(ADayName as TDayName);
  FDateFrom.DayNames.Assign(ADayName as TDayName);
  FDateFrom.DayNames.OnChange (FDayName);
  FDateTo.DayNames.Assign(ADayName as TDayName);
  FDateTo.DayNames.OnChange (FDayName);
end;

procedure TBmDateFromTo.MonthNameChange(AMonthName : TObject);
begin
  FMonthName.Assign(AMonthName as TMonthName);
  FDateFrom.MonthNames.Assign(AMonthName as TMonthName);
  FDateFrom.MonthNames.OnChange (FMonthName);
  FDateTo.MonthNames.Assign(AMonthName as TMonthName);
  FDateTo.MonthNames.OnChange (FMonthName);
end;

function TBmDateFromTo.GetShortCuts : tButtonsShortCut;
begin
  Result := FDateFrom.ShortCuts;
end;

procedure TBmDateFromTo.SetShortCuts (value : tButtonsShortCut);
begin
  FDateFrom.ShortCuts := value;
  FDateTo.ShortCuts := value;
end;

function TBmDateFromTo.GetStartOfWeek : tDayOfWeek;
begin
  Result := FDateFrom.StartOfWeek;
end;

procedure TBmDateFromTo.SetStartOfWeek (value : tDayOfWeek);
begin
  FDateFrom.StartOfWeek := value;
  FDateTo.StartOfWeek := value;
end;

function TBmDateFromTo.GetStartOfWeekEnd : tDayOfWeek;
begin
  Result := FDateFrom.StartOfWeekEnd;
end;

procedure TBmDateFromTo.SetStartOfWeekEnd (value : tDayOfWeek);
begin
  FDateFrom.StartOfWeekEnd := value;
  FDateTo.StartOfWeekEnd := value;
end;

function TBmDateFromTo.GetTrackStyle : TTrackStyle;
begin
  Result := FDateFrom.TrackStyle;
end;

procedure TBmDateFromTo.SetTrackStyle (value : TTrackStyle);
begin
  FDateFrom.TrackStyle := value;
  FDateTo.TrackStyle := value;
end;


procedure TBmDateFromTo.ValidateDateFromTo(Sender: TObject);
var
  ParentComponent: TComponent;
begin
{We must find first the topmost Parent Object (The Form)
 to perform the sendmessage.. and voila..}
{$IFDEF VER80}
{  ParentComponent := TBmDateEdit(Sender as TBitBtn).Owner;
  while not (ParentComponent.Owner=nil) do
    ParentComponent := ParentComponent.Owner;
  SendMessage((ParentComponent as TForm).Handle, WM_NEXTDLGCTL, 0, 0);}
{$ELSE}
  if TComponent(Sender).Owner <> nil
  then begin
    ParentComponent := TComponent(Sender).Owner.GetParentComponent;
    repeat
      ParentComponent := ParentComponent.GetParentComponent;
    until not ParentComponent.HasParent;
    SendMessage((ParentComponent as TForm).Handle, WM_NEXTDLGCTL, 0, 0);
  end;
{$ENDIF}
end;

end.

