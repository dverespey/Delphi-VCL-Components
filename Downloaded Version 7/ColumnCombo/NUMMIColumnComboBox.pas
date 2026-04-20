unit NUMMIColumnComboBox;

interface

uses
  Windows, Messages, SysUtils, Classes, Controls, StdCtrls, AdvCombo,
  ColCombo;

type
  TNUMMIColumnComboBox = class(TColumnComboBox)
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
  Published
    { Published declarations }
    Property ReadOnly: Boolean Read FReadOnly Write FReadOnly;
  End;

procedure Register;

implementation

function TNUMMIColumnComboBox.CanFocus: boolean;
begin
  if readonly then
    result:=false
  else
    result:=Inherited CanFocus;
end;

procedure TNUMMIColumnComboBox.WndProc(var Message: TMessage);
begin

  case Message.Msg of
    WM_MOUSEFIRST..WM_MOUSELAST:
         if ReadOnly and (not (csDesigning in ComponentState)) then Exit;
    WM_KEYFIRST..WM_KEYLAST:
         if ReadOnly and (not (csDesigning in ComponentState)) then Exit;
  end;

  Inherited WndProc(Message);

end;

Constructor TNUMMIColumnComboBox.Create(AOwner: TComponent);
Begin
  FReadOnly:= True;
  Inherited Create(AOwner);
End;

procedure Register;
begin
  RegisterComponents('NUMMI Derived', [TNUMMIColumnComboBox]);
end;

end.
