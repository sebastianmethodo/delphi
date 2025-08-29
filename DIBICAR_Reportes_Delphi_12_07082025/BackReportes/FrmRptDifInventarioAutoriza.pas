unit FrmRptDifInventarioAutoriza;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.DBCtrls,
  Data.DB, Shared, Data.Win.ADODB;

type
  TUFrmRptDifInventarioAutoriza = class(TForm)
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    desde: TDateTimePicker;
    hasta: TDateTimePicker;
    Label1: TLabel;
    Label2: TLabel;
    Button1: TButton;
    Button2: TButton;
    chkfecha: TCheckBox;
    chkArt: TCheckBox;
    DBLookupComboBox1: TDBLookupComboBox;
    DataSource1: TDataSource;
    GroupBox3: TGroupBox;
    DBLookupComboBox2: TDBLookupComboBox;
    chkBod: TCheckBox;
    DataSource2: TDataSource;
    GroupBox4: TGroupBox;
    Lista_articulos: TADOQuery;
    Bodega: TADOQuery;
    procedure Button2Click(Sender: TObject);
    procedure chkArtClick(Sender: TObject);
    procedure chkBodClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  UFrmRptDifInventarioAutoriza: TUFrmRptDifInventarioAutoriza;

implementation

uses FrmRptAutoDifeterenciasInvenP, DmBD, FuncionesGenericasMethodo;

{$R *.dfm}

procedure TUFrmRptDifInventarioAutoriza.Button1Click(Sender: TObject);
var
  s:string;
  Sarticulo,Sbodega,Sgrupo,fecha_inicio,fecha_fin:string;
  FiltroFechas:string;
  Diferencia,diferencia_stock:real;
begin

  Sbodega:='';
  Sarticulo:='';
  Sgrupo:='';

  FiltroFechas:='';
  FormatSettings.ShortDateFormat:='yyyy-mm-dd';

   // Creamos Form

   try

      if not IsForm('TUfrmRptAutoDifeterenciasInvenP')
      then Application.CreateForm(TUfrmRptAutoDifeterenciasInvenP, UfrmRptAutoDifeterenciasInvenP);

      if chkBod.Checked then  begin
          if DBLookupComboBox2.Text=''  then  begin
             ShowMessage('Debe Seleccionar Bodega');
             exit;
          end
          else begin
                  Sbodega:=' and b.id_bodega='+IntToStr(DBLookupComboBox2.KeyValue);
                  UfrmRptAutoDifeterenciasInvenP.nombre_bodega.Caption:= DBLookupComboBox2.Text;
          end;
      end
      else begin
              UfrmRptAutoDifeterenciasInvenP.nombre_bodega.Caption:='Todas';
      end;

      if chkArt.Checked then begin
          if DBLookupComboBox1.Text='' then begin
               ShowMessage('Debe Seleccionar articulo');
               exit;
          end
          else begin
               Sarticulo:=' and a.id_articulo='+IntToStr(DBLookupComboBox1.KeyValue);
          end;
      end;

      if chkFecha.Checked then begin
           FiltroFechas:=' and i.fecha>='''+DateToStr(desde.DateTime)+''' and i.fecha<='''+DateToStr(hasta.DateTime)+'''';
           FormatSettings.ShortDateFormat:='dd-mm-yyyy';
           UfrmRptAutoDifeterenciasInvenP.rptfecha.Caption:=DateToStr(desde.DateTime)+' al '+DateToStr(hasta.DateTime);
      end;

       FormatSettings.ShortDateFormat:='yyyy-mm-dd';
       s:='delete from rptinventario_parcial';
       PQueryADO(ModuloBD.Q1,s,'e','');

       s:='select i.id_articulo, i.id_bodega, i.fecha, i.stock_actual, i.stock_real, '
            +'i.stock_teorico, i.compras, i.stock_ini, i.costo, a.nombre as ''NombreArticulo'', '
            +'b.nombre as ''NombreBodega'', u.abrev, '
            +'(ABS(i.stock_real) - ABS(i.stock_actual)) as diferencia '
            +'from inventario_parcial i, articulo a, bodega b, unidad u, conversion_unid cu '
            +'where i.id_articulo=a.id_articulo and i.id_bodega=b.id_bodega '
            +'and u.id_unidad=cu.id_unid_inventario and i.id_articulo=cu.id_articulo '
            +sarticulo
            +sbodega
            +FiltroFechas
            +' order by i.id_articulo, i.fecha';
       PQueryADO(ModuloBD.Q1,s,'o','');
       while not(ModuloBD.Q1.Eof) do begin
               Diferencia:=ModuloBD.Q1.FieldByName('costo').AsFloat * ModuloBD.Q1.FieldByName('diferencia').AsFloat;
               diferencia_stock:=ModuloBD.Q1.FieldByName('diferencia').AsFloat;

               if diferencia_stock<0 then
                    Diferencia:=0.00;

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
        //            +ModuloBD.Q1.FieldByName('diferencia').AsString+',' Correccion solicitada por Roberto Hasbun diferencias positivas no sumarlas
                    +FloatToStr(Diferencia_Stock)+','
                    +FloatToStr(Diferencia)+')';
               PQueryADO(ModuloBD.Q2,s,'e','');

               ModuloBD.Q1.Next;
       end;

       s:='select id_articulo, nombre, diferencia_stock,costo, '
       //        +'ABS(diferencia_stock*costo) as total '
       /// SE AGREGA LA VALIDACION PARA ROBERTO HASBUN DROJO 2020-02-04
          +'(CASE WHEN diferencia_Stock>0 THEN 0 ELSE ABS(diferencia_stock*costo) END )as total '
            +'from rptinventario_parcial where diferencia_stock <> 0';
       UfrmRptAutoDifeterenciasInvenP.ADOQuery1.Close;
       UfrmRptAutoDifeterenciasInvenP.ADOQuery1.SQL.Clear;
       UfrmRptAutoDifeterenciasInvenP.ADOQuery1.SQL.add(s);
       UfrmRptAutoDifeterenciasInvenP.ADOQuery1.open;

       if UfrmRptAutoDifeterenciasInvenP.ADOQuery1.Eof then
           ShowMessage('No existen datos para mostrar')
       else
           UfrmRptAutoDifeterenciasInvenP.RptDiferencia.Preview;

   finally

      UfrmRptAutoDifeterenciasInvenP.Free;

   end;

end;

procedure TUFrmRptDifInventarioAutoriza.Button2Click(Sender: TObject);
begin
   Close;
end;

procedure TUFrmRptDifInventarioAutoriza.chkArtClick(Sender: TObject);
begin
  if chkArt.Checked then
     DBLookupComboBox1.Enabled:=True
  else
      DBLookupComboBox1.Enabled:=False;

end;

procedure TUFrmRptDifInventarioAutoriza.chkBodClick(Sender: TObject);
begin
if chkBod.Checked then
   DBLookupComboBox2.Enabled:=True
else
    DBLookupComboBox2.Enabled:=False;
end;


procedure TUFrmRptDifInventarioAutoriza.FormCreate(Sender: TObject);
begin
    desde.DateTime:=Date;
    hasta.DateTime:=Date;
end;

end.
