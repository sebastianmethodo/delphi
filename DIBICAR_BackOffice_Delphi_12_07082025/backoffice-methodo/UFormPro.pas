unit UFormPro;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, Grids, DBGrids, StdCtrls, Menus, Data.Win.ADODB,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, cxButtons;

type
  TFormProd = class(TForm)
    DPro: TDataSource;
    MainMenu1: TMainMenu;
    Menu1: TMenuItem;
    Agregar1: TMenuItem;
    VNuevo1: TMenuItem;
    Salir1: TMenuItem;
    GroupBox1: TGroupBox;
    Prod: TLabel;
    BNuevo: TcxButton;
    BAgregar: TcxButton;
    DBPro: TDBGrid;
    BSalir: TcxButton;
    precio: TEdit;
    N1: TMenuItem;
    Label1: TLabel;
    Bus: TEdit;
    Button2: TcxButton;
    qSS_QProd: TADOQuery;
    qSS_QLee: TADOQuery;
    qSS_QArPr: TADOQuery;
    qSS_QProdID_ARTICULO: TAutoIncField;
    qSS_QProdNOMBRE: TWideStringField;
    qSS_QProdprecio: TBCDField;
    qSS_QProdSINICIAL: TFloatField;
    qSS_QProdSMIN: TFloatField;
    qSS_QProdSMAX: TFloatField;
    qSS_QProdID_BODEGA: TIntegerField;
    qSS_QProdID_GRUPO: TIntegerField;
    qSS_QProdDESCRIPCION: TWideStringField;
    qSS_QProdSFINAL: TFloatField;
    qSS_QProdPERIODO: TIntegerField;
    qSS_QProdMARCA: TIntegerField;
    qSS_QProdIMPUESTO1: TFloatField;
    qSS_QProdIMPUESTO2: TFloatField;
    qSS_QProdactivo: TIntegerField;
    qSS_QProdULTPRECIO: TFloatField;
    qSS_QProdID_RECETA: TIntegerField;
    qSS_QProdcostoini: TBCDField;
    qSS_QProdcostoini_anterior: TBCDField;
    qSS_QProdid_artpadre: TIntegerField;
    qSS_QProdCODIGO_BARRA_UCOMPRA: TWideStringField;
    qSS_QProdCODIGO_BARRA_UINVENTARIO: TWideStringField;
    qSS_QProdDIAS_REFRIGERADO: TIntegerField;
    qSS_QProdDIAS_DESCONGELACION: TIntegerField;
    qSS_QProdDIAS_CONGELACION: TIntegerField;
    qSS_QProdDIAS_SECO: TIntegerField;
    qSS_QProdcodigo_softland: TWideStringField;
    qSS_QProdflete: TBCDField;
    qSS_QProdTRANSFORMADO: TIntegerField;
    qSS_QProdreduce_imp: TIntegerField;
    qSS_QProdSUBIDA_CLOUD: TIntegerField;
    qSS_QProdELIMINADO: TIntegerField;
    qSS_QProdDIAS_VENCIMIENTO: TIntegerField;
    qSS_QLeeid_proveedor: TAutoIncField;
    qSS_QLeeRUT: TIntegerField;
    qSS_QLeeDV: TWideStringField;
    qSS_QLeeNOMBRE: TWideStringField;
    qSS_QLeeGIRO: TWideStringField;
    qSS_QLeeDIRECCION: TWideStringField;
    qSS_QLeeCOMUNA: TWideStringField;
    qSS_QLeeCIUDAD: TWideStringField;
    qSS_QLeeTELEFONO_OP1: TWideStringField;
    qSS_QLeeTELEFONO_OP2: TWideStringField;
    qSS_QLeeFECHA_INGRESO: TWideStringField;
    qSS_QLeeFECHA_MOD: TDateField;
    qSS_QLeeid_local: TIntegerField;
    qSS_QLeeSUBIDA_CLOUD: TIntegerField;
    qSS_QArPrID_tabla: TAutoIncField;
    qSS_QArPrID_PROVEEDOR: TIntegerField;
    qSS_QArPrID_ARTICULO: TIntegerField;
    qSS_QArPrPRECIO: TFloatField;
    qSS_QArPrCANTIDAD: TWideStringField;
    qSS_QArPrUnidad_compra: TWideStringField;
    qSS_QArPrSUBIDA_CLOUD: TIntegerField;
    qSS_Qproducto: TADOQuery;
    AutoIncField1: TAutoIncField;
    IntegerField1: TIntegerField;
    IntegerField2: TIntegerField;
    FloatField1: TFloatField;
    WideStringField1: TWideStringField;
    WideStringField2: TWideStringField;
    IntegerField3: TIntegerField;
    procedure BNuevoClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure BAgregarClick(Sender: TObject);
    procedure Salir1Click(Sender: TObject);
    procedure BusExit(Sender: TObject);
    procedure BusChange(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }

    Graba : boolean;

  end;

