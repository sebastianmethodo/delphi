unit Unit2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids,  Buttons, AdvObj, BaseGrid, AdvGrid;

type
  TfrmVerReceta = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    txtIDReceta: TEdit;

    btnCerrar: TBitBtn;
    txtNombreReceta: TEdit;
    Label2: TLabel;
    Lbl_receta: TLabel;
    Button1: TButton;
    NomBodega: TLabel;
    TxtCantidad: TEdit;
    NomElaborado: TLabel;
    CantidadElab: TLabel;
    IdProduccion: TLabel;
    G: TAdvStringGrid;
    procedure btnCerrarClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmVerReceta: TfrmVerReceta;

implementation

uses UFrmRptRecetaProd;

{$R *.DFM}
//****************************************************************************//
procedure TfrmVerReceta.btnCerrarClick(Sender: TObject);
begin
  Close;
end;
//****************************************************************************//
procedure TfrmVerReceta.Button1Click(Sender: TObject);
Var
      s:string;
begin
      Application.CreateForm(TFrmRptRecetaProd,FrmRptRecetaProd);

      FrmRptRecetaProd.nombre_bodega.Caption:='BODEGA: '+NomBodega.Caption;
      FrmRptRecetaProd.NomElaborado.Caption:='Artículo Elaborado: '+NomElaborado.Caption;
      FrmRptRecetaProd.CantElaborar.Caption:='Cantidad a Elaborar: '+CantidadElab.Caption;
      FrmRptRecetaProd.num_folio.Caption:='FOLIO Nº: '+IdProduccion.Caption;
      s:='SELECT '
               +QuotedStr(' I           ')+' as Tipo, '
               +'a.id_articulo as ID, '
               +'a.nombre, '
               +'(ri.cantidad * '+TxtCantidad.Text+') as cantidad, '
               +'ri.unidad, '
               +QuotedStr('   ') +'as porciones '
               +'FROM '
               +'articulo a left join receta_ingrediente ri on a.id_articulo=ri.id_articulo '
               +'WHERE '
               +'ri.id_receta='+QuotedStr(TxtIdReceta.Text)
               +'and ri.id_articulo is not null '
               +'UNION '
               +'SELECT '
               +'subreceta.NOMBRE, '
               +'a.id_articulo as ID, '
               +'a.nombre, '
               +'((sri.cantidad * ri.cantidad) * '+TxtCantidad.Text+') as cantidad, '
               +'sri.unidad, '
               +'convert(varchar,ROUND(subreceta.porciones,2),10) as porciones '
               +'FROM '
               +'articulo a '
               +'LEFT OUTER JOIN subreceta_ingrediente sri ON (a.id_articulo = sri.id_articulo) '
               +'INNER JOIN subreceta ON (sri.ID_SUBRECETA = subreceta.ID_SUBRECETA), '
               +'receta_ingrediente ri '
               +'WHERE '
               +'(ri.id_receta = '+QuotedStr(TxtIdReceta.Text)+') AND '
               +'(ri.id_subreceta = sri.id_subreceta) ';

      FrmRptRecetaProd.Query1.Close;
      FrmRptRecetaProd.Query1.SQL.Clear;
      FrmRptRecetaProd.Query1.SQL.Add(s);
      FrmRptRecetaProd.Query1.Open;
      FrmRptRecetaProd.QuickRep1.Preview;
      FrmRptRecetaProd.Destroy;
end;

end.
