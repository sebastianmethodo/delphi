unit UactualizaCostoStock;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Db;

type
  TfrmActualizaCostoStock = class(TForm)
    Label1: TLabel;
    Panel1: TPanel;
    btn_aplicar: TButton;
    Button2: TButton;
    txt_id: TEdit;
    txt_nombre: TEdit;
    Label2: TLabel;
    Label3: TLabel;
    Panel2: TPanel;
    txt_stock1: TEdit;
    txt_costo1: TEdit;
    txt_compra1: TEdit;
    txt_stock2: TEdit;
    txt_compra2: TEdit;
    txt_costo2: TEdit;
    Label4: TLabel;
    lbl_stock: TLabel;
    lbl_compra: TLabel;
    lbl_costo: TLabel;
    Label8: TLabel;
    txt_stock3: TEdit;
    txt_compra3: TEdit;
    txt_costo3: TEdit;
    Label9: TLabel;
    Label10: TLabel;
    lbl_ultimocierre: TLabel;
    procedure FormShow(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure btn_aplicarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmActualizaCostoStock: TfrmActualizaCostoStock;

implementation

{$R *.DFM}

uses ufrmutilitarios, shared, uFrmEArticulos, DmBD;

var id_mov:string;

procedure TfrmActualizaCostoStock.FormShow(Sender: TObject);
var conversion, impuesto2:integer;
begin
  formatsettings.shortdateformat:='yyyy-mm-dd';
  txt_id.text:=inttostr(tag);
  lbl_ultimocierre.Caption:='';
  txt_nombre.text:='';
  btn_aplicar.Enabled:=false;


  ModuloBD.qSS_q1.SQL.clear;
  ModuloBD.qSS_q1.sql.Add('select nombre from articulo where id_articulo='+txt_id.text);
  ModuloBD.qSS_q1.open;

  if not ModuloBD.qSS_q1.eof then begin
    txt_nombre.text:=ModuloBD.qSS_q1.fieldbyname('nombre').asstring;

    ModuloBD.qSS_q1.SQL.clear;
    ModuloBD.qSS_q1.sql.Add('SELECT `unidad`.`NOMBRE`, conversion_unid.invxcompra FROM `articulo` '
             +' Inner Join `conversion_unid` ON `articulo`.`ID_ARTICULO` = `conversion_unid`.`ID_ARTICULO`'
             +' Inner Join `unidad` ON `conversion_unid`.`ID_UNID_INVENTARIO` = `unidad`.`ID_UNIDAD`'
             +' WHERE `articulo`.`ID_ARTICULO` = '+txt_id.text);
    ModuloBD.qSS_q1.open;

    if not ModuloBD.qSS_q1.eof then begin
      lbl_stock.Caption:='Stock ['+ModuloBD.qSS_q1.fieldbyname('nombre').asstring+']';
//      lbl_compra.Caption:='Precio compra ['+q1.fieldbyname('nombre').asstring+']';
      lbl_costo.Caption:='Costo ['+ModuloBD.qSS_q1.fieldbyname('nombre').asstring+']';
    end else begin
      lbl_ultimocierre.Caption:='No se encuentra la unidad de compra.';
      exit;
    end;




  ModuloBD.qSS_q1.SQL.clear;
  ModuloBD.qSS_q1.sql.Add('SELECT top 1 `ID_mov`, `descripcion`, `fecha`, `borigen`, `bdestino`, `tipo` FROM `movart`'
            +' where tipo=0 order by fecha desc');
  ModuloBD.qSS_q1.open;

  if not ModuloBD.qSS_q1.eof then begin
    lbl_ultimocierre.Caption:=ModuloBD.qSS_q1.fieldbyname('fecha').asstring + '    movimiento: '+ ModuloBD.qSS_q1.fieldbyname('id_mov').asstring;
    id_mov:=ModuloBD.qSS_q1.fieldbyname('id_mov').asstring;
  end else begin
    lbl_ultimocierre.Caption:='No se encontró un cierre anterior';
    exit;
  end;

  ModuloBD.qSS_q1.SQL.clear;
  ModuloBD.qSS_q1.sql.Add('select enstock, preciounit, costounit from detmovart '
             +' where id_articulo='+txt_id.text
             +' and id_mov='+id_mov);
  ModuloBD.qSS_q1.open;

  if not ModuloBD.qSS_q1.eof then begin
    txt_stock1.text:=ModuloBD.qSS_q1.fieldbyname('enstock').asstring;
    txt_compra1.text:=ModuloBD.qSS_q1.fieldbyname('preciounit').asstring;
    txt_costo1.text:=ModuloBD.qSS_q1.fieldbyname('costounit').asstring;

    txt_stock3.text:=ModuloBD.qSS_q1.fieldbyname('enstock').asstring;
    txt_compra3.text:=ModuloBD.qSS_q1.fieldbyname('preciounit').asstring;
    txt_costo3.text:=ModuloBD.qSS_q1.fieldbyname('costounit').asstring;

    ModuloBD.qSS_q1.SQL.clear;
    ModuloBD.qSS_q1.sql.Add(' SELECT `conversion_unid`.`INVXCOMPRA`, articulo.impuesto2, ultprecio FROM `articulo` '
      +' Inner Join `conversion_unid` ON `articulo`.`ID_ARTICULO` = `conversion_unid`.`ID_ARTICULO`'
      +' WHERE `articulo`.`ID_ARTICULO` =  '''+txt_id.text+'''');
    ModuloBD.qSS_q1.open;

   if not ModuloBD.qSS_q1.eof then begin
     conversion:=ModuloBD.qSS_q1.fieldbyname('invxcompra').asinteger;
     impuesto2:=ModuloBD.qSS_q1.fieldbyname('impuesto2').asinteger;
     txt_compra2.text:=ModuloBD.qSS_q1.fieldbyname('ultprecio').asstring;  // el ultimo precio actual
   end else begin
     conversion:=1;
     impuesto2:=0;
   end;

   txt_compra1.text:=trim(Format('%8.0f',[ ((StrToFloat(txt_compra1.text)) * (1+(impuesto2/100))) * conversion]));
   txt_compra3.text:=txt_compra1.text;

  end else begin
    txt_nombre.text:='Artículo no encontrado';
    exit;
  end;


    btn_aplicar.Enabled:=true;
  end else begin
    lbl_ultimocierre.Caption:=lbl_ultimocierre.Caption + ', No se encontró el artículo en el ultimo cierre.';
    exit;
  end;

  ModuloBD.qSS_q1.SQL.clear;
  ModuloBD.qSS_q1.sql.Add('select top 1  enstock, preciounit, costounit from detmovart '
             +' where id_articulo='+txt_id.text
             +' and id_mov>='+id_mov+' order by id_mov desc');
  ModuloBD.qSS_q1.open;

  if not ModuloBD.qSS_q1.eof then begin
    txt_stock2.text:=ModuloBD.qSS_q1.fieldbyname('enstock').asstring;
    txt_costo2.text:=ModuloBD.qSS_q1.fieldbyname('costounit').asstring;
  end;

  ModuloBD.qSS_q1.SQL.clear;
  ModuloBD.qSS_q1.sql.Add('select ultprecio from articulo '
             +' where id_articulo='+txt_id.text);
  ModuloBD.qSS_q1.open;

  if not ModuloBD.qSS_q1.eof then begin
    txt_compra2.text:=trim(format('%8.0f',[ModuloBD.qSS_q1.fieldbyname('ultprecio').asfloat]));
  end;



end;

procedure TfrmActualizaCostoStock.Button2Click(Sender: TObject);
begin
  close;
end;

procedure TfrmActualizaCostoStock.btn_aplicarClick(Sender: TObject);
var code, conversion, impuesto2:integer;
    i : real;
    precio_unit:string;
begin

  val(txt_stock3.text,i,code);
  if code<>0 then begin
    showmessage('STOCK INVÁLIDO');
    txt_stock3.SetFocus;
    exit;
  end;

  val(txt_compra3.text,i,code);
  if code<>0 then begin
    showmessage('PRECIO COMPRA INVÁLIDO');
    txt_compra3.SetFocus;
    exit;
  end;

  val(txt_costo3.text,i,code);
  if code<>0 then begin
    showmessage('COSTO INVÁLIDO');
    txt_costo3.SetFocus;
    exit;
  end;

  if application.MessageBox('Las variaciones de precios de compra serán unificadas. ¿Desea continuar?','Confirmación',MB_YESNO) <> IDYES then
    exit;  

  ModuloBD.qSS_q1.SQL.clear;
  ModuloBD.qSS_q1.sql.Add(' SELECT `conversion_unid`.`INVXCOMPRA`, articulo.impuesto2, ultprecio FROM `articulo` '
      +' Inner Join `conversion_unid` ON `articulo`.`ID_ARTICULO` = `conversion_unid`.`ID_ARTICULO`'
      +' WHERE `articulo`.`ID_ARTICULO` =  '''+txt_id.text+'''');
  ModuloBD.qSS_q1.open;

   if not ModuloBD.qSS_q1.eof then begin
     conversion:=ModuloBD.qSS_q1.fieldbyname('invxcompra').asinteger;
     impuesto2:=ModuloBD.qSS_q1.fieldbyname('impuesto2').asinteger;
   end else begin
     conversion:=1;
     impuesto2:=0;
   end;

   precio_unit:=Format('%8.2f',[ (StrToFloat(txt_compra3.text)/conversion)  *  (1+(impuesto2/100))]);


  ModuloBD.qSS_q1.SQL.clear;
  ModuloBD.qSS_q1.sql.Add('update detmovart set enstock='''+txt_stock3.text+''', preciounit='''+precio_unit+''', costounit='''+txt_costo3.text+''' '
             +' where id_articulo='+txt_id.text
             +' and id_mov>='+id_mov);
  ModuloBD.qSS_q1.execsql;

  ModuloBD.qSS_q1.SQL.clear;
  ModuloBD.qSS_q1.sql.Add('update articulo set sinicial='''+txt_stock3.text+''', subida_cloud=0 '
             +' where id_articulo='+txt_id.text);
  ModuloBD.qSS_q1.execsql;

  DetMovArtARTStock(strToInt(txt_id.text),Fnid_movcp,0);
  DetMovArtenStock(strToInt(txt_id.text),Fnid_movcp,0);

  frmActualizaCostoStock.caption:='REALIZADO';
  btn_aplicar.caption:='REALIZADO';

  SLEEP(3000);

  FrmEArticulos.FormActivate(sender);

  close;

end;

end.
