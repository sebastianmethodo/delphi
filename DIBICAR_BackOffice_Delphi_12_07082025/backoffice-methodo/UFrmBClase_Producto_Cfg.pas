unit UFrmBClase_Producto_Cfg;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, Mask, Db,  Data.Win.ADODB;

type
  TFrmBClase_Producto_Cfg = class(TForm)
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    Borrar: TButton;
    Cancelar: TButton;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    DBEdit1: TDBEdit;
    cboNombre: TDBLookupComboBox;
    txtCodigo: TEdit;
    txtNombre: TEdit;
    txtDescripcion: TEdit;
    Dcpc: TDataSource;
    DBEdit2: TDBEdit;
    tSScpc: TADOTable;
    cpcId_ClaseProducto: TIntegerField;
    cpcId_CentroIngreso: TIntegerField;
    cpcId_Impresora: TIntegerField;
    cpcId_PeriodoAtencion: TIntegerField;
    cpcPrecio: TIntegerField;
    procedure BorrarClick(Sender: TObject);
    procedure CancelarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }


  end;

var
  FrmBClase_Producto_Cfg: TFrmBClase_Producto_Cfg;

implementation
uses UfrmMClase_producto_Cfg, DmBD, shared;
{$R *.DFM}
//****************************************************************************//
procedure TFrmBClase_Producto_Cfg.BorrarClick(Sender: TObject);
var sql:string;
begin
  if cboNombre.Text='' then
  begin
     Application.MessageBox('¡Seleccione nombre!','Error',MB_ICONERROR);
     cboNombre.SetFocus;
     Exit;
  end;

  if Trim(txtCodigo.Text)=Trim(DbEdit1.Text) then
  begin
     Application.MessageBox('¡No puede seleccionar el mismo código!','Error',MB_ICONERROR);
     cboNombre.SetFocus;
     Exit;
  end;

  //ENVIAR A OTRA CLASE PRODUCTO
  sql:='UPDATE clase_prod_cfg SET '
           +'id_claseproducto='''+dbedit1.Text+''' '
      +'WHERE '
           +'id_claseproducto='''+txtCodigo.Text+'''';
  PQueryADO(ModuloBD.qSS_QClaseProductoCFG,sql,'e','Actualiza id_claseproducto');

  //ELIMINAR
  sql:='DELETE FROM clase_producto '
      +'WHERE id_claseproducto='''+txtCodigo.Text+'''';
  PQueryADO(ModuloBD.qSS_QClaseProductoCFG,sql,'e','Elimina clase de producto');
  ModuloBD.qSS_QClaseProducto.Active:=False;
  ModuloBD.qSS_QClaseProducto.Active:=True;
  FrmMClase_Producto_Cfg.FormActivate(Sender);
  Close;

end;
//****************************************************************************//
procedure TFrmBClase_Producto_Cfg.CancelarClick(Sender: TObject);
begin
  ModuloBD.qSS_QClaseProductoCFG.Close;
  Close;
end;
//****************************************************************************//
procedure TFrmBClase_Producto_Cfg.FormActivate(Sender: TObject);
var
  sql:string;
begin
  sql:='SELECT id_claseproducto FROM '
      +'clase_prod_cfg WHERE id_claseproducto='''+Trim(txtCodigo.Text)+'''';
  PQueryADO(ModuloBD.qSS_QClaseProductoCFG,sql,'o','Consulta id de clase_prod_cfg');
  if ModuloBD.qSS_QClaseProductoCFG.RecordCount=0 then
     Exit;

  //ACTIVAR
  GroupBox2.visible:=true;
  
end;
//****************************************************************************//
procedure TFrmBClase_Producto_Cfg.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  ModuloBD.qSS_QClaseProductoCFG.Close;
end;
//****************************************************************************//

end.
