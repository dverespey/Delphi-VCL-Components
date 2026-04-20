unit prgform;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls;

type
  Tprogform = class(TForm)
    ProgressBar1: TProgressBar;
    LFilename: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  progform: Tprogform;

implementation

{$R *.DFM}

end.
