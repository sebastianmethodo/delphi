
unit Main;

interface

uses Windows, SysUtils, Classes, Graphics, Forms, Controls, Menus,
  StdCtrls, Dialogs, Buttons, Messages, ExtCtrls, ComCtrls, Db, DBTables,
  quickrpt, DBCtrls,consts,shellapi,shared;

type
  TMainForm = class(TForm)
    MainMenu1: TMainMenu;
    File1: TMenuItem;
    Window1: TMenuItem;
    Help1: TMenuItem;
    FileExitItem: TMenuItem;
    WindowCascadeItem: TMenuItem;
    WindowTileItem: TMenuItem;
    WindowArrangeItem: TMenuItem;
    HelpAboutItem: TMenuItem;
    WindowMinimizeItem: TMenuItem;
    SpeedPanel: TPanel;
    ExitBtn: TSpeedButton;
    BD1: TMenuItem;
    Artculos1: TMenuItem;
    Recetas1: TMenuItem;
    N2: TMenuItem;
    Familias1: TMenuItem;
    Bodegas1: TMenuItem;
    Operadores1: TMenuItem;
    Perfiles1: TMenuItem;
    Datos1: TMenuItem;
    Factura: TMenuItem;
    GruposArtculos1: TMenuItem;
    Unidades1: TMenuItem;
    Transferencias1: TMenuItem;
    Query: TQuery;
    SubRecetas1: TMenuItem;
    Proveedores1: TMenuItem;
    GuaDespacho1: TMenuItem;
    Factura1: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    Operadores2: TMenuItem;
    ArticulosFaltantes1: TMenuItem;
    Estndar1: TMenuItem;
    Congua1: TMenuItem;
    Singua1: TMenuItem;
    N5: TMenuItem;
    N6: TMenuItem;
    Configuracin1: TMenuItem;
    Cotizaciones1: TMenuItem;
    N7: TMenuItem;
    ConfSistema1: TMenuItem;
    GruposMayores1: TMenuItem;
    QRCompositeReport1: TQRCompositeReport;
    StatusBar: TPanel;
    CentroIngreso1: TMenuItem;
    ClaseProductoCFG1: TMenuItem;
    PeriodosdeAtencion1: TMenuItem;
    ClaseProducto1: TMenuItem;
    Table1: TTable;
    Table1Logo: TGraphicField;
    ado: TDBImage;
    DataSource1: TDataSource;
    FormasdePago1: TMenuItem;
    Qproducto: TQuery;
    QReceta: TQuery;
    Qsub_receta: TQuery;
    Qarticulo: TQuery;
    QrecetaXInv: TQuery;
    QUpdate: TQuery;
    Rpt: TTable;
    RptNrep: TIntegerField;
    Table1Id_Conf: TAutoIncField;
    Table1Rut: TStringField;
    Table1Nombre: TStringField;
    Table1Direccion: TStringField;
    Table1Telefono: TStringField;
    Table1Fax: TStringField;
    Table1Email: TStringField;
    Table1RutContacto: TStringField;
    Table1Contacto: TStringField;
    Table1Tel_contacto: TStringField;
    Table1Observacion: TStringField;
    Table1DiaFiscal: TDateField;
    Ayuda1: TMenuItem;
    ProgressBar: TProgressBar;
    PagoFacturas1: TMenuItem;
    Table1Comision: TFloatField;
    Table1pie1: TStringField;
    Table1pie2: TStringField;
    Table1pie3: TStringField;
    Table1pie4: TStringField;
    Table1pie5: TStringField;
    Table1pie6: TStringField;
    Table1pie7: TStringField;
    Table1pie8: TStringField;
    Table1pie9: TStringField;
    Table1pie10: TStringField;
    MayorArtculo1: TMenuItem;
    ConsumoDirecto: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure FileNewItemClick(Sender: TObject);
    procedure WindowCascadeItemClick(Sender: TObject);
    procedure UpdateMenuItems(Sender: TObject);
    procedure WindowTileItemClick(Sender: TObject);
    procedure WindowArrangeItemClick(Sender: TObject);
    procedure FileCloseItemClick(Sender: TObject);
    procedure FileExitItemClick(Sender: TObject);
    procedure FileSaveItemClick(Sender: TObject);
    procedure FileSaveAsItemClick(Sender: TObject);
    procedure CutItemClick(Sender: TObject);
    procedure CopyItemClick(Sender: TObject);
    procedure PasteItemClick(Sender: TObject);
    procedure WindowMinimizeItemClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure HelpAboutItemClick(Sender: TObject);
    procedure Perfiles1Click(Sender: TObject);
    procedure Artculos1Click(Sender: TObject);
    procedure Recetas1Click(Sender: TObject);
    procedure Unidades1Click(Sender: TObject);
    procedure GruposArtculos1Click(Sender: TObject);
    procedure Bodegas1Click(Sender: TObject);
    procedure Transferencias1Click(Sender: TObject);
    procedure SubRecetas1Click(Sender: TObject);
    procedure Proveedores1Click(Sender: TObject);
    procedure GuaDespacho1Click(Sender: TObject);
    procedure Operadores2Click(Sender: TObject);
    procedure ArticulosFaltantes1Click(Sender: TObject);
    procedure Estndar1Click(Sender: TObject);
    procedure Congua1Click(Sender: TObject);
    procedure Singua1Click(Sender: TObject);
    procedure Cotizaciones1Click(Sender: TObject);
    procedure Configuracin1Click(Sender: TObject);
    procedure ConfSistema1Click(Sender: TObject);
    procedure GruposMayores1Click(Sender: TObject);
    procedure Familias1Click(Sender: TObject);
    procedure CentroIngreso1Click(Sender: TObject);
    procedure ClaseProductoCFG1Click(Sender: TObject);
    procedure ClaseProducto1Click(Sender: TObject);
    procedure PeriodosdeAtencion1Click(Sender: TObject);
    procedure FormasdePago1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Ayuda1Click(Sender: TObject);
    procedure PagoFacturas1Click(Sender: TObject);
    procedure MayorArtculo1Click(Sender: TObject);
    procedure ConsumoDirectoClick(Sender: TObject);
  private
    { Private declarations }
    procedure CreateMDIChild(const Name: string);
    procedure ShowHint(Sender: TObject);
  public
    { Public declarations }
    login:string;
  end;

