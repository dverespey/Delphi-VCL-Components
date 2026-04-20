unit BmDtReg;

(******************************************************************************
DatePack - Version 5.0

TBmDateEdit     - Date Edit component with drop-down calendar.
TBmDbDateEdit   - Same as tBmDateEdit, but data-aware version.
TBmDateFromTo   - Panel with DateFrom and DateTo fields.
TBmCalendar     - Calendar component.
TBmDateProperty - Property editor for Date Fields.

*******************************************************************************
Author name=BOURMAD Mehdi
Author E-mail=bourmad@multimania.com
Author URL=www.multimania.com/bourmad
******************************************************************************)

{If you have problems with these lines, remove them and mail me
 which compiler you have. I will correct it for future versions}
{$IFDEF WIN32} {Only for 32 bits compilers}
  {$IFNDEF VER90} {Doesn't works with Delphi 2}
    {$IFNDEF VER100} {Doesn't works with Delphi 3}
      {$ObjExportAll On} {export all objects (for C++Builder 3.0)}
    {$ENDIF}
  {$ENDIF}
{$ENDIF}

interface

uses
  Classes,Designeditors,designintf,Dialogs,
  BmDtEdit,
  BmDtEdFT,
  BmDtEdDB,
  BmDtCal,
  BmDtCaDB,
  BmDtMisc,
  BmDtProp;


type
  {*********** tAboutMeProperty ************}
  TAboutMeProperty = class(TPropertyEditor)
  public
    procedure Edit; override;
    function GetAttributes: TPropertyAttributes; override;
    function GetValue: string; override;
  end;

procedure Register;

implementation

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



procedure Register;
begin
  RegisterComponents('BmSuite', [TBmCalendar]);
  RegisterComponents('BmSuite', [TBmDBCalendar]);
  RegisterComponents('BmSuite', [TBmDateEdit]);
  RegisterComponents('BmSuite', [TBmDbDateEdit]);
  RegisterComponents('BmSuite', [TBmDateFromTo]);
  RegisterPropertyEditor (TypeInfo(TAboutMeProperty), TBmCalendar,
                          'ABOUT', TAboutMeProperty);
  RegisterPropertyEditor (TypeInfo(TAboutMeProperty), TBmDateEdit,
                          'ABOUT', TAboutMeProperty);
  RegisterPropertyEditor (TypeInfo(TAboutMeProperty), TBmDateFromTo,
                          'ABOUT', TAboutMeProperty);
  RegisterPropertyEditor (TypeInfo(TDateTime), tComponent, 'DATE', TBmDateProperty);

  RegisterComponentEditor(TBmDateEdit, TBmDateEditor);
  RegisterComponentEditor(TBmCalendar, TBmDateEditor);
end;

end.
