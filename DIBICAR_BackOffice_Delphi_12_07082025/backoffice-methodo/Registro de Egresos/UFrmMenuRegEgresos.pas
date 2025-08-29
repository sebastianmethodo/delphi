unit UFrmMenuRegEgresos;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, Grids, DBGrids, StdCtrls, Buttons, ExtCtrls, DmBD,
  Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmMenuRegEgresos = class(TForm)
    Panel1: TPanel;
    Editar: TcxButton;
    Nuevo: TcxButton;
    Borrar: TcxButton;
    BtnSalir: TcxButton;
    GroupBox1: TGroupBox;
    EBus: TEdit;
    db_RegEgreso: TDBGrid;
    dRegEgreso: TDataSource;
    qSS_qRegEgreso: TADOQuery;
    qSS_qRegEgresoID_RUTAEGRESO: TAutoIncField;
    qSS_qRegEgresoRUTA_DISCO: TWideStringField;
    qSS_qRegEgresoDESCRIPCION: TWideMemoField;
    qSS_qRegEgresoFECHA: TDateField;
    procedure BtnSalirClick(Sender: TObject);
    procedure NuevoClick(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure EBusChange(Sender: TObject);
    procedure db_RegEgresoDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMenuRegEgresos: TFrmMenuRegEgresos;

implementation

uses UFrmRegistrarEgresos, UFrmEditaRegEgresos;

{$R *.dfm}

procedure TFrmMenuRegEgresos.BtnSalirClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmMenuRegEgresos.NuevoClick(Sender: TObject);
begin
   Application.CreateForm(TFrmRegistrarEgresos, FrmRegistrarEgresos);
   FrmRegistrarEgresos.ShowModal;
   FrmRegistrarEgresos.Destroy;
end;

procedure TFrmMenuRegEgresos.EditarClick(Sender: TObject);
var
  s:String;
  Ruta:string;
begin
   if qSS_qRegEgreso.RecordCount = 0 then begin
       ShowMessage('No existen Registros de Egresos que editar!!!');
       Exit;
   end;

   Application.CreateForm(TFrmEditaRegEgresos, FrmEditaRegEgresos);  

   FrmEditaRegEgresos.cbx_fecha.DateTime:=StrToDate(qSS_qRegEgresoFECHA.AsString);
   FrmEditaRegEgresos.Txt_Codigo.Text:=qSS_qRegEgresoID_RUTAEGRESO.AsString;
   Ruta:=StringReplace(Trim(qSS_qRegEgresoRUTA_DISCO.AsString),'&','\',[rfReplaceAll]);
   FrmEditaRegEgresos.Image1.Picture.LoadFromFile(Ruta);
   FrmEditaRegEgresos.Txt_Descripcion.Text:=qSS_qRegEgresoDESCRIPCION.AsString;
   FrmEditaRegEgresos.Txt_Destino.Text:=Ruta;

   FrmEditaRegEgresos.ShowModal;
   FrmEditaRegEgresos.Destroy;
    
end;

procedure TFrmMenuRegEgresos.EBusChange(Sender: TObject);
begin
     qSS_qRegEgreso.Filtered:=True;
     qSS_qRegEgreso.Filter:= 'Descripcion ='+#39+EBus.text+'*'+#39;

     if qSS_qRegEgreso.eof then begin
          qSS_qRegEgreso.Filtered:=false;
          EBus.Text:='';
     end;
end;

procedure TFrmMenuRegEgresos.db_RegEgresoDblClick(Sender: TObject);
begin
   Editar.Click;
end;

end.
