unit RE;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls,
  RegExpr;

type
  TForm1 = class(TForm)
    leExpr: TLabeledEdit;
    leData: TLabeledEdit;
    procedure leDataKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }

    procedure CheckValue (value : string);
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}



procedure TForm1.CheckValue (value : string);
var
  re    : TRegExpr;
begin
  re := TRegExpr.Create;
  re.Expression := leExpr.Text;
  if (re.Exec (value)) then
    leData.Color := clLime
  else
    leData.Color := clRed;
end;


procedure TForm1.leDataKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_Return) and (leData.Text <> '') then
  begin
    CheckValue (leData.Text);
    leData.SelectAll;
  end;
end;

end.

