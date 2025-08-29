unit UFrmFiltroRptStockProd;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DBCtrls, ExtCtrls, DB, Shared, Data.Win.ADODB,
  QuickRpt;

type
  TFrmFiltroRptStockProd = class(TForm)
    Panel2: TPanel;
    cbx_familia: TDBLookupComboBox;
    chk_familia: TCheckBox;
    Panel1: TPanel;
    chk_producto: TCheckBox;
    cbx_producto: TDBLookupComboBox;
    GroupBox1: TGroupBox;
    rdb_nombre: TRadioButton;
    rdb_codigo: TRadioButton;
    Button1: TButton;
    Button2: TButton;
    DataSource1: TDataSource;
    DataSource2: TDataSource;
    Txt_IdFamilia: TEdit;
    qFamilia: TADOQuery;
    qProducto: TADOQuery;
    procedure Button2Click(Sender: TObject);
    procedure chk_familiaClick(Sender: TObject);
    procedure cbx_familiaClick(Sender: TObject);
    procedure chk_productoClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroRptStockProd: TFrmFiltroRptStockProd;

implementation

uses DmBD, UFrmRptStockProd, UFrmFirma;

{$R *.dfm}


procedure TFrmFiltroRptStockProd.Button2Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmFiltroRptStockProd.chk_familiaClick(Sender: TObject);
begin
  chk_producto.Checked:=False;
  if chk_familia.Checked then begin
      cbx_familia.Enabled:=True;
  end
  else begin
      cbx_familia.Enabled:=False;
      Txt_IdFamilia.Text:='';
  end;
end;

procedure TFrmFiltroRptStockProd.cbx_familiaClick(Sender: TObject);
begin
    if cbx_familia.Text <> '' then
        Txt_IdFamilia.Text:=' where id_familia = '+IntToStr(cbx_familia.KeyValue);
end;

procedure TFrmFiltroRptStockProd.chk_productoClick(Sender: TObject);
var
  s:string;
begin
    if chk_producto.Checked then begin
        s:='select id_producto, descripcion from producto '
              +Txt_IdFamilia.Text
              +' order by descripcion';
        qProducto.Close;
        qProducto.SQL.Clear;
        qProducto.SQL.Add(s);
        qProducto.Active:=True;

        cbx_producto.Enabled:=True;
    end
    else begin
          qProducto.Active:=False;
          cbx_producto.Enabled:=False;
    end;
end;

procedure TFrmFiltroRptStockProd.Button1Click(Sender: TObject);
var
  FiltroFamilia,FiltroProducto,s:string;
  Orden:string;
begin
  FiltroFamilia:='';
  FiltroProducto:='';
  Orden:='';

  if chk_familia.Checked then
      FiltroFamilia:=' and f.id_familia='+IntToStr(cbx_familia.KeyValue);

  if chk_producto.Checked then
      FiltroProducto:=' and s.id_producto='+IntToStr(cbx_producto.KeyValue);

  if rdb_nombre.Checked then
      Orden:=' order by f.id_familia,p.descripcion';

  if rdb_codigo.Checked then
      Orden:=' order by f.id_familia,p.id_producto';

  s:='delete from rptstockproducto';
  ModuloBD.Q1.Close;
  ModuloBD.Q1.SQL.Clear;
  ModuloBD.Q1.SQL.Add(s);
  ModuloBD.Q1.ExecSQL;

  s:='select s.stockini, s.stockactual, s.stockmin, s.disminuye_stock, s.aumenta_stock, p.id_producto, p.descripcion as ''producto'', '
        +'p.id_familia, f.descripcion as ''familia'' '
        +'from producto_stock s, producto p, familia f '
        +'where s.id_producto=p.id_producto and p.id_familia=f.id_familia '
        +FiltroFamilia
        +FiltroProducto
        +Orden;
  ModuloBD.Q1.Close;
  ModuloBD.Q1.SQL.Clear;
  ModuloBD.Q1.SQL.Add(s);
  ModuloBD.Q1.Open;
  while Not(ModuloBD.Q1.Eof) do begin
      s:='insert into rptstockproducto (id_producto,nombre_producto,id_familia,nombre_familia,stock_ini,stock_min,disminuye_stock,'
            +'aumenta_stock,stock_actual) values ('
            +ModuloBD.Q1.FieldByName('id_producto').AsString+','
            +''''+ModuloBD.Q1.FieldByName('producto').AsString+''','
            +ModuloBD.Q1.FieldByName('id_familia').AsString+','
            +''''+ModuloBD.Q1.FieldByName('familia').AsString+''','
            +ModuloBD.Q1.FieldByName('stockini').AsString+','
            +ModuloBD.Q1.FieldByName('stockmin').AsString+','
            +ModuloBD.Q1.FieldByName('disminuye_stock').AsString+','
            +ModuloBD.Q1.FieldByName('aumenta_stock').AsString+','
            +ModuloBD.Q1.FieldByName('stockactual').AsString+')';
      ModuloBD.Q2.Close;
      ModuloBD.Q2.SQL.Clear;
      ModuloBD.Q2.SQL.Add(s);
      ModuloBD.Q2.ExecSQL;

      ModuloBD.Q1.Next;
  end;

  s:='select r.id_producto, sum(p.cantidad) as total from rptstockproducto r, pedido p  where r.id_producto = p.id_producto group by r.id_producto';
  ModuloBD.Q1.Close;
  ModuloBD.Q1.SQL.Clear;
  ModuloBD.Q1.SQL.Add(s);
  ModuloBD.Q1.Open;
  while Not(ModuloBD.Q1.Eof) do begin
      s:='update rptstockproducto set unidades_vendidas='+ModuloBD.Q1.FieldByName('total').AsString
            +' where id_producto='+ModuloBD.Q1.FieldByName('id_producto').AsString;
      ModuloBD.Q2.Close;
      ModuloBD.Q2.SQL.Clear;
      ModuloBD.Q2.SQL.Add(s);
      ModuloBD.Q2.ExecSQL;

      ModuloBD.Q1.Next;
  end;

  Application.CreateForm(TFrmRptStockProd,FrmRptStockProd);
  FrmRptStockProd.filtro.Caption:='Fecha: '+DiaFiscalR;

  s:='select * from rptstockproducto';
  FrmRptStockProd.Query1.Close;
  FrmRptStockProd.Query1.SQL.Clear;
  FrmRptStockProd.Query1.SQL.Add(s);
  FrmRptStockProd.Query1.Open;
  if FrmRptStockProd.Query1.Eof then
      ShowMessage('No existen datos para mostrar')
  else

      FrmRptStockProd.QuickRep1.Preview;


end;

end.
