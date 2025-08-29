unit UFormPrintHarticulo;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  quickrpt, Db, DBTables, ExtCtrls, Qrctrls;

type
  TFormPrintHarticulo = class(TForm)
    QuickRep1: TQuickRep;
    Qprov: TQuery;
    QRBand1: TQRBand;
    QRBand4: TQRBand;
    QRGroup1: TQRGroup;
    QRGroup2: TQRGroup;
    QRGroup3: TQRGroup;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRShape1: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRDBText1: TQRDBText;
    QRLabel8: TQRLabel;
    QRDBText2: TQRDBText;
    QRLabel17: TQRLabel;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRSysData1: TQRSysData;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    QRDBText10: TQRDBText;
    QprovId_articulo: TIntegerField;
    QprovNombre: TStringField;
    QprovPrecio: TCurrencyField;
    QprovId_bodega: TIntegerField;
    QprovId_grupo: TIntegerField;
    QprovDescripcion: TStringField;
    QprovMarca: TIntegerField;
    QprovImpuesto1: TFloatField;
    QprovImpuesto2: TFloatField;
    QprovId_orden: TIntegerField;
    QprovNorden: TIntegerField;
    QprovId_proveedor: TIntegerField;
    QprovFecha_Creacion: TDateField;
    QprovEstado: TStringField;
    QprovFecha_Modificacion: TDateField;
    QprovId_operador: TIntegerField;
    QprovTotal_Orden: TCurrencyField;
    QprovGuia: TStringField;
    QprovObservacion: TStringField;
    QprovId_orden_1: TIntegerField;
    QprovId_articulo_1: TIntegerField;
    QprovCantidad: TFloatField;
    QprovPrecio_1: TFloatField;
    QprovID_Proveedor_1: TIntegerField;
    QprovRut: TIntegerField;
    QprovDv: TStringField;
    QprovNombre_1: TStringField;
    QprovGiro: TStringField;
    QprovDireccion: TStringField;
    QprovComuna: TStringField;
    QprovCiudad: TStringField;
    QprovTelefono_Op1: TStringField;
    QprovTelefono_Op2: TStringField;
    QprovFecha_ingreso: TStringField;
    QprovFecha_mod: TDateField;
    QprovId_conversion: TIntegerField;
    QprovId_articulo_2: TIntegerField;
    QprovId_unid_compra: TIntegerField;
    QprovId_unid_inventario: TIntegerField;
    QprovInvXCompra: TFloatField;
    QprovRecetaXInv: TFloatField;
    QprovId_unid_receta: TIntegerField;
    QprovPrecio_2: TCurrencyField;
    QprovId_unidad: TIntegerField;
    QprovNombre_2: TStringField;
    QprovAbrev: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormPrintHarticulo: TFormPrintHarticulo;

implementation

{$R *.DFM}
























procedure TFormPrintHarticulo.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
Action := caFree;
end;

end.
