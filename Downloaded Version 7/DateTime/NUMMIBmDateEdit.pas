unit NUMMIBmDateEdit;

interface

uses
  Windows, Messages, SysUtils, Classes, Controls, StdCtrls, BmDtEdit;

type
  TNUMMIBmDateEdit = class(TBmDateEdit)
  Private
    { Private declarations }
    FReadOnly: Boolean;
  Protected
    { Protected declarations }
    procedure WndProc(var Message: TMessage); override;
  Public
    { Public declarations }
    Constructor Create(AOwner: TComponent); override;
    function CanFocus:boolean; Override;
    procedure PopupCalendar (Sender: TObject); override;
    procedure ClearDate(Sender: TObject); override;
  Published
    { Published declarations }
    Property ReadOnly: Boolean Read FReadOnly Write FReadOnly;
  End;

procedure Register;

implementation

function TNUMMIBmDateEdit.CanFocus: boolean;
begin
  if readonly then
    result:=false
  else
    result:=Inherited CanFocus;
end;

procedure TNUMMIBmDateEdit.WndProc(var Message: TMessage);
begin

  case Message.Msg of
    WM_MOUSEFIRST..WM_MOUSELAST:
         if ReadOnly and (not (csDesigning in ComponentState)) then Exit;
    WM_KEYFIRST..WM_KEYLAST:
         if ReadOnly and (not (csDesigning in ComponentState)) then Exit;
  end;

  Inherited WndProc(Message);

end;

procedure TNUMMIBmDateEdit.PopupCalendar (Sender: TObject);
begin
  if readonly then
    exit
  else
    Inherited PopupCalendar(Sender);
end;

procedure TNUMMIBmDateEdit.ClearDate(Sender: TObject);
begin
  if readonly then
    exit
  else
    Inherited ClearDate(Sender);
end;

Constructor TNUMMIBmDateEdit.Create(AOwner: TComponent);
Begin
  FReadOnly:= True;
  Inherited Create(AOwner);
End;


procedure Register;
begin
  RegisterComponents('NUMMI Derived', [TNUMMIBmDateEdit]);
end;

end.
