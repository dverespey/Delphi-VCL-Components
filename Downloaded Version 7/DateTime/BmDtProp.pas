unit BmDtProp;

(******************************************************************************
TBmDateProperty

Derived from
    TPropertyEditor

Author name=BOURMAD Mehdi
Author E-mail=bourmad@multimania.com
Author URL=www.multimania.com/bourmad
******************************************************************************)

interface

uses
  WinProcs, Controls, Dialogs, Designeditors,designintf,{DsgnIntf, }Forms, SysUtils,
  BmDtCal, BmDtEdit, BmDtMisc, BmDtPop;

type
{*************** BmDateProperty Property Editor *******************}
  TBmDateProperty = class(TFloatProperty)
  public
    function GetAttributes: TPropertyAttributes; override;
    function GetValue: string; override;
    procedure SetValue (const value: string); override;
    procedure Edit; override;
  end;

{*************** BmDateEditor Component Editor ********************}
  TBmDateEditor = class(TDefaultEditor)
  public
    procedure ExecuteVerb(Index : Integer); override;
    function GetVerb(Index : Integer): string; override;
    function GetVerbCount : Integer; override;
    procedure Edit; override;
  end;

  {*********** tAboutMeProperty ************}
 TAboutMeProperty = class(TPropertyEditor)
  public
    procedure Edit; override;
    function GetAttributes: TPropertyAttributes; override;
    function GetValue: string; override;
  end;

implementation

function ShowDateEditor(Caption : String; aDate: tDateTime) : tDateTime;
var
  DateOrig : tDateTime;
  FrmCalendar : tBmDtCalPop;
begin
  FrmCalendar := tBmDtCalPop.Create (Application);
  FrmCalendar.BorderStyle := bsDialog;
  FrmCalendar.Caption := caption;

  DateOrig := aDate;
  if aDate=0
    then aDate := Now;
  FrmCalendar.Calendar.Date := aDate;

  if FrmCalendar.ShowModal=mrOk
  then begin
    Result := FrmCalendar.Calendar.Date;
  end
  else begin
    Result := DateOrig;
  end;
  FrmCalendar.Free;
end;

{********************* BmDateProperty Property Editor *************************}
function TBmDateProperty.GetAttributes: TPropertyAttributes;
begin
  Result := inherited GetAttributes + [paDialog]
                                    - [paSubProperties];
end;

function TBmDateProperty.GetValue: string;
var
  aDate : tDateTime;
begin
  aDate := GetFloatValue;
  if aDate<>0
    then Result := DateToStr(aDate)
    else Result := IdsValNone;
end;

procedure TBmDateProperty.SetValue (const value: string);
begin
  try
    messagebeep(0);
    SetFloatValue(StrToDate(Value));
  except
    SetFloatValue (0);
  end;
end;

procedure TBmDateProperty.Edit;
var
  aDate : tDateTime;
  aCaption : String;
begin
  aDate := GetFloatValue;

 {$IFNDEF WIN32}  {Delphi 1}
    aCaption := GetComponent(0).Name+'.'+GetName;
 {$ELSE}
   {$IFDEF VER90} {Delphi 2}
      aCaption := GetComponent(0).Name+'.'+GetName;
   {$ELSE}
     {$IFDEF VER93} {C++ Builder}
        aCaption := GetComponent(0).Name+'.'+GetName;
     {$ELSE}        {Delphi 3 and later (?)}
        aCaption := GetComponent(0).GetNamePath+'.'+GetName;
     {$ENDIF}
   {$ENDIF}
 {$ENDIF}

  SetFloatValue (ShowDateEditor (aCaption, aDate));
end;

{********************** DateEditor Component Editor *************************}
procedure TBmDateEditor.ExecuteVerb(Index: Integer);
begin
  Case Index of
    0 : Edit;
  end;
end;

function TBmDateEditor.GetVerb(Index: Integer): String;
begin
  Result := IdsDefaultDate;
end;

function TBmDateEditor.GetVerbCount: Integer;
begin
  Result := 1;
end;

procedure TBmDateEditor.Edit;
var
  aCaption : String;
  aDate : tDateTime;
begin
  if Component is TBmDateEdit
  then begin
    aDate := TBmDateEdit(Component).Date;
    aCaption := Component.Name;
    TBmDateEdit(Component).Date := ShowDateEditor (aCaption, aDate);
  end;
  if Component is TBmCalendar
  then begin
    aDate := TBmCalendar(Component).Date;
    aCaption := Component.Name;
    TBmCalendar(Component).Date := ShowDateEditor (aCaption, aDate);
  end;
end;

{************************* tAboutMeProperty component *************************}
procedure TAboutMeProperty.Edit;
begin
  MessageDlg ('tBmDatePack components '+IdsVersion
              +#13#10'These components are freeware.'
              +#13#10'© 1998-1999 BOURMAD Mehdi'
              +#13#10'http://www.multimania.com/bourmad'
              +#13#10'mailto:bourmad@multimania.com',
              mtInformation,
              [mbOk], 0);
end;

function TAboutMeProperty.GetAttributes: TPropertyAttributes;
begin
  Result := inherited GetAttributes + [paDialog, paReadOnly]
                                    - [paSubProperties];
end;

function TAboutMeProperty.GetValue: string;
begin
  Result := IdsValAbout;
end;

end.

