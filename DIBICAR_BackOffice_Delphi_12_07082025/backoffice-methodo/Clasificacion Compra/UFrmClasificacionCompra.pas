unit UFrmClasificacionCompra;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  Vcl.Grids, Vcl.DBGrids, Data.DB, Data.Win.ADODB, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmClasificacionCompra = class(TForm)
    compra: TDBGrid;
    Panel1: TPanel;
    BitBtn1: TcxButton;
    BitBtn2: TcxButton;
    BitBtn3: TcxButton;
    BtnSalir: TcxButton;
    DataSource1: TDataSource;
    qSS_Q_Clasificacion: TADOQuery;
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure compraDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
FrmClasificacionCompra:TFrmClasificacionCompra;
implementation

{$R *.dfm}
uses
UfrmClasificacionCompraNueva, DmBD;

procedure TFrmClasificacionCompra.BitBtn1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmClasificacionCompraNueva,frmClasificacionCompraNueva);
  FrmClasificacionCompraNueva.Cod_clasificacion.text:=compra.Fields[0].asstring;
  FrmClasificacionCompraNueva.clas_descripcion.text:=compra.Fields[1].asstring;
  FrmClasificacionCompraNueva.txt_estado.Text:='Edita';
  FrmClasificacionCompraNueva.Caption:='Clasificacion Compra (Edita)';
  FrmClasificacionCompraNueva.ShowModal;
  FrmClasificacionCompraNueva.Destroy;
end;

procedure TFrmClasificacionCompra.BitBtn2Click(Sender: TObject);
var
   sql : string;
begin

   Application.CreateForm(TFrmClasificacionCompraNueva,frmClasificacionCompraNueva);

   FrmClasificacionCompraNueva.Caption:='Clasificación Compra (Nueva)';
   FrmClasificacionCompraNueva.txt_estado.Text:='Nuevo';

   sql := 'select max(id_clasificacioncompra) as maximo from clasificacion_compra';

   ModuloBD.qSS_Q_IdClasificacion.Close;
   ModuloBD.qSS_Q_IdClasificacion.SQL.Clear;
   ModuloBD.qSS_Q_IdClasificacion.SQL.Add(sql);
   ModuloBD.qSS_Q_IdClasificacion.Open;

   if   ModuloBD.qSS_Q_IdClasificacion.FieldByName('Maximo').AsString = ''
   then FrmClasificacionCompraNueva.Cod_clasificacion.Text:='1'
   else FrmClasificacionCompraNueva.Cod_clasificacion.Text:=IntToStr(ModuloBD.qSS_Q_IdClasificacion.FieldByName('maximo').AsInteger+1);

   FrmClasificacionCompraNueva.ShowModal;
   FrmClasificacionCompraNueva.Destroy;

end;

procedure TFrmClasificacionCompra.compraDblClick(Sender: TObject);
begin
  Application.CreateForm(TFrmClasificacionCompraNueva,frmClasificacionCompraNueva);
  FrmClasificacionCompraNueva.Cod_clasificacion.text:=compra.Fields[0].asstring;
  FrmClasificacionCompraNueva.clas_descripcion.text:=compra.Fields[1].asstring;
  FrmClasificacionCompraNueva.txt_estado.Text:='Edita';
  FrmClasificacionCompraNueva.Caption:='Clasificación Compra (Edita)';
  FrmClasificacionCompraNueva.ShowModal;
  FrmClasificacionCompraNueva.Destroy;
end;

end.
