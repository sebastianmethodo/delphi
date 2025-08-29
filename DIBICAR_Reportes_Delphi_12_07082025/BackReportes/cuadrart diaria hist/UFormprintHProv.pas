unit UFormprintHProv;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, quickrpt, Qrctrls, Db, DBTables;

type
  TFormprintHProv = class(TForm)
    QuickRep1: TQuickRep;
    QPrint: TQuery;
    QRBand1: TQRBand;
    QRBand2: TQRBand;
    QRBand3: TQRBand;
    QRLabel1: TQRLabel;
    QRShape1: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel19: TQRLabel;
    QRDBText9: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText10: TQRDBText;
    QRLabel8: TQRLabel;
    QRLabel20: TQRLabel;
    QRDBText13: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText14: TQRDBText;
    QRLabel21: TQRLabel;
    QRLabel18: TQRLabel;
    QRDBText12: TQRDBText;
    QRDBText6: TQRDBText;
    QRLabel15: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel3: TQRLabel;
    QRDBText2: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText1: TQRDBText;
    QRExpr1: TQRExpr;
    QRSysData1: TQRSysData;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRLabel13: TQRLabel;
    QRDBText5: TQRDBText;
    QPrintId_orden: TIntegerField;
    QPrintNorden: TIntegerField;
    QPrintId_proveedor: TIntegerField;
    QPrintFecha_Creacion: TDateField;
    QPrintEstado: TStringField;
    QPrintFecha_Modificacion: TDateField;
    QPrintId_operador: TIntegerField;
    QPrintTotal_Orden: TCurrencyField;
    QPrintGuia: TStringField;
    QPrintObservacion: TStringField;
    QPrintId_orden_1: TIntegerField;
    QPrintId_articulo: TIntegerField;
    QPrintCantidad: TFloatField;
    QPrintPrecio: TFloatField;
    QPrintID_Proveedor_1: TIntegerField;
    QPrintRut: TIntegerField;
    QPrintDv: TStringField;
    QPrintNombre: TStringField;
    QPrintGiro: TStringField;
    QPrintDireccion: TStringField;
    QPrintComuna: TStringField;
    QPrintCiudad: TStringField;
    QPrintTelefono_Op1: TStringField;
    QPrintTelefono_Op2: TStringField;
    QPrintFecha_ingreso: TStringField;
    QPrintFecha_mod: TDateField;
    QPrintId_articulo_1: TIntegerField;
    QPrintNombre_1: TStringField;
    QPrintPrecio_1: TCurrencyField;
    QPrintSinicial: TFloatField;
    QPrintSmin: TFloatField;
    QPrintSmax: TFloatField;
    QPrintId_bodega: TIntegerField;
    QPrintId_grupo: TIntegerField;
    QPrintDescripcion: TStringField;
    QPrintSfinal: TFloatField;
    QPrintPeriodo: TIntegerField;
    QPrintMarca: TIntegerField;
    QPrintImpuesto1: TFloatField;
    QPrintImpuesto2: TFloatField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormprintHProv: TFormprintHProv;

implementation

{$R *.DFM}




procedure TFormprintHProv.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
Action := caFree;
end;

end.
