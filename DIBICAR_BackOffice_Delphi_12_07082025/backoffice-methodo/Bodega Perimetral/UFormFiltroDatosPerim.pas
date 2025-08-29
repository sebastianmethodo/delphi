unit UFormFiltroDatosPerim;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, cxFilter, cxData, strutils,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, cxGraphics, dxUIAClasses,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxFilterControl, Vcl.Menus,
  Vcl.StdCtrls, cxButtons, cxCalendar, cxTimeEdit, cxSpinEdit, cxCalc,
  cxDBFilterControl, cxCurrencyEdit, cxTextEdit, cxDBLookupComboBox,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TFrmFiltrarDatosPerim = class(TForm)
    Panel1: TPanel;
    btnsalir: TcxButton;
    BTNACEPTA: TcxButton;
    cxDBFilterControl1: TcxDBFilterControl;
    QryBodega: TFDQuery;
    DataSource1: TDataSource;
    QryArticulos: TFDQuery;
    DataSource2: TDataSource;
    DataSource3: TDataSource;
    QryUnidad: TFDQuery;
    QryBodegaNomBodega: TWideStringField;
    QryArticulosNomArticulo: TWideStringField;
    QryUnidadABREV: TWideStringField;
    procedure BTNACEPTAClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltrarDatosPerim: TFrmFiltrarDatosPerim;

implementation

uses UFrmBodegaPerimetral;

{$R *.dfm}

procedure TFrmFiltrarDatosPerim.BTNACEPTAClick(Sender: TObject);
var

  valor: string;

begin

  try

    FrmBodegaPerimetral.QryBodegaPeri.DisableControls;
    FrmBodegaPerimetral.QryBodegaPeri.Filtered := False;
    FrmBodegaPerimetral.QryBodegaPeri.Filter := cxDBFilterControl1.FilterText;
    FrmBodegaPerimetral.QryBodegaPeri.Filtered := True;

    FrmBodegaPerimetral.cxGrid1DBTableView1.DataController.Filter.FilterText := cxDBFilterControl1.FilterText;


    // FrmBodegaPerimetral.cxGrid1DBTableView1.DataController.Filter.Root.AddItem(FrmBodegaPerimetral.cxGrid1DBTableView1NomBodega,
    // foEqual,'',cxDBFilterControl1.FilterText);

    FrmBodegaPerimetral.cxGrid1DBTableView1.DataController.Filter.Active := True;

  finally

    FrmBodegaPerimetral.QryBodegaPeri.EnableControls;

  end;

end;

procedure TFrmFiltrarDatosPerim.FormShow(Sender: TObject);
begin

  QryBodega.Close;
  QryBodega.Open;
  QryArticulos.Close;
  QryArticulos.Open;
  QryUnidad.Close;
  QryUnidad.Open;


end;

end.