var
  MainForm: TMainForm;
implementation

{$R *.DFM}

uses ChildWin, About,  UFrmPrefil,  UFrmIngArt,
  UReceta, UFrmMrecetas, UFrmMArticulos, UFrmMFacturas, UFrmUnid,
   DmBD, UFrmMensaje,
  {UFrmCierreBodega,} UFrmSubRecetas, UFrmMSubRecetas,
  UFrmMProv, {UFormMClientes,} UFormOrdencompra, UFormMGuia, UFrmMFactura,
  UFrmOperadores, UFormOrdencompra1,
  UFormMCotizacion, UFormMConfigPantalla,
  UFrmMUnidades, UFrmMPerfil, UFrmMOperador,
  UFrmMGrupoMay, UFrmMGrupoArt, UFrmMBodega, UFormMFamilia, UFrmRegistro,
  UfrmBCentroIngreso, UfrmCentroIngreso,
  UFrmMCentroIngreso, UFrmBClase_Producto, UFrmMClase_Producto, UFrmClase_Producto,
  UFrmClase_Producto_cfg, UFrmMClase_Producto_cfg, UFrmBClase_Producto_cfg,
  UFrmEPeriodoAtencion,   UFrmMPeriodoAtencion,UfrmmFormapago,
  UfrmFormapago, UFrmLogin,
  UFormPrintHarticulo, UFormprintHProv, UFrmMTransferencias, UFrmRegistra,
  UFrmMConfigPantalla, UfrmFactProv, UFrmGMayorArt, UFrmConsumodirecto;

