unit DmBD;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables;

type
  TModuloBD = class(TDataModule)
    tblFamilia: TTable;
    qVacia: TQuery;
    qVacia2: TQuery;
    qVacia3: TQuery;
    DSPos1: TDataSource;
    Query1: TQuery;
    UpdateSQL1: TUpdateSQL;
    DSFam: TDataSource;
    QueryFam: TQuery;
    QueryPedido: TQuery;
    QFPago: TQuery;
    QVenta: TQuery;
    QSilla: TQuery;
    QLog: TQuery;
    DPantalla: TQuery;
    DPantallaBitmap: TGraphicField;
    DPantallaId_pantalla: TIntegerField;
    DPantallaNombre: TStringField;
    DPantallaEtiqueta: TStringField;
    DPantallaFila: TIntegerField;
    DPantallaCol: TIntegerField;
    DPantallaAncho: TIntegerField;
    DPantallaAlto: TIntegerField;
    DPantallaFuncion: TIntegerField;
    DPantallaValor: TStringField;
    DPantallaFontColor: TStringField;
    DPantallaFontSize: TIntegerField;
    DPantallaFontName: TStringField;
    DPantallaFontStyle: TStringField;
    DPantallaBitmapFile: TStringField;
    DPantallaBitmapLayout: TStringField;
    qDiaFiscal: TQuery;
    QSubReceta: TQuery;
    TCliente: TTable;
    TSistema: TTable;
    TSistemaId_Conf: TAutoIncField;
    TSistemaRut: TStringField;
    TSistemaNombre: TStringField;
    TSistemaDireccion: TStringField;
    TSistemaTelefono: TStringField;
    TSistemaFax: TStringField;
    TSistemaEmail: TStringField;
    TSistemaRutContacto: TStringField;
    TSistemaContacto: TStringField;
    TSistemaTel_contacto: TStringField;
    TSistemaObservacion: TStringField;
    TSistemaDiaFiscal: TDateField;
    TSistemaComision: TFloatField;
    qProducto: TQuery;
    Query2: TQuery;
    Query3: TQuery;
    DPantallaSigPantalla: TIntegerField;
    fQuery: TQuery;
    Table1: TTable;
    Table2: TTable;
    TblPerfil: TTable;
    tblreceta: TTable;
    tblingrediente: TTable;
    TblBodega: TTable;
    TblUnidad: TTable;
    TblGrArt: TTable;
    TSistemaLOGO: TBlobField;
    TblProducto: TTable;
    QWork: TQuery;
    Qadd: TQuery;
    Query4: TQuery;
    qvacia4: TQuery;
    QShared1: TQuery;
    procedure QueryPedidoPostError(DataSet: TDataSet; E: EDatabaseError;
      var Action: TDataAction);
    procedure QueryPedidoAfterPost(DataSet: TDataSet);
    procedure QueryPedidoAfterInsert(DataSet: TDataSet);
    procedure TblMesaPostError(DataSet: TDataSet; E: EDatabaseError;
      var Action: TDataAction);
    procedure TblProductoPostError(DataSet: TDataSet; E: EDatabaseError;
      var Action: TDataAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ModuloBD: TModuloBD;

implementation

{$R *.DFM}

procedure TModuloBD.QueryPedidoPostError(DataSet: TDataSet;
  E: EDatabaseError; var Action: TDataAction);
begin
showmessage('erro');
end;

procedure TModuloBD.QueryPedidoAfterPost(DataSet: TDataSet);
begin
showmessage('sool');
end;

procedure TModuloBD.QueryPedidoAfterInsert(DataSet: TDataSet);
begin
showmessage('insert');
end;

procedure TModuloBD.TblMesaPostError(DataSet: TDataSet; E: EDatabaseError;
  var Action: TDataAction);
var nmesa:integer;
begin

end;

procedure TModuloBD.TblProductoPostError(DataSet: TDataSet;
  E: EDatabaseError; var Action: TDataAction);
  var pid:integer;
begin

end;

end.
