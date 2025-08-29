unit UFrmFiltroDifInventario;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, ExtCtrls, DBCtrls, DB, Shared,
  Data.Win.ADODB, QuickRpt;

type
  TFrmFiltroDifInventario = class(TForm)
    Panel3: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    Chk_Fecha: TCheckBox;
    Panel2: TPanel;
    Label4: TLabel;
    cbx_articulo: TDBLookupComboBox;
    chk_articulo: TCheckBox;
    Panel1: TPanel;
    chk_diferencia: TCheckBox;
    Button1: TButton;
    Button2: TButton;
    DataSource1: TDataSource;
    SS_Query: TADOQuery;
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure chk_articuloClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure hastaExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroDifInventario: TFrmFiltroDifInventario;

implementation

uses UFrmRptDifInventario, DmBD, UFrmFirma;

{$R *.dfm}

procedure TFrmFiltroDifInventario.Button2Click(Sender: TObject);
begin
    Close;
end;

procedure TFrmFiltroDifInventario.FormCreate(Sender: TObject);
begin
    Desde.DateTime:=Date;
    Hasta.DateTime:=Date;
end;

procedure TFrmFiltroDifInventario.hastaExit(Sender: TObject);
Var
   fecha1,fecha2:string;
   dia1,dia2:TDateTime;
begin
   FormatSettings.DateSeparator := '-';
   FormatSettings.ShortDateFormat:='yyyy-mm-dd';

   Fecha1:=DateToStr(desde.DateTime);
   Fecha2:=DateToStr(hasta.DateTime);
   dia1:=EncodeDate(strtoint(copy(Fecha1,1,4)),
                                    strtoint(copy(Fecha1,6,2)),
                                    strtoint(copy(Fecha1,9,2)));
   dia2:=EncodeDate(strtoint(copy(Fecha2,1,4)),
                                    strtoint(copy(Fecha2,6,2)),
                                    strtoint(copy(Fecha2,9,2)));

   if dia2<dia1 then begin
       Showmessage('La fecha "hasta" no puede ser menor que la fecha "desde"');
       hasta.SetFocus;
   end;
end;

procedure TFrmFiltroDifInventario.chk_articuloClick(Sender: TObject);
begin
    if chk_articulo.Checked then
        cbx_articulo.Enabled:=True
    else
        cbx_articulo.Enabled:=False;
end;

procedure TFrmFiltroDifInventario.Button1Click(Sender: TObject);
var
  s:string;
  FiltroFecha,FiltroArticulo:string;
  Diferencia:real;
