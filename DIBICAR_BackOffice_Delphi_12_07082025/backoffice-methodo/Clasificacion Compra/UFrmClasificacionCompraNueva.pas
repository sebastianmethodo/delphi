unit UFrmClasificacionCompraNueva;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Data.DB, cxGraphics,
  dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmClasificacionCompraNueva = class(TForm)
    Codigo: TLabel;
    Cod_clasificacion: TEdit;
    Descripcion: TLabel;
    clas_descripcion: TEdit;
    Button1: TcxButton;
    Button2: TcxButton;
    txt_estado: TEdit;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmClasificacionCompraNueva: TFrmClasificacionCompraNueva;

implementation

{$R *.dfm}
uses
UFrmClasificacionCompra, DmBD;

procedure TFrmClasificacionCompraNueva.Button1Click(Sender: TObject);
var
   sql,mensaje:String;
begin

   if Cod_clasificacion.Text = '' then begin

      ShowMessage('Debe establecer el ID de la clasificación de compra.');
      exit;

   end;

   if clas_descripcion.Text = '' then begin

      ShowMessage('Debe ingresar Clasificacion');
      exit;

   end;

   sql :=' select descripcion from clasificacion_compra where descripcion='''+UpperCase(clas_descripcion.Text)+''' and id_clasificacioncompra<>'''+Cod_clasificacion.Text+'''';

   ModuloBD.qSS_Q_IdClasificacion.Close;
   ModuloBD.qSS_Q_IdClasificacion.SQL.Clear;
   ModuloBD.qSS_Q_IdClasificacion.SQL.Add(sql);
   ModuloBD.qSS_Q_IdClasificacion.Open;

   if not ModuloBD.qSS_Q_IdClasificacion.Eof then begin

      ShowMessage('La clasificacion ya existe');
      clas_descripcion.Text:='Nueva Clasificacion';

      clas_descripcion.SetFocus;
      exit;

   end;

   if txt_estado.Text='Nuevo' then begin

      sql := 'Insert into clasificacion_compra (descripcion) values ('''+UpperCase(clas_descripcion.Text)+''')';

      ModuloBD.qSS_Q_IdClasificacion.Close;
      ModuloBD.qSS_Q_IdClasificacion.SQL.Clear;
      ModuloBD.qSS_Q_IdClasificacion.SQL.Add(sql);

      mensaje:='Se agrego la nueva clasificación';

   end;

   if txt_estado.Text='Edita' then begin

      sql := 'update clasificacion_compra set descripcion='''+UpperCase(clas_descripcion.text)+''' '
            +'where id_clasificacioncompra='+Cod_clasificacion.Text;

      ModuloBD.qSS_Q_IdClasificacion.Close;
      ModuloBD.qSS_Q_IdClasificacion.SQL.Clear;
      ModuloBD.qSS_Q_IdClasificacion.SQL.Add(sql);
      mensaje:='Ha sido modificada';

   end;

   try

      ModuloBD.qSS_Q_Idclasificacion.ExecSQL;

      Application.Title:='Aviso';

      ShowMessage(mensaje);

      FrmClasificacionCompra.qSS_Q_Clasificacion.Close;
      FrmClasificacionCompra.qSS_Q_Clasificacion.Open;

      close;

   except

      ShowMessage('Ocurrio Un error');
      exit;

   end;

end;

procedure TFrmClasificacionCompraNueva.Button2Click(Sender: TObject);
begin
  close;
end;

end.
