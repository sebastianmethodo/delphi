unit UFrmFiltroRecetas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls, DBCtrls, Calendar,
  Mask, ComCtrls,shared;

type
  TFrmFiltroRecetas = class(TForm)
    Button1: TButton;
    Panel1: TPanel;
    Panel2: TPanel;
    Button2: TButton;
    Articulos: TTable;
    DataSource1: TDataSource;
    recetas: TTable;
    DataSource2: TDataSource;
    Articulo: TDBLookupComboBox;
    receta: TDBLookupComboBox;
    Label3: TLabel;
    Label4: TLabel;
    Panel4: TPanel;
    Label6: TLabel;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    CheckBox4: TCheckBox;
    GroupBox1: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    recetasId_receta: TAutoIncField;
    recetasNombre: TStringField;
    recetasDescripcion: TStringField;
    recetasFCreacion: TDateField;
    recetasFModificacion: TDateField;
    recetasCostoPorcion: TFloatField;
    recetasPrecio: TFloatField;
    Hola: TButton;
    ArticulosId_articulo: TAutoIncField;
    ArticulosNombre: TStringField;
    ArticulosPrecio: TCurrencyField;
    ArticulosSinicial: TFloatField;
    ArticulosSmin: TFloatField;
    ArticulosSmax: TFloatField;
    ArticulosId_bodega: TIntegerField;
    ArticulosId_grupo: TIntegerField;
    ArticulosDescripcion: TStringField;
    ArticulosSfinal: TFloatField;
    ArticulosPeriodo: TIntegerField;
    ArticulosMarca: TIntegerField;
    ArticulosImpuesto1: TFloatField;
    ArticulosImpuesto2: TFloatField;
    QBusca: TQuery;
    RecetaIngold: TTable;
    RecetaIngoldId_Receta: TIntegerField;
    RecetaIngoldId_articulo: TIntegerField;
    RecetaIngoldCantidad: TFloatField;
    RecetaIngoldUnidad: TStringField;
    RecetaIngoldCosto: TFloatField;
    RecetaIngoldId_subreceta: TIntegerField;
    QBuscaId_receta: TIntegerField;
    QBuscaNombre: TStringField;
    QBuscaDescripcion: TStringField;
    QBuscaFCreacion: TDateField;
    QBuscaFModificacion: TDateField;
    QBuscaCostoPorcion: TFloatField;
    QBuscaPrecio: TFloatField;
    QBusca2: TQuery;
    QBusca2Id_articulo: TIntegerField;
    QBusca2Nombre: TStringField;
    QBusca2Precio: TCurrencyField;
    QBusca2Sinicial: TFloatField;
    QBusca2Smin: TFloatField;
    QBusca2Smax: TFloatField;
    QBusca2Id_bodega: TIntegerField;
    QBusca2Id_grupo: TIntegerField;
    QBusca2Descripcion: TStringField;
    QBusca2Sfinal: TFloatField;
    QBusca2Periodo: TIntegerField;
    QBusca2Marca: TIntegerField;
    QBusca2Impuesto1: TFloatField;
    QBusca2Impuesto2: TFloatField;
    QBusca3: TQuery;
    QBusca3Id_subreceta: TIntegerField;
    QBusca3Nombre: TStringField;
    QBusca3Descripcion: TStringField;
    QBusca3FCreacion: TDateField;
    QBusca3FModificacion: TDateField;
    QBusca3CostoPorcion: TFloatField;
    QBusca3UnidProd: TIntegerField;
    QBusca3Precio: TFloatField;
    ProgressBar1: TProgressBar;
    RecetaIng: TQuery;
    RecetaIngID_RECETA: TIntegerField;
    RecetaIngID_ARTICULO: TIntegerField;
    RecetaIngCANTIDAD: TFloatField;
    RecetaIngUNIDAD: TStringField;
    RecetaIngCOSTO: TFloatField;
    RecetaIngID_SUBRECETA: TIntegerField;
    QBusca3porciones: TFloatField;
    recetasporciones: TFloatField;
    QBuscaporciones: TFloatField;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure checkbox1Click(Sender: TObject);
    procedure checkbox2Click(Sender: TObject);
    procedure checkbox4Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure CheckBox4MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox2MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBox3MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure HolaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroRecetas: TFrmFiltroRecetas;
  d:integer;
implementation

