unit UFrmReferenciaSii;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Grids, Vcl.DBGrids, Data.DB, Vcl.StdCtrls, Vcl.Buttons, DmBD, Data.Win.ADODB,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus,
  cxButtons;

type
  TFrmReferenciaSii = class(TForm)
    DataSource1: TDataSource;
    GroupBox1: TGroupBox;
    DBGrid1: TDBGrid;
    BtnSalir: TcxButton;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    qSS_Query1: TADOQuery;
    procedure DBGrid1DblClick(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmReferenciaSii: TFrmReferenciaSii;

implementation

{$R *.dfm}

procedure TFrmReferenciaSii.BtnSalirClick(Sender: TObject);
begin
 close;
end;

procedure TFrmReferenciaSii.DBGrid1DblClick(Sender: TObject);
var
estado,opcion,s:string;
begin

  estado:=DBGrid1.Fields[2].AsString;

  if estado='Activo' then
        opcion:=' desactivará '
     else
        opcion:=' activará ';

     Application.Title:='Aviso';
   if MessageDlg('Se'+opcion+'la referencia' +#13+DBGrid1.Fields[1].AsString+#13+#13+'¿ESTÁ SEGURO?',mtConfirmation, [mbYes, mbNo], 0) = mrNo then
        exit;


   if estado='Inactivo' then
       s:='Update referencia_sii set activo=1 where id_referencia='+DBGrid1.Fields[0].AsString
     else
       s:='Update referencia_sii set activo=0 where id_referencia='+DBGrid1.Fields[0].AsString;

   ModuloBD.qSS_Qactive.Close;
   ModuloBD.qSS_Qactive.SQL.Clear;
   ModuloBD.qSS_Qactive.SQL.Add(s);
   Application.Title:='Aviso';
try
   ModuloBD.qSS_Qactive.ExecSQL;
   ShowMessage('Se actualizó la referencia');
Except
   ShowMessage('Error al actualizar la referencia');
end;

qSS_Query1.Close;
qSS_Query1.Open;
end;

end.