procedure TMainForm.FormCreate(Sender: TObject);
begin
  ShortDateFormat:='MM/DD/YYYY';
  Application.OnHint := ShowHint;
  Screen.OnActiveFormChange := UpdateMenuItems;
  THOUSANDSEPARATOR:=',';
  DecimalSeparator:='.';
  SetFormats;
  ActualizaBD;
 // frmRegistra.showmodal;
end;

procedure TMainForm.ShowHint(Sender: TObject);
begin
     StatusBar.Caption := Application.Hint;
end;

procedure TMainForm.CreateMDIChild(const Name: string);
var
  Child: TMDIChild;
begin
  { create a new MDI child window }
  Child := TMDIChild.Create(Application);
  Child.Caption := Name;
end;

procedure TMainForm.FileNewItemClick(Sender: TObject);
begin
  CreateMDIChild('NONAME' + IntToStr(MDIChildCount + 1));
end;

procedure TMainForm.FileCloseItemClick(Sender: TObject);
begin
  if ActiveMDIChild <> nil then
    ActiveMDIChild.Close;
end;

procedure TMainForm.FileSaveItemClick(Sender: TObject);
begin
  { save current file (ActiveMDIChild points to the window) }
end;

procedure TMainForm.FileSaveAsItemClick(Sender: TObject);
begin
  { save current file under new name }
end;

procedure TMainForm.FileExitItemClick(Sender: TObject);
begin
  Close;
end;

procedure TMainForm.CutItemClick(Sender: TObject);
begin
  {cut selection to clipboard}
end;

procedure TMainForm.CopyItemClick(Sender: TObject);
begin
  {copy selection to clipboard}
end;

procedure TMainForm.PasteItemClick(Sender: TObject);
begin
  {paste from clipboard}
end;

procedure TMainForm.WindowCascadeItemClick(Sender: TObject);
begin
  Cascade;
end;

procedure TMainForm.WindowTileItemClick(Sender: TObject);
begin
  Tile;
end;

procedure TMainForm.WindowArrangeItemClick(Sender: TObject);
begin
  ArrangeIcons;
end;

procedure TMainForm.WindowMinimizeItemClick(Sender: TObject);
var
  I: Integer;
begin
  { Must be done backwards through the MDIChildren array }
  for I := MDIChildCount - 1 downto 0 do
    MDIChildren[I].WindowState := wsMinimized;
end;

procedure TMainForm.UpdateMenuItems(Sender: TObject);
begin
  {leCloseItem.Enabled := MDIChildCount > 0;
  FileSaveItem.Enabled := MDIChildCount > 0;
  FileSaveAs                                    Item.Enabled := MDIChildCount > 0;
  SaveBtn.Enabled := MDIChildCount > 0;
  CutBtn.Enabled := MDIChildCount > 0;
  CopyBtn.Enabled := MDIChildCount > 0;
  PasteBtn.Enabled := MDIChildCount > 0;
  WindowCascadeItem.Enabled := MDIChildCount > 0;
  WindowTileItem.Enabled := MDIChildCount > 0;
  WindowArrangeItem.Enabled := MDIChildCount > 0;
  WindowMinimizeItem.Enabled := MDIChildCount > 0;}
end;

procedure TMainForm.FormDestroy(Sender: TObject);
begin
  Screen.OnActiveFormChange := nil;
end;

procedure TMainForm.HelpAboutItemClick(Sender: TObject);
begin
  Application.CreateForm(TAboutBox, AboutBox);
  AboutBox.ShowModal;
  AboutBox.Destroy;
end;

procedure TMainForm.Perfiles1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmMPerfil, FrmMPerfil);
  FrmMPerfil.ShowModal;
  FrmMPerfil.Destroy;
end;

procedure TMainForm.Artculos1Click(Sender: TObject);
begin
  FrmMArticulos.ShowModal;
  FrmMArticulos.Destroy;
  Application.CreateForm(TFrmMArticulos, FrmMArticulos);