uses UFrmRptRecetas, UCostoRecetasUpdate, UfrmMenu;

{$R *.DFM}

procedure TFrmFiltroRecetas.Button1Click(Sender: TObject);
var
check1,check2,check3,check4,s,m: string;
begin
  If MainForm.COSTO_RECETAS_UPDATE = false then begin
    Application.CreateForm(TCostoUpdate,CostoUpdate);
    CostoUpdate.Show;
    Application.ProcessMessages;
    CostoUpdate.OKClick(Sender); //actualizar costos inmediatamente sin preguntar
  //  CostoUpdate.ShowModal;
   // CostoUpdate.destroy;
    MainForm.COSTO_RECETAS_UPDATE:=true;
  end;

  check1:='';
  check2:='';

  if (checkbox1.checked=true) and (Articulo.Text<>'') then begin
//    check1:=' and a.id_receta='+inttostr(articulosid_articulo.value);
    check3:=' and a.id_articulo='+inttostr(articulosid_articulo.value);
    check1:=' and R.codigo='+inttostr(articulosid_articulo.value);
  end;

  if (checkbox2.checked=true) and (receta.Text<>'')then begin
    check2:=' and R.id_receta='+inttostr(recetasid_receta.value);
    check4:=' and a.id_receta='+inttostr(recetasid_receta.value);
  end;
  if (checkbox4.checked=true) then begin
    check1:='';
    check2:='';
    check3:='';
    check4:='';
  end;

  REcetaing.Close;
  REcetaing.Sql.Clear;
  REcetaing.Sql.Add('SELECT * '+
               'FROM receta R ,receta_ingrediente a '+
               'WHERE '+
               '( R.id_receta = a.Id_receta ) '
               + check3
               + check4);
  REcetaing.Open;
  if REcetaing.Eof then
  begin
    ShowMessage('No hay Datos Disponibles!!!');
    exit;
  end;

QBusca.Close;
QBusca.Sql.Clear;
QBusca.Sql.Add('delete from rptrecetas');
QBusca.execsql;

