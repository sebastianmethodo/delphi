unit UfrmStockTeorico;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons,shared;

type
  TFrmStockTeorico = class(TForm)
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    cbPeriodo: TComboBox;
    lblperiodo: TLabel;
    Label1: TLabel;
    lblDesde: TLabel;
    lblHasta: TLabel;
    Label3: TLabel;
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmStockTeorico: TFrmStockTeorico;

implementation

uses DmBD;

{$R *.DFM}

procedure TFrmStockTeorico.BitBtn1Click(Sender: TObject);
var i,periodo,CODE:integer;
    cant_ant,cant_rec,VALOR,sactual,scompras:real;
//    id_orden:integer;
    c_compra,recetaxinv:real;
    p_compra:real;
    FInicio:string;
    EVta:boolean;
    aux,squery:string;
begin
  squery:='delete from RptStockPer';
  PQueryADO(ModuloBD.qSS,squery,'e','StockTeorico');

     //Agrego articulos a RptStockPer
        squery:='select * from articulo a ';
        PQueryADO(ModuloBD.qSS,squery,'o','veo si existe');
      while not ModuloBD.qSS.Eof do begin

       squery:='insert into RptStockPer (id_articulo,sinicial,sfinal) values ('
           +ModuloBD.qSS.fieldbyname('id_articulo').asString+','
           +ModuloBD.qSS.fieldbyname('sinicial').asstring+',0'
           +')';
        PQueryADO(ModuloBD.qSS1,squery,'e','Cierre Periodo:Reporte temporal RptStockPer');
     end;

end;

end.
