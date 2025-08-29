unit UFrmRptResumenCD;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, quickrpt, Qrctrls, ExtCtrls;

type
  TFrmRptResumenCD = class(TForm)
    QCaja: TQuery;
    QVenta: TQuery;
    QDescto: TQuery;
    QCPromedio: TQuery;
    QuickRep1: TQuickRep;
    QRGroup2: TQRGroup;
    QRLabel10: TQRLabel;
    QRBand2: TQRBand;
    QRDBText6: TQRDBText;
    QRBand1: TQRBand;
    QRLabel3: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel4: TQRLabel;
    PDescto: TQRLabel;
    QRLabel5: TQRLabel;
    TotalCaja: TQRLabel;
    TotalVenta: TQRLabel;
    TotalDescto: TQRLabel;
    QRLabel7: TQRLabel;
    IngresoVenta: TQRLabel;
    QRLabel1: TQRLabel;
    TotalInvitados: TQRLabel;
    CPromedio: TQRLabel;
    QRLabel2: TQRLabel;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRLabel8: TQRLabel;
    IngresoCaja: TQRLabel;
    DiferenciaCaja: TQRLabel;
    QRLabel11: TQRLabel;
    QRShape3: TQRShape;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRptResumenCD: TFrmRptResumenCD;

implementation

{$R *.DFM}


































end.
