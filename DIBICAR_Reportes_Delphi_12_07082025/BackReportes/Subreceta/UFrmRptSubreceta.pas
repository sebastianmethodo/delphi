unit UFrmRptSubreceta;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, Db, quickrpt, Qrctrls, ExtCtrls, DBTables;

type
  TFrmRptSubreceta = class(TForm)
    QArticulo: TQuery;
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
    DataSource1: TDataSource;
    QuickRep1: TQuickRep;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText10: TQRDBText;
    QRLabel8: TQRLabel;
    QRDBText11: TQRDBText;
    QRDBText9: TQRDBText;
    QRLabel5: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel2: TQRLabel;
    QRBand2: TQRBand;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRLabel7: TQRLabel;
    QRLabel19: TQRLabel;
    QRSysData1: TQRSysData;
    QRBand4: TQRBand;
    QRSysData3: TQRSysData;
    QRSysData4: TQRSysData;
    QRSysData2: TQRSysData;
    QRBand3: TQRBand;
    QRDBImage1: TQRDBImage;
    QArticuloPRECIO: TFloatField;
    QArticuloID_SUBRECETA: TIntegerField;
    QArticuloNOMBRE: TStringField;
    QArticuloDESCRIPCION: TStringField;
    QArticuloFCREACION: TDateField;
    QArticuloFMODIFICACION: TDateField;
    QArticuloporciones: TFloatField;
    QArticuloCOSTOPORCION: TFloatField;
    QArticuloUNIDPROD: TIntegerField;
    QArticuloID_SUBRECETA_1: TIntegerField;
    QArticuloID_ARTICULO: TIntegerField;
    QArticuloCANTIDAD: TFloatField;
    QArticuloUNIDAD: TStringField;
    QArticuloCOSTO: TFloatField;
    QArticuloID_ARTICULO_1: TIntegerField;
    QArticuloNOMBRE_1: TStringField;
    QArticuloPRECIO_1: TFloatField;
    QArticuloSINICIAL: TFloatField;
    QArticuloSMIN: TFloatField;
    QArticuloSMAX: TFloatField;
    QArticuloID_BODEGA: TIntegerField;
    QArticuloID_GRUPO: TIntegerField;
    QArticuloDESCRIPCION_1: TStringField;
    QArticuloSFINAL: TFloatField;
    QArticuloPERIODO: TIntegerField;
    QArticuloMARCA: TIntegerField;
    QArticuloIMPUESTO1: TFloatField;
    QArticuloIMPUESTO2: TFloatField;
    QArticuloactivo: TIntegerField;
    QArticuloULTPRECIO: TFloatField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptSubreceta: TFrmRptSubreceta;

implementation

{$R *.DFM}





end.
