unit UFormAGProductos;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, Menus, Grids, DBGrids, StdCtrls, Data.Win.ADODB,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, cxButtons;

type
  TFormAGProductos = class(TForm)
    GroupBox1: TGroupBox;
    Prod: TLabel;
    BNuevo: TcxButton;
    BAgregar: TcxButton;
    DBPro: TDBGrid;
    BSalir: TcxButton;
    DPro: TDataSource;
    Precio: TEdit;
    Label1: TLabel;
    Bus: TEdit;
    Button1: TcxButton;
    qSS_QLee: TADOQuery;
    qSS_Qarpr: TADOQuery;
    qSS_QProd: TADOQuery;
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
    qSS_QProdId_proveedor: TAutoIncField;
    qSS_QProdid_articulo: TAutoIncField;
    qSS_QProdNombre: TWideStringField;
    qSS_QProdprecio: TFloatField;
    qSS_QProdSinicial: TFloatField;
    qSS_QProdSmin: TFloatField;
    qSS_QProdSmax: TFloatField;
    qSS_QProdDescripcion: TWideStringField;
    qSS_QProdultprecio: TFloatField;
    procedure FormActivate(Sender: TObject);
    procedure BSalirClick(Sender: TObject);
    procedure BNuevoClick(Sender: TObject);
    procedure BAgregarClick(Sender: TObject);
    procedure BusExit(Sender: TObject);
    procedure BusChange(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
    // constructor Create(AOwner:  TFormAGProductos; rut:string);
  end;

var
  FormAGProductos: TFormAGProductos;

implementation

uses {UIProv,} main, UFormEProv, UFormActualizaProv, UFrmIngArt,
  UFrmMArticulos, UFormPrecioAg, DmBD;

{$R *.DFM}


procedure TFormAGProductos.FormActivate(Sender: TObject);
Var
  id: integer;
  coma, rut: string;
begin

  Prod.Caption := 'Articulos de ' + FormActualizaProv.enom.Text;
  coma := char(39);
  rut := FormActualizaProv.Mrut.Text;

end;

procedure TFormAGProductos.BSalirClick(Sender: TObject);
begin
  Modalresult := 1;
  ModuloBD.qSS_QLlena.close;
  qSS_QLee.close;
  ModuloBD.qSS_Qproducto.close;
  qSS_QProd.close;
  qSS_Qarpr.close;
end;

procedure TFormAGProductos.BNuevoClick(Sender: TObject);
var
  id: integer;
  coma, rut: string;
begin

   FrmMArticulos.Showmodal;

   FormAGProductos.qSS_QProd.close;
   //FormAGProductos.qSS_QProd.Parameters[0].Value := StrToInt(FormActualizaProv.id);

   FormAGProductos.qSS_QProd.SQL.Text := 'Select P.Id_proveedor,A.id_articulo,A.Nombre,AP.precio AS precio, A.Sinicial,A.Smin, A.Smax, A.Descripcion, ultprecio AS ultprecio '
                                       + 'from Articulo A, Proveedor P, ArtProv AP '
                                       + 'Where AP.Id_proveedor = P.Id_proveedor and A.id_articulo = AP.ID_articulo '
                                       + 'and P.id_proveedor = :Prov '
                                       + 'order by A.nombre';

   FormAGProductos.qSS_QProd.Parameters.ParamByName('Prov').Value := StrToInt(FormActualizaProv.id);

   FormAGProductos.qSS_QProd.Open;



end;

procedure TFormAGProductos.BAgregarClick(Sender: TObject);
var
  rut, Prov, art, coma: string;
begin
  rut := FormActualizaProv.Mrut.Text;
  coma := char(39);
  qSS_QLee.sql.Clear;

  qSS_QLee.sql.Add('Select * from Proveedor where Rut=' + rut);
  qSS_QLee.Open;

  qSS_Qarpr.sql.Clear;
  qSS_Qarpr.sql.Add('Select * from artprov where Id_proveedor =' +
    qSS_QLeeid_proveedor.AsString + ' and id_articulo =' +
    qSS_QProdid_articulo.AsString);

  qSS_Qarpr.Open;
  if qSS_Qarpr.RecordCount > 0 then
  begin
    Showmessage('Proveedor ya tiene ese artculo');
    exit;
  end;

  Precio.Text := FormatFloat('0.00', qSS_QProdprecio.AsFloat);

  Application.CreateForm(TFormPrecioAg, FormPrecioAg);
  FormPrecioAg.Showmodal;
  Prov := qSS_QLee.FieldByName('Id_proveedor').AsString;

  ModuloBD.qSS_Qproducto.sql.Clear;
  ModuloBD.qSS_Qproducto.sql.Add
    ('Insert into  ArtProv(Id_proveedor,id_articulo,precio)' + ' values (' +
    Prov + ',' + qSS_QProdid_articulo.AsString + ',' + Precio.Text + ')');
  ModuloBD.qSS_Qproducto.ExecSQL;
  FormPrecioAg.Destroy;
end;

procedure TFormAGProductos.BusExit(Sender: TObject);
var
  coma: string;
begin

   coma := char(39);

   if Bus.Text <= '' then begin

      qSS_QProd.Filter := '';
      exit;

   end;

   if   qSS_QProd.RecordCount <= 0
   then Bus.SetFocus;

   qSS_QProd.Filter := 'Nombre=' + coma + Bus.Text + '*' + coma;

end;

procedure TFormAGProductos.BusChange(Sender: TObject);
var

   s : string;

begin

   if Bus.Text = '' then begin

      s := 'Select P.Id_proveedor, A.id_articulo, A.Nombre, AP.precio AS precio, A.Sinicial, A.Smin, A.Smax, A.Descripcion, ultprecio AS ultprecio '
         + 'from Articulo A, Proveedor P, ArtProv AP '
         + 'Where P.id_proveedor = ' + FormActualizaProv.id + ' and AP.Id_proveedor = P.Id_proveedor and A.id_articulo = AP.ID_articulo';

      qSS_QProd.close;
      qSS_QProd.sql.Text := s;
      qSS_QProd.open;

   end
   else begin

      s := 'Select P.Id_proveedor, A.id_articulo, A.Nombre, AP.precio AS precio, A.Sinicial, A.Smin, A.Smax, A.Descripcion, ultprecio AS ultprecio '
         + 'from Articulo A, Proveedor P, ArtProv AP '
         + 'Where P.id_proveedor = ' + FormActualizaProv.id + ' and A.Nombre Like ' + QuotedStr(bus.Text + '%')
         + ' and AP.Id_proveedor = P.Id_proveedor and A.id_articulo = AP.ID_articulo';

      qSS_QProd.close;
      qSS_QProd.sql.Text := s;
      qSS_QProd.open;

   end;

end;

procedure TFormAGProductos.Button1Click(Sender: TObject);
begin
  Application.HelpJump('proveedores');
end;

procedure TFormAGProductos.FormShow(Sender: TObject);
begin
  _FormAGProductos := true;
end;

procedure TFormAGProductos.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  _FormAGProductos := false;
end;

end.