RecetaIng.close;
RecetaIng.Open;
RecetaIng.First;
FrmRptRecetas.TReceta.Open;
ProgressBar1.max:=Recetaing.recordcount;
while Not RecetaIng.Eof do
 begin
      ProgressBar1.StepIt;
      QBusca.Close;
      QBusca.Sql.Clear;
      QBusca.Sql.Add('Select * From Receta Where Id_Receta='+RecetaIngid_Receta.AsString);
      QBusca.Open;
      QBusca.First;
      if QBusca.RecordCount>0 then
       begin
          FrmRptRecetas.TReceta.Append;
          FrmRptRecetas.TReceta.fieldbyname('Id_Receta').AsString:=RecetaIngid_Receta.AsString;
          FrmRptRecetas.TReceta.fieldbyname('Nombre').AsString:=QBuscaNombre.AsString;
          FrmRptRecetas.TReceta.fieldbyname('Descripcion').AsString:=QBuscaDescripcion.AsString;
          FrmRptRecetas.TReceta.fieldbyname('Porciones').AsString:=QBuscaPorciones.AsString;
          FrmRptRecetas.TReceta.fieldbyname('CostoPorcion').AsString:=QBuscaCostoPorcion.AsString;
          FrmRptRecetas.TReceta.fieldbyname('Precio').AsString:=QBuscaPrecio.AsString;
          if RecetaIngId_Articulo.AsInteger>0 then
            begin
              FrmRptRecetas.TReceta.fieldbyname('Tipo').AsString:='Ingre';
              // Puede ser FrmRptRecetas.TRecetaTipo.AsString:='I';
              QBusca2.Close;
              QBusca2.Sql.Clear;
              QBusca2.Sql.Add('Select * From Articulo A Where Id_Articulo='+RecetaIngId_Articulo.AsString);
              QBusca2.Open;
              QBusca2.First;
              if QBusca2.RecordCount>0 then
               begin
                FrmRptRecetas.TReceta.fieldbyname('Codigo').AsString:=QBusca2Id_Articulo.AsString;
                FrmRptRecetas.TReceta.fieldbyname('NomC').AsString:=QBusca2Nombre.AsString;
                //FrmRptRecetas.TRecetaDesC.AsString:=QBusca2Descripcion.AsString;
                if (MotorBD=BDMYSQL) then
                   FrmRptRecetas.TReceta.fieldbyname('DesC1').AsString:=QBusca2Descripcion.AsString
                  else
                  FrmRptRecetas.TReceta.fieldbyname('DesC').AsString:=QBusca2Descripcion.AsString;
                FrmRptRecetas.TReceta.fieldbyname('Cantidad').AsString:=RecetaIngCantidad.AsString;
                FrmRptRecetas.TReceta.fieldbyname('Unid').AsString:=RecetaIngUnidad.AsString;
                FrmRptRecetas.TReceta.Post;
               end
              else
                FrmRptRecetas.TReceta.Cancel;
            end
          else
           begin
              FrmRptRecetas.TReceta.fieldbyname('Tipo').AsString:='Subr';
              // Puede ser FrmRptRecetas.TRecetaTipo.AsString:='R';
              QBusca3.Close;
              QBusca3.Sql.Clear;
              QBusca3.Sql.Add('Select * From SubReceta S Where Id_SubReceta='+RecetaIngId_SubReceta.AsString);
              QBusca3.Open;
              QBusca3.First;
             // while not QBusca3.eof do begin
                if QBusca3.RecordCount>0 then
                begin
                 // FrmRptRecetas.TReceta.Append;
                  FrmRptRecetas.TReceta.fieldbyname('Codigo').AsString:=QBusca3Id_SubReceta.AsString;
                  FrmRptRecetas.TReceta.fieldbyname('NomC').AsString:=QBusca3Nombre.AsString;
                  //FrmRptRecetas.TRecetaDesC.AsString:=QBusca3Descripcion.AsString;
                  if (MotorBD=BDMYSQL) then
                    FrmRptRecetas.TReceta.fieldbyname('DesC1').AsString:=QBusca2Descripcion.AsString
                  else
                    FrmRptRecetas.TReceta.fieldbyname('DesC').AsString:=QBusca2Descripcion.AsString;

                  FrmRptRecetas.TReceta.fieldbyname('Cantidad').AsString:=RecetaIngCantidad.AsString;
                  FrmRptRecetas.TReceta.fieldbyname('Unid').AsString:=RecetaIngUnidad.AsString;
                  FrmRptRecetas.TReceta.Post;
                end
                else
                  FrmRptRecetas.TReceta.Cancel;

                QBusca3.next;
              //end;
           end;   
       end;
      RecetaIng.Next;
 end;
recetas.close;
RecetaIng.Close;
QBusca.Close;
QBusca2.Close;
FrmRptRecetas.Close;
FrmRptRecetas.TReceta.close;
FrmrptRecetas.query1.sql.clear;

//CONSULTA ANTIGUA
{s:='Select R.id_receta,R.NOMBRE,R.descripcion,R.Porciones,R.CostoPorcion,R.precio,'
//+' R.Codigo,R.nomc,R.cantidad,R.unid,a.Precio as CNeto,a.impuesto2,cu.invxcompra,cu.recetaxinv'
+' R.Codigo,R.nomc,R.cantidad,R.unid, R.Tipo as Tipo'
//+' From RptRecetas R, Receta C, articulo a, conversion_unid cu '
+' From RptRecetas R'
//+' Where R.Id_Receta=C.Id_Receta '
//+' and a.id_articulo=R.codigo and a.id_articulo=cu.id_articulo'
+' WHERE R.codigo IS NOT NULL '
+ check1
+ check2
+ ' Order By R.Id_Receta';}

//CONSULTA sin orden
{s:='Select R.id_receta,R.NOMBRE,R.descripcion,R.Porciones,R.CostoPorcion,R.precio,'
+' R.Codigo,R.nomc,R.cantidad,R.unid,a.Precio as CNeto,a.impuesto2,'
+' ROUND(a.ultprecio*cu.invxcompra) as precio1, '
+' ROUND(((a.ultprecio/cu.invxcompra)*(R.cantidad)) / cu.recetaxinv) as precio2, '
+' cu.recetaxinv,'
+' R.Codigo,R.nomc,R.cantidad,R.unid, R.Tipo as Tipo'
+' From RptRecetas R, Receta C, articulo a, conversion_unid cu '
+' Where R.Id_Receta=C.Id_Receta '
+' and a.id_articulo=R.codigo and a.id_articulo=cu.id_articulo'
+' and R.codigo IS NOT NULL '
+  check1
+  check2
+' Order By R.Id_Receta';    }