end;

procedure TMainForm.Recetas1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmMRecetas, FrmMRecetas);
  FrmMRecetas.ShowModal;
  FrmMRecetas.Destroy;
end;

procedure TMainForm.Unidades1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmMUnidades, FrmMUnidades);
  FrmMUnidades.ShowModal;
  FrmMUnidades.Destroy;
end;

procedure TMainForm.GruposArtculos1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmMGrupoArt, FrmMGrupoArt);
  FrmMGrupoArt.ShowModal;
  FrmMGrupoArt.Destroy;
end;

procedure TMainForm.Bodegas1Click(Sender: TObject);
begin
   Application.CreateForm(TFrmMBodega, FrmMBodega);
   FrmMBodega.ShowModal;
   FrmMBodega.Destroy;
end;

procedure TMainForm.Transferencias1Click(Sender: TObject);
begin
 Application.CreateForm(TFrmmTransferencias, FrmmTransferencias);
 FrmmTransferencias.Qtrans.close;
 FrmmTransferencias.ShowModal;
 FrmmTransferencias.Qtrans.open;
 FrmmTransferencias.Destroy;
end;

procedure TMainForm.SubRecetas1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmMSubRecetas, FrmMSubRecetas);
  FrmMSubRecetas.ShowModal;
  FrmMSubRecetas.Destroy;
end;

procedure TMainForm.Proveedores1Click(Sender: TObject);
begin
  FormMProv.ShowModal;
  FormMProv.Destroy;
  Application.CreateForm(TFormMProv, FormMProv);
end;

procedure TMainForm.GuaDespacho1Click(Sender: TObject);
begin
  Application.CreateForm(TFormMGuia, FormMGuia);
  FormMguia.ShowModal;
  FormMguia.Destroy;
end;

procedure TMainForm.Operadores2Click(Sender: TObject);
begin
  Application.CreateForm(TFrmMOperador, FrmMOperador);
  FrmMOperador.ShowModal;
  FrmMOperador.Destroy;
end;

procedure TMainForm.ArticulosFaltantes1Click(Sender: TObject);
begin
  Application.CreateForm(TFormOrdencompra, FormOrdencompra);
  FormOrdenCompra.ShowModal;
  FormOrdenCompra.Destroy;
end;

procedure TMainForm.Estndar1Click(Sender: TObject);
begin
  Application.CreateForm(TFormOrdencompra1, FormOrdencompra1);
  FormOrdenCompra1.ShowModal;
  FormOrdenCompra1.Destroy;
end;

procedure TMainForm.Congua1Click(Sender: TObject);
begin
     Application.CreateForm(TFrmMFactura, FrmMFactura);
     FrmMFactura.QOrden.Close;
     FrmMFactura.QOrden.Sql.Clear;
     FrmMFactura.QOrden.Sql.Add('Select f.id_factura,f.nfactura,f.id_proveedor,'
     +' f.fecha,f.total,f.observacion,'
     +' p.rut,p.dv,p.nombre,f.observacionUsuario'
     +' from factura f , proveedor p where f.id_proveedor=p.id_proveedor and f.Observacion='+'"'+'"'+'order by p.nombre,f.nfactura');
     FrmMFactura.QOrden.Open;
     FrmMFactura.Caption:=FrmMFactura.Caption+' Con Guias de Despacho';
     FrmMFactura.marca.Text:='1';
     FrmMFactura.ShowModal;
     FrmMFactura.Destroy;
end;

procedure TMainForm.Singua1Click(Sender: TObject);
begin
     Application.CreateForm(TFrmMFactura, FrmMFactura);
     FrmMFactura.QOrden.Close;
     FrmMFactura.QOrden.Sql.Clear;
     FrmMFactura.QOrden.Sql.Add('Select f.id_factura,f.nfactura,f.id_proveedor,'
     +' f.fecha,f.total,f.observacion,'
     +' p.rut,p.dv,p.nombre,f.observacionUsuario'
     +' from factura f , proveedor p where f.id_proveedor=p.id_proveedor and f.Observacion='+Chr(39)+'SIN GUIA'+Chr(39)+'order by p.nombre,f.nfactura');
     FrmMFactura.QOrden.Open;
     FrmMFactura.marca.Text:='2';
          FrmMFactura.Caption:=FrmMFactura.Caption+' Sin Guias de Despacho';
     FrmMFactura.ShowModal;
     FrmMFactura.Destroy;
