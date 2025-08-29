unit UfrmProductoModificador;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Grids, DBCtrls, DB, Shared, AdvObj,
  BaseGrid, AdvGrid, DmBD, Data.Win.ADODB, AdvUtil, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmProductoModificador = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    cbx_producto: TDBLookupComboBox;
    Label2: TLabel;
    cbx_modificador: TDBLookupComboBox;
    bt_asocia: TcxButton;
    Label3: TLabel;
    bt_elimina: TcxButton;
    bt_cancela: TcxButton;
    DataSource1: TDataSource;
    DataSource2: TDataSource;
    Txt_IdModificador: TEdit;
    Stg_ProdMod: TAdvStringGrid;
    procedure bt_cancelaClick(Sender: TObject);
    procedure cbx_productoClick(Sender: TObject);
    procedure LlenaGrilla(grilla:TAdvStringGrid; Query:TADOQuery;  medidas:array of integer; cols_derecha: array of integer);
    procedure Stg_ProdModClick(Sender: TObject);
    procedure bt_eliminaClick(Sender: TObject);
    procedure bt_asociaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmProductoModificador: TFrmProductoModificador;

implementation

{$R *.dfm}

procedure TFrmProductoModificador.LlenaGrilla(grilla:TAdvStringGrid; Query:TADOQuery;  medidas:array of integer; cols_derecha: array of integer);
var i, j: integer;
    agregar:boolean;
begin
  for i:= 0 to grilla.RowCount do begin
    grilla.Rows[i].Clear;
  end;
  grilla.RowCount:=2;
  grilla.ColCount:=Query.FieldCount;
  grilla.FixedRows:=1;
  grilla.Fixedcols:=0;

  //----
  for i:=0 to grilla.ColCount-1 do begin
    grilla.ColWidths[i]:=50;
    //grilla.CellFont[i,0].Style:=[fsBold];
  end;
  for i:=0 to high(medidas) do begin
    grilla.ColWidths[i]:=medidas[i];
  end;
  //----

  for i := 0 to ModuloBD.qSS_Query.FieldCount - 1 do begin
    grilla.Cells[i,0]:=uppercase(copy(Query.Fields[i].FieldName,1,1))+lowercase(copy(Query.Fields[i].FieldName,2,length(Query.Fields[i].FieldName)));
  //  grilla.AlignCol[i]:=alLeft;
  end;

  for i:=0 to high(cols_derecha) do begin
//    grilla.AlignCol[cols_derecha[i]]:=alRight;
//    grilla.AlignCell[cols_derecha[i],0]:=alRight;
  end;

  agregar:=false;
  j:=1;
  While not ModuloBD.qSS_Query.eof do begin
    for i:=0 to ModuloBD.qSS_Query.FieldCount-1 do begin
      grilla.Cells[i,j]:=ModuloBD.qSS_Query.Fields[i].asstring;
  //    grilla.CellFont[i,j].Style:=[];
    end;
    query.Next;
    if agregar then
      grilla.RowCount:=grilla.RowCount+1;
    j:=j+1;
    agregar:=true;
  end;
end;


procedure TFrmProductoModificador.bt_cancelaClick(Sender: TObject);
begin
    Close;
end;

procedure TFrmProductoModificador.cbx_productoClick(Sender: TObject);
var
    s:string;
begin
    if cbx_producto.Text <> '' then begin
        s:='select pm.id_modificador as ''CODIGO'', m.nombre as ''NOMBRE'', m.tiempo_preparacion as ''TIEMPO PREPARACION'' '
             +'from producto_modificador pm, modificador m where pm.id_producto='+IntToStr(cbx_producto.KeyValue)
             +' and pm.id_modificador=m.id_modificador';
        PQueryADO(ModuloBD.qSS_QProdMod,s,'o','');
        LlenaGrilla(Stg_ProdMod,ModuloBD.qSS_QProdMod,[79,251,132],[]);
    end;
end;

procedure TFrmProductoModificador.Stg_ProdModClick(Sender: TObject);
begin
    if Stg_ProdMod.Cells[0,Stg_ProdMod.Row] <> '' then
        Txt_IdModificador.Text:=Stg_ProdMod.Cells[0,Stg_ProdMod.Row];

end;

procedure TFrmProductoModificador.bt_eliminaClick(Sender: TObject);
var
    s:string;
begin
    if Txt_IdModificador.Text <> '' then begin
        s:='delete from producto_modificador where id_modificador='+Txt_IdModificador.Text
            +' and id_producto='+IntToStr(cbx_producto.KeyValue);
        PQueryADO(ModuloBD.qSS_QProdMod,s,'e','');

        s:='select pm.id_modificador as ''CODIGO'', m.nombre as ''NOMBRE'', m.tiempo_preparacion as ''TIEMPO PREPARACION'' '
             +'from producto_modificador pm, modificador m where pm.id_producto='+IntToStr(cbx_producto.KeyValue)
             +' and pm.id_modificador=m.id_modificador';
        PQueryADO(ModuloBD.qSS_QProdMod,s,'o','');
        LlenaGrilla(Stg_ProdMod,ModuloBD.qSS_QProdMod,[79,251,132],[]);
    end;
end;

procedure TFrmProductoModificador.bt_asociaClick(Sender: TObject);
Var
    s:string;
begin
    if cbx_producto.Text = '' then begin
        ShowMessage('Debe seleccionar previamente el PRODUCTO. Para asociar modificadores.');
        Exit;
    end;

    if cbx_modificador.Text <> '' then begin
        s:='select count(id_modificador) as cuantos '
              +'from producto_modificador where id_modificador='+IntToStr(cbx_modificador.KeyValue)
              +' and id_producto='+IntToStr(cbx_producto.KeyValue);
        PQueryADO(ModuloBD.qSS_QProdMod,s,'o','');
        if ModuloBD.qSS_QProdMod.FieldByName('cuantos').AsInteger > 0 then begin
            ShowMessage('Este modificador ya fue asociado al producto');
            Exit;
        end
        else begin
             s:='insert into producto_modificador (id_modificador, id_producto) '
                  +'values ('
                  +IntToStr(cbx_modificador.KeyValue)+','
                  +IntToStr(cbx_producto.KeyValue)+')';
             PQueryADO(ModuloBD.qSS_QProdMod,s,'e','');

             s:='select pm.id_modificador as ''CODIGO'', m.nombre as ''NOMBRE'', m.tiempo_preparacion as ''TIEMPO PREPARACION'' '
                 +'from producto_modificador pm, modificador m where pm.id_producto='+IntToStr(cbx_producto.KeyValue)
                 +' and pm.id_modificador=m.id_modificador';
             PQueryADO(ModuloBD.qSS_QProdMod,s,'o','');
             LlenaGrilla(Stg_ProdMod,ModuloBD.qSS_QProdMod,[79,251,132],[]);
        end;
    end;
end;

end.