var
  FormProd: TFormProd;

implementation

uses main, UFrmIngArt, UFrmMArticulos, UFormEProv, UPrecio, DmBD;

{$R *.DFM}

procedure TFormProd.BNuevoClick(Sender: TObject);
begin
     FrmMarticulos.showmodal;
     qSS_QProd.Close;
     qSS_Qprod.sql.Clear;
     qSS_Qprod.sql.Add('Select * From Articulo order by nombre');
     qSS_Qprod.Open;
     DPro.DataSet:=qSS_QProd;
     DPro.DataSet.Refresh;
end;

procedure TFormProd.FormActivate(Sender: TObject);
var
nombre:string;
begin
     Nombre:=formeprov.ENom.Text;
     Prod.Caption:= 'Articulos de '+ Nombre;
     qSS_qprod.close;
     qSS_qprod.open;
end;

procedure TFormProd.BAgregarClick(Sender: TObject);
var
   rut, Prov, art, coma, s : string;
begin

   rut := FormEProv.MRut.Text;

   coma:=char(39);

   qSS_QLee.sql.Clear;
   qSS_QLee.sql.Add('Select * from Proveedor where Rut='+ Rut);
   qSS_QLee.open;

   qSS_QArPr.close;
   qSS_QArPr.sql.Clear;
   qSS_QArPr.sql.Add('Select * from artprov where Id_proveedor =' + qSS_QLeeid_proveedor.AsString + ' and id_articulo =' + qSS_QProdid_articulo.AsString);
   qSS_qarpr.open;

   if qSS_qarpr.RecordCount > 0 then begin

      Showmessage('Proveedor ya tiene ese artculo');

   end
   else begin

      Prov        := qSS_QLeeid_proveedor.AsString;
      precio.Text := FormatFloat('0.00',qSS_QProdULTPRECIO.AsFloat);

      FormProd.Graba := False;

      formprecio.showmodal;

      if FormProd.Graba then begin

         s := 'Insert into ArtProv (Id_proveedor, id_articulo, precio) values ( '
            + qSS_QLeeid_proveedor.AsString + ','
            + qSS_QProdId_Articulo.asString + ','
            + Precio.Text + ')';

         ModuloBD.qSS_Qproducto.sql.Clear;
         ModuloBD.qSS_Qproducto.sql.Add(s);
         ModuloBD.qSS_QProducto.ExecSQL;

      end;

   end;

end;

procedure TFormProd.Salir1Click(Sender: TObject);
begin

   Modalresult := 1;

   qSS_QProd.close;
   qSS_QLee.close;

   ModuloBD.qSS_Qproducto.close;

end;

procedure TFormProd.BusExit(Sender: TObject);
var
coma:string;
begin

   coma:=char(39);

   if bus.Text<='' then begin

       qSS_Qprod.Filter:='';
       exit;

   end;

   if   qSS_qprod.RecordCount <= 0
   then bus.SetFocus;

   qSS_Qprod.Filter := 'Nombre=' + coma + bus.Text + '*' + coma;

end;


procedure TFormProd.BusChange(Sender: TObject);
var

   s : string;

begin

   if Bus.Text = '' then begin

      s := 'Select * from articulo';

      qSS_QProd.close;
      qSS_QProd.sql.Text := s;
      qSS_QProd.open;

   end
   else begin

      s := 'select * from articulo where nombre like ' + QuotedStr(bus.Text + '%');

      qSS_QProd.close;
      qSS_QProd.sql.Text := s;
      qSS_QProd.open;

   end;

end;


procedure TFormProd.Button2Click(Sender: TObject);
begin
Application.HelpJump('proveedores');
end;

procedure TFormProd.FormShow(Sender: TObject);
begin
  _FormProd:=true;
end;

procedure TFormProd.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  _FormProd:=false;
end;

end.
