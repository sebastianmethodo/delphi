unit UFrmRptRecetas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, quickrpt, Db, DBTables, ExtCtrls, StdCtrls,shared;

type
  TFrmRptRecetas = class(TForm)
    Table1: TTable;
    Table1Id_Conf: TAutoIncField;
    Table1Rut: TStringField;
    Table1Nombre: TStringField;
    Table1Direccion: TStringField;
    Table1Telefono: TStringField;
    Table1Fax: TStringField;
    Table1Email: TStringField;
    Table1Logo: TGraphicField;
    Table1RutContacto: TStringField;
    Table1Contacto: TStringField;
    Table1Tel_contacto: TStringField;
    Table1Observacion: TStringField;
    Table1DiaFiscal: TDateField;
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel2: TQRLabel;
    QRDBImage1: TQRDBImage;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRBand3: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText4: TQRDBText;
    QRBand4: TQRBand;
    QRGroup1: TQRGroup;
    QRDBText10: TQRDBText;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRDBText11: TQRDBText;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRDBText2: TQRDBText;
    QRBand2: TQRBand;
    QRLabel4: TQRLabel;
    QRDBText13: TQRDBText;
    QRDBText12: TQRDBText;
    QRBand5: TQRBand;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRSysData4: TQRSysData;
    Pag: TQRLabel;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    TReceta: TTable;
    QRLabel1: TQRLabel;
    QRDBText16: TQRDBText;
    QRLabel5: TQRLabel;
    QRExpr1: TQRExpr;
    QRLabel6: TQRLabel;
    QRExpr2: TQRExpr;
    QRDBText18: TQRDBText;
    QRLabel7: TQRLabel;
    QRLabel3: TQRLabel;
    QRDBText3: TQRDBText;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRDBText5: TQRDBText;
    QRDBText17: TQRDBText;
    Q2: TQuery;
    Query1: TQuery;
    Query1id_receta: TIntegerField;
    Query1nombre: TStringField;
    Query1descripcion: TStringField;
    Query1Porciones: TIntegerField;
    Query1CostoPorcion: TFloatField;
    Query1precio: TFloatField;
    Query1Codigo: TIntegerField;
    Query1nomc: TStringField;
    Query1cantidad: TFloatField;
    Query1unid: TStringField;
    Query1CNeto: TFloatField;
    Query1impuesto2: TFloatField;
    Query1id_articulo: TIntegerField;
    Query1recetaxinv: TFloatField;
    Query1Codigo_1: TIntegerField;
    Query1nomc_1: TStringField;
    Query1cantidad_1: TFloatField;
    Query1unid_1: TStringField;
    Query1Tipo: TStringField;
    Query1pre: TFloatField;
    Query1pre2: TFloatField;
    Q3: TQuery;
    procedure QRLabel7Print(sender: TObject; var Value: String);
    procedure Query1CalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var                                                                             
  FrmRptRecetas: TFrmRptRecetas;

implementation

{$R *.DFM}

procedure TFrmRptRecetas.QRLabel7Print(sender: TObject; var Value: String);
begin
if (MotorBD=BDMYSQL) then
  value:=query1.fieldbyname('Desc1').asString
else
  value:=query1.fieldbyname('Desc').asString;

end;
//*****************************************************************//
procedure TFrmRptRecetas.Query1CalcFields(DataSet: TDataSet);
var
  sql:string;
  var1,var2,var3:real;

begin
  //sql:='select d.costounit from detmovart d where d.id_articulo="'+Query1id_articulo.AsString+'"';
  sql:='SELECT'
 	 +' R.cantidad as var1,'
 	 +' CU.recetaxinv as var2,'
         +' CU.invxcompra as var3,'
         +' D.costounit'
  +' FROM'
         +' RptRecetas R,'
         +' conversion_unid CU,'
         +' detmovart D,'
         +' articulo A,'
         +' receta C'
  +' WHERE'
     +' R.Id_Receta=C.Id_Receta'
     +' AND A.id_articulo=R.codigo'
     +' AND A.id_articulo=CU.id_articulo'
     +' AND R.codigo IS NOT NULL'
     +' AND D.id_articulo="'+Query1id_articulo.AsString+'"'
  +' ORDER BY'
         +' R.Id_Receta, D.id_detmovart desc limit 1';

  Q2.SQL.Clear;
  Q2.SQL.Add(sql);
  Q2.Open;

  //si se encontró en la detmovart
  if Not Q2.Eof then
  begin
    query1pre.value:=Round(Q2.FieldByName('costounit').AsFloat * Q2.FieldByName('var3').AsFloat);
    query1pre2.value:=Round((Q2.FieldByName('costounit').AsFloat / Q2.FieldByName('var3').AsFloat
                     * Q2.FieldByName('var1').AsFloat) / Q2.FieldByName('var2').AsFloat)
  end
  else
  //si no se encontró en la detmovart
  begin
    sql:='select precio from articulo where id_articulo="'+Query1id_articulo.AsString+'"';
    Q2.SQL.Clear;
    Q2.SQL.Add(sql);
    Q2.Open;

    sql:='SELECT'
 	 +' R.cantidad as var1,'
 	 +' CU.recetaxinv as var2,'
         +' CU.invxcompra as var3'
    +' FROM'
         +' RptRecetas R,'
         +' conversion_unid CU,'
         +' articulo A,'
         +' receta C'
    +' WHERE'
      +' R.Id_Receta=C.Id_Receta'
      +' AND A.id_articulo=R.codigo'
      +' AND A.id_articulo=CU.id_articulo'
      +' AND R.codigo IS NOT NULL'
    +' ORDER BY'
         +' R.Id_Receta';
    Q3.SQL.Clear;
    Q3.SQL.Add(sql);
    Q3.Open;

    query1pre.value:=Round(Q2.FieldByName('precio').AsFloat * Q3.FieldByName('var3').AsFloat);
    query1pre2.value:=Round((Q2.FieldByName('precio').AsFloat / Q3.FieldByName('var3').AsFloat
                     * Q3.FieldByName('var1').AsFloat) / Q3.FieldByName('var2').AsFloat)
  end;

  //  +' ROUND(D.costounit*CU.invxcompra) AS precio1,'
  //  +' ROUND(((D.costounit/CU.invxcompra)*(R.cantidad)) / CU.recetaxinv) as precio2,'
end;
//*****************************************************************//
end.