//CONSULTA NUEVA
s:='SELECT '
 	+' R.id_receta,'
 	+' R.nombre,'
 	+' R.descripcion,'
 	+' R.Porciones,'
 	+' R.CostoPorcion,'
 	+' R.precio,'
 	+' R.Codigo,'
 	+' R.nomc,'
 	+' R.cantidad,'
 	+' R.unid,'
 	+' A.precio as CNeto,'
 	+' A.impuesto2,'
     //	+' ROUND(A.precio*CU.invxcompra) AS precio1,'
     //	+' ROUND(((A.precio/CU.invxcompra)*(R.cantidad)) / CU.recetaxinv) as precio2,'
     // +' ROUND(D.costounit*CU.invxcompra) AS precio1,'
     // +' ROUND(((D.costounit/CU.invxcompra)*(R.cantidad)) / CU.recetaxinv) as precio2,'
        +' A.id_articulo as id_articulo,'
 	+' CU.recetaxinv,'
 	+' R.Codigo,'
 	+' R.nomc,'
 	+' R.cantidad,'
 	+' R.unid,'
 	+' R.Tipo as Tipo'
 +' FROM'
        +' RptRecetas R,'
        +' Receta C,'
        +' articulo A,'
        +' conversion_unid CU'
     //   +' detmovart D'
 +' WHERE'
        +' R.Id_Receta=C.Id_Receta'
    +' AND A.id_articulo=R.codigo'
    +' AND A.id_articulo=CU.id_articulo'
    +' AND R.codigo IS NOT NULL'
 +' ORDER BY'
        +' R.Id_Receta'; //,D.id_detmovart desc limit 1';     

FrmRptRecetas.query1.sql.add(s);
FrmRptRecetas.TReceta.Open;
FrmRptRecetas.Query1.Open;

//-- calculos ---
 FrmRptRecetas.QRExpr1.Expression:='(Query1.Precio/'+ Format('%6.2f',[(gIVA/100)+1])+ ')-Query1.CostoPorcion';
 FrmRptRecetas.QRExpr2.Expression:='((Query1.CostoPorcion)*100)/(Query1.Precio/'+ Format('%6.2f',[(gIVA/100)+1]) +')';
//---------------

if FrmRptRecetas.TReceta.EOF then
  showmessage('No hay Datos Disponibles!!!') else
  begin
  FrmRptRecetas.table1.open;
  FrmRptRecetas.quickrep1.preview;
  end;
FrmRptRecetas.TReceta.close;
FrmRptRecetas.Table1.close;
FrmRptRecetas.Query1.Close;
ProgressBar1.Position:=0;
end;

procedure TFrmFiltroRecetas.Button2Click(Sender: TObject);
begin
Close;
end;

procedure TFrmFiltroRecetas.checkbox1Click(Sender: TObject);
begin
if d=0 then begin
if checkbox1.checked=true then
   articulo.Enabled:=true else articulo.Enabled:=false;
checkbox4.checked:=false;
end;
end;

procedure TFrmFiltroRecetas.checkbox2Click(Sender: TObject);
begin
if d=0 then begin
if checkbox2.checked=true then
   receta.Enabled:=true else receta.Enabled:=false;
checkbox4.checked:=false;
end;
end;

procedure TFrmFiltroRecetas.checkbox4Click(Sender: TObject);
begin
if d=4 then begin
articulo.Enabled:=false;
receta.Enabled:=false;
checkbox1.checked:=false;
checkbox2.checked:=false;
end;
end;

procedure TFrmFiltroRecetas.FormActivate(Sender: TObject);
var
i:integer;
begin
d:=4;
Application.CreateForm(TFrmRptRecetas,FrmRptRecetas);
FrmRptRecetas.Table1.open;
recetas.open;
Articulos.open;
end;

procedure TFrmFiltroRecetas.CheckBox4MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=4;
end;

procedure TFrmFiltroRecetas.CheckBox1MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroRecetas.CheckBox2MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroRecetas.CheckBox3MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
d:=0;
end;

procedure TFrmFiltroRecetas.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
recetas.close;
Articulos.close;
end;


procedure TFrmFiltroRecetas.HolaClick(Sender: TObject);
begin
Application.HelpJump('reporte_recetas');
end;

end.