begin
    FormatSettings.DateSeparator:='-';
    FormatSettings.ShortDateFormat:='yyyy-mm-dd';

    Application.CreateForm(TFrmRptDifInventario, FrmRptDifInventario);

    FiltroFecha:='';
    FiltroArticulo:='';

    if chk_fecha.Checked then begin
        FiltroFecha:=' and i.fecha>='''+DateToStr(desde.DateTime)+''' '
                      +' and i.fecha<='''+DateToStr(hasta.DateTime)+''' ';
        FormatSettings.ShortDateFormat:='dd-mm-yyyy';
        FrmRptDifInventario.qr_fecha.Caption:='Desde: '+DateToStr(desde.DateTime)+' - Hasta: '+DateToStr(hasta.DateTime);
    end;

    if chk_articulo.Checked then
        if cbx_articulo.Text = '' then begin
            ShowMessage('Debe seleccionar un artículo');
            Exit;
        end
        else begin
              FiltroArticulo:=' and i.id_articulo='+IntToStr(cbx_articulo.KeyValue);
        end;


    FormatSettings.ShortDateFormat:='yyyy-mm-dd';
    s:='delete from rptinventario_parcial';
    PQueryADO(ModuloBD.Q1,s,'e','');

    s:='select i.id_articulo, i.id_bodega, i.fecha, i.stock_actual, i.stock_real, i.stock_teorico, '
          +'i.compras, i.stock_ini, i.costo, a.nombre as ''NombreArticulo'', b.nombre as ''NombreBodega'', '
          +'u.abrev, (ABS(i.stock_real) - ABS(i.stock_actual)) as diferencia '
          +'from inventario_parcial i, articulo a, bodega b, unidad u, conversion_unid cu '
          +'where i.id_articulo=a.id_articulo and i.id_bodega=b.id_bodega '
          +'and u.id_unidad=cu.id_unid_inventario and i.id_articulo=cu.id_articulo '
          +FiltroFecha
          +FiltroArticulo
          +' order by i.id_articulo, i.fecha';
    PQueryADO(ModuloBD.Q1,s,'o','');

    while not ModuloBD.Q1.Eof do begin
           Diferencia:=ModuloBD.Q1.FieldByName('costo').AsFloat * ModuloBD.Q1.FieldByName('diferencia').AsFloat;

           {
           if Diferencia < 0 then
                Diferencia:=Diferencia * -1;
           }

           s:='INSERT INTO rptinventario_parcial (id_articulo,nombre,unidad,bodega,fecha,'
                +'stock_inicial,compras,stock_teorico,stock_real,id_bodega,stock_actual,'
                +'costo,diferencia_stock,diferencia_costo) VALUES ('
                +ModuloBD.Q1.FieldByName('id_articulo').AsString+','
                +''''+ModuloBD.Q1.FieldByName('NombreArticulo').AsString+''','
                +''''+ModuloBD.Q1.FieldByName('abrev').AsString+''','
                +''''+ModuloBD.Q1.FieldByName('NombreBodega').AsString+''','
                +''''+ModuloBD.Q1.FieldByName('fecha').AsString+''','
                +ModuloBD.Q1.FieldByName('stock_ini').AsString+','
                +ModuloBD.Q1.FieldByName('compras').AsString+','
                +ModuloBD.Q1.FieldByName('stock_teorico').AsString+','
                +ModuloBD.Q1.FieldByName('stock_real').AsString+','
                +ModuloBD.Q1.FieldByName('id_bodega').AsString+','
                +ModuloBD.Q1.FieldByName('stock_actual').AsString+','
                +ModuloBD.Q1.FieldByName('costo').AsString+','
                +ModuloBD.Q1.FieldByName('diferencia').AsString+','
                +FloatToStr(Diferencia)+')';
           PQueryADO(ModuloBD.Q2,s,'e','');

           ModuloBD.Q1.Next;
    end;

    s:='select id_articulo,tipo_rebaje,cantidad,fecha,id_borigen from rebaje ';
    if (FiltroFecha <> '') and (FiltroArticulo <> '') then
        s:=s +' where fecha>='''+DateToStr(desde.DateTime)+''' and fecha<='''+DateToStr(hasta.DateTime)+''' '
             +' and id_articulo='+IntToStr(cbx_articulo.KeyValue)
    else
         if FiltroArticulo <> '' then
            s:=s + ' where id_articulo='+IntToStr(cbx_articulo.KeyValue)
         else
             if FiltroFecha <> '' then
                s:=s + ' where fecha>='''+DateToStr(desde.DateTime)+''' and fecha<='''+DateToStr(hasta.DateTime)+''' ';

    PQueryADO(ModuloBD.Q1,s,'o','');
    while not ModuloBD.Q1.Eof do begin
        case ModuloBD.Q1.FieldByName('tipo_rebaje').AsInteger of
            10: begin
                  s:='UPDATE rptinventario_parcial SET ventas='
                      +ModuloBD.Q1.FieldByName('cantidad').AsString;
                end;
             3: begin
                  s:='UPDATE rptinventario_parcial SET consumos='
                      +ModuloBD.Q1.FieldByName('cantidad').AsString;
                end;
            -1: begin
                  s:='UPDATE rptinventario_parcial SET mermas='
                      +ModuloBD.Q1.FieldByName('cantidad').AsString;
                end;
        end;
        s:=s +' where id_articulo='+ModuloBD.Q1.FieldByName('id_articulo').AsString
             +' and id_bodega='+ModuloBD.Q1.FieldByName('id_borigen').AsString
             +' and fecha='''+ModuloBD.Q1.FieldByName('fecha').AsString+''' ';
        PQueryADO(ModuloBD.Q2,s,'e','');

        ModuloBD.Q1.Next;
    end;

    FrmRptDifInventario.ADOQuery1.Close;
    if chk_diferencia.Checked then
        s:='select * from rptinventario_parcial where diferencia_stock <> 0'
    else
        s:='select * from rptinventario_parcial';

    FrmRptDifInventario.ADOQuery1.SQL.Clear;
    FrmRptDifInventario.ADOQuery1.SQL.Add(s);
    FrmRptDifInventario.ADOQuery1.Open;
    if FrmRptDifInventario.ADOQuery1.Eof then
        ShowMessage('No existen datos para mostrar')
    else
        FrmRptDifInventario.Rpt.Preview;
        //qrc_difinventario.Preview;

end;

end.
