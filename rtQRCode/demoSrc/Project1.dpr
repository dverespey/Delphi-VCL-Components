program Project1;

uses
  Forms,
  QRCodeDemo in 'QRCodeDemo.pas' {QRCodeDemoForm};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TQRCodeDemoForm, QRCodeDemoForm);
  Application.Run;
end.