end;

procedure TMainForm.Cotizaciones1Click(Sender: TObject);
begin
  Application.CreateForm(TFormMCotizacion, FormMCotizacion);
  FormMCotizacion.ShowModal;
  FormMCotizacion.Destroy;
end;

procedure TMainForm.Configuracin1Click(Sender: TObject);
begin
    Application.CreateForm(TFrmMConfigPantalla, FrmMConfigPantalla);
    FrmMconfigpantalla.ShowModal;
    FrmMconfigpantalla.Destroy;
end;

procedure TMainForm.ConfSistema1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmRegistro, FrmRegistro);
  FrmRegistro.ShowModal;
  FrmRegistro.Destroy;
end;

procedure TMainForm.GruposMayores1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmMGrupoMay, FrmMGrupoMay);
  FrmMGrupoMay.ShowModal;
  FrmMGrupoMay.Destroy;
end;

procedure TMainForm.Familias1Click(Sender: TObject);
begin
 Application.CreateForm(TFormMFamilia,FormMFamilia);
 FormMFamilia.ShowModal;
 FormMFamilia.Destroy;
end;

procedure TMainForm.CentroIngreso1Click(Sender: TObject);
begin
   Application.CreateForm(TFrmMCentroIngreso,FrmMCentroIngreso);
   FrmMCentroIngreso.ShowModal;
   FrmMCentroIngreso.Destroy;
end;

procedure TMainForm.ClaseProductoCFG1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmMClase_Producto_Cfg,FrmMClase_Producto_Cfg);
  FrmMClase_Producto_Cfg.ShowModal;
  FrmMClase_Producto_Cfg.Destroy;
end;

procedure TMainForm.ClaseProducto1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmMClase_Producto,FrmMClase_Producto);
  FrmMClase_Producto.ShowModal;
  FrmMClase_Producto.Destroy;
end;

procedure TMainForm.PeriodosdeAtencion1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmMPeriodoAtencion,FrmMPeriodoAtencion);
  FrmMPeriodoAtencion.ShowModal;
  FrmMPeriodoAtencion.Destroy;
end;

procedure TMainForm.FormasdePago1Click(Sender: TObject);
begin
  Application.CreateForm(TfrmmFormapago,frmmFormapago);
  frmmFormapago.ShowModal;
  frmmFormapago.Destroy;
end;

procedure TMainForm.FormShow(Sender: TObject);
{var
aux:string;}
begin
  FrmLogin.ShowModal;
//Salir:=0;
//FrmLogin.query1.Params[0].value:='1';
//FrmLogin.query1.Params[1].value:='1';
//login:='1';
  FrmLogin.Query1.open;
  if Salir=1 then close;
  FrmLogin.Destroy;
end;


procedure TMainForm.Ayuda1Click(Sender: TObject);
begin
Application.HelpJump('indice');
end;

procedure TMainForm.PagoFacturas1Click(Sender: TObject);
begin
  Application.CreateForm(TFrmFactProv, FrmFactProv);
  FrmFactProv.ShowModal;
  FrmFactProv.Destroy;
end;                       

procedure TMainForm.MayorArtculo1Click(Sender: TObject);
begin
frmGMayorart.show;
end;

procedure TMainForm.ConsumoDirectoClick(Sender: TObject);
begin
Application.CreateForm(TFrmMCD, FrmMCD);
FrmMd.show;
Application.CreateForm(TFrmConsumoDirecto, FrmConsumoDirecto);

//FrmConsumodirecto.show;
end;

end.
