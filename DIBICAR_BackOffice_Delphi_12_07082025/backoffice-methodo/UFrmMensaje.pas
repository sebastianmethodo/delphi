unit UFrmMensaje;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons,DMBD;

type
  TFrmMensaje = class(TForm)
    Memo: TMemo;
    Aceptar: TBitBtn;
    procedure AceptarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMensaje: TFrmMensaje;

implementation

uses UFrmRptResCD, UFrmRptCDStock;

{$R *.DFM}

procedure TFrmMensaje.AceptarClick(Sender: TObject);
var
  id_articulo,id_subreceta:integer;
begin
  Hide;
  //Generación de tabla temporal de ingredientes
  with  ModuloBd.qSS1 do
  begin
    //Limpio tabla temporal de ingredientes
    sql.clear;
    sql.add('delete from Rec_Ing_Tmp');
    execsql;
    //--------------------------------------
    sql.clear;
    sql.add('Select * from receta_ingrediente order by id_subreceta');
    open;
    while not eof do
    begin
      if (fieldbyname('id_subreceta').asString <> '') then
      begin
        ModuloBd.qSS2.sql.clear;
        ModuloBd.qSS2.sql.add('Select * from subreceta_ingrediente where id_subreceta='+fieldbyname('id_subreceta').asString);
        ModuloBd.qSS2.open;
        while not ModuloBd.qSS2.eof do
        begin
          ModuloBd.qSS3.sql.clear;
          ModuloBd.qSS3.sql.add('insert into rec_ing_tmp (id_receta,id_articulo,cantidad,costo) values '
                   +'('+ Fieldbyname('id_receta').asString +','
                   + ModuloBd.qSS2.Fieldbyname('id_articulo').asString +','
                   + FloatToStr(Fieldbyname('cantidad').asFloat*ModuloBd.qSS2.Fieldbyname('cantidad').asFloat) +','
                   + ModuloBd.qSS2.Fieldbyname('Costo').asString +')'
                   );
          ModuloBd.qSS3.execsql;
          ModuloBd.qSS2.next;
        end;
      end
      else
      begin
        ModuloBd.qSS3.sql.clear;
        ModuloBd.qSS3.sql.add('insert into rec_ing_tmp (id_receta,id_articulo,cantidad,costo) values '
                 +'('+ Fieldbyname('id_receta').asString +','
                 + Fieldbyname('id_articulo').asString +','
                 + FloatToStr(Fieldbyname('cantidad').asFloat) +','
                 + Fieldbyname('Costo').asString +')'
                 );
        ModuloBd.qSS3.execsql;

      end;
      next;
    end;

  end;
  FrmRptCD.query1.active:=false;
  FrmRptCD.query1.active:=true;
  FrmRptCD.QrCDiaria.preview;
  with ModuloBD.qSS2 do begin
    sql.clear;
    sql.add('Delete from pedido');
    execsql;
    close;
  end;
end;

end.
