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
    TblProducto: TTable;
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
    TSistemaLogo: TGraphicField;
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
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  ModuloBD: TModuloBD;

implementation

{$R *.DFM}

end.
