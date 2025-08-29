unit Unit2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, Aligrid, Buttons;

type
  TfrmVerReceta = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    txtIDReceta: TEdit;
    G: TStringAlignGrid;
    btnCerrar: TBitBtn;
    txtNombreReceta: TEdit;
    Label2: TLabel;
    procedure btnCerrarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmVerReceta: TfrmVerReceta;

implementation

{$R *.DFM}
//****************************************************************************//
procedure TfrmVerReceta.btnCerrarClick(Sender: TObject);
begin
  Close;
end;
//****************************************************************************//
end.
