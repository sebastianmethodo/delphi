unit UEditarProduccion;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Grids, Aligrid, Db, DBTables,Shared,ufrmutilitarios;

type
  TfrmEditarProduccion = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    txt5: TEdit;
    txt1: TEdit;
    txt2: TEdit;
    txt4: TEdit;
    txt0: TEdit;
    txtCantidad: TEdit;
    btnCancelar: TBitBtn;
    btnGrabar: TBitBtn;
    lblUnidad: TLabel;
    txtIDUnidad: TEdit;
    grpArticulos: TGroupBox;
    GA: TStringAlignGrid;
    BtnSalir: TBitBtn;
    GTemp: TStringAlignGrid;
    Q1: TQuery;
    QConversion: TQuery;
    QPrecio: TQuery;
    GNum: TStringAlignGrid;
    Q2: TQuery;
    Q3: TQuery;
    procedure btnCancelarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure txtCantidadKeyPress(Sender: TObject; var Key: Char);
    procedure btnGrabarClick(Sender: TObject);
    procedure txtCantidadExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure LlenaGrid(grilla:TStringAlignGrid; Query:TQuery;  medidas:array of integer; cols_derecha: array of integer);
    procedure AgregaAStockBodegaXbodega(articulo:string;cantidad:real;bod:string);  // usar cantidad en unidades de inventario
    function PPP(id_articulo : integer; enstock : real; preciounit : real; cant : real):real;
  end;

var
  frmEditarProduccion: TfrmEditarProduccion;
  cantidadAntigua:real;

implementation

uses DmBD, UProduccionArticulos, Unit1;

{$R *.DFM}
//***************************************************************************************************************//
procedure TfrmEditarProduccion.LlenaGrid(grilla:TStringAlignGrid; Query:TQuery;  medidas:array of integer; cols_derecha: array of integer);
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
    grilla.CellFont[i,0].Style:=[fsBold];
  end;
  for i:=0 to high(medidas) do begin
    grilla.ColWidths[i]:=medidas[i];
  end;
  //----

  for i := 0 to Query.FieldCount - 1 do begin
    grilla.Cells[i,0]:=uppercase(copy(Query.Fields[i].FieldName,1,1))+lowercase(copy(Query.Fields[i].FieldName,2,length(Query.Fields[i].FieldName)));
    grilla.AlignCol[i]:=alLeft;
  end;

  for i:=0 to high(cols_derecha) do begin
    grilla.AlignCol[cols_derecha[i]]:=alRight;
    grilla.AlignCell[cols_derecha[i],0]:=alRight;
  end;

  agregar:=false;
  j:=1;
  While not Query.eof do begin
    for i:=0 to query.FieldCount-1 do begin
      grilla.Cells[i,j]:=query.Fields[i].asstring;
      grilla.CellFont[i,j].Style:=[];
    end;
    query.Next;
    if agregar then
      grilla.RowCount:=grilla.RowCount+1;
    j:=j+1;
    agregar:=true;
  end;

end;
//***************************************************************************************************************//
procedure TfrmEditarProduccion.btnCancelarClick(Sender: TObject);
begin
  Close;
end;
//***************************************************************************************************************//
procedure TfrmEditarProduccion.FormActivate(Sender: TObject);
begin
  cantidadAntigua:=strtofloat(txtcantidad.text);
  txtCantidad.SetFocus;
end;
//***************************************************************************************************************//
procedure TfrmEditarProduccion.txtCantidadKeyPress(Sender: TObject;
  var Key: Char);
var
 i:integer;
 s:string;
begin
  if not(ord(key)in[48..57,8]) and (key<>'.') then
    key:=chr(0);
end;
//***************************************************************************************************************//
Procedure TfrmEditarProduccion.AgregaAStockBodegaXbodega(articulo:string;cantidad:real;bod:string);  // usar cantidad en unidades de inventario
var bodega,nombre,unidad:string;
begin
  PQuery(ModuloBD.qvacia,'SELECT id_bodega,nombre FROM articulo WHERE id_articulo="'+articulo+ '"','o','Agregando al Stock (shared)');
  bodega:=bod;
  nombre:=ModuloBD.qvacia.fieldbyname('nombre').asstring;

  PQuery(ModuloBD.qvacia,' SELECT nombre FROM unidad u,conversion_unid c '
                       + ' WHERE c.ID_UNID_INVENTARIO = u.id_unidad AND c.id_articulo ="'+articulo+'"','o','Agregando al Stock (shared)');
  If ModuloBD.qvacia.eof then
    unidad:='Sin Unidad'
  else
    unidad:=ModuloBD.qvacia.fieldbyname('nombre').asString;


  PQuery(ModuloBD.qvacia,'SELECT * FROM stock_bodega WHERE id_articulo="'+articulo+ '" AND id_bodega="'+bodega+'"','o','Agregando al Stock (shared)');
  If ModuloBD.qvacia.eof then
    PQuery(ModuloBD.qvacia,'INSERT INTO stock_bodega (ID_BODEGA,ID_ARTICULO,CANTIDAD,UNID,NOMBRE) VALUES ('
                 + '"'+bodega+'",'
                 + '"'+articulo+'",'
                 + '"'+Format('%12.2f',[cantidad])+'",'
                 + '"'+unidad+'",'
                 + '"'+nombre+'")','e','Agregando al Stock (shared)')
  else
    PQuery(ModuloBD.qvacia,'UPDATE stock_bodega SET cantidad = cantidad + "'+ Format('%12.2f',[cantidad]) + '" '
                        + ' WHERE id_articulo="'+articulo+ '" AND id_bodega="'+bodega+'"','e','Agregando al Stock (shared)')


end;
//***************************************************************************************************************//
function TfrmEditarProduccion.PPP(id_articulo : integer; enstock : real; preciounit : real; cant : real):real;
var
  Q1,Q2,P1,P2,PT:real;
  sql:string;
begin
  //*****************************************************************//
  //FUNCION QUE CALCULA EL PRECIO PROMEDIO PONDERADO DE UN ARTICULO  //
  //*****************************************************************//
  //                  PT  = (Q1 * P1) + (Q2 * P2)                    //
  //                  PPP = PT / (Q1+Q2)                             //
  // ** Q1 = DETMOVART --> campo enStock    --> buscar el penúltimo  //
  // ** P1 = DETMOVART --> campo costoUnit --> buscar el penúltimo  //
  // ** Q2 = DETMOVART --> campo cantidad   --> buscar el último     //
  // ** P2 = DETMOVART --> campo precioUnit --> buscar el último     //
  //*****************************************************************//

  //****************** Q1,P1,Q2,P2
  sql:='SELECT enstock,costounit FROM detmovart WHERE id_articulo="'+IntToStr(id_articulo)+'"'
     +' ORDER BY id_mov, id_detmovart DESC limit 1';

  PQuery(ModuloBd.QVacia,sql,'o','Consulta detmovart');

  if (ModuloBd.QVacia.RecordCount=1) then
  begin
    Q2:=cant;
    P2:=precioUnit;
    Q1:=ModuloBd.QVacia.FieldByName('enstock').AsFloat;
    P1:=ModuloBd.QVacia.FieldByName('costounit').AsFloat;
  end
  else if (ModuloBd.QVacia.RecordCount=0) then
  begin
    result:=0;
    Exit;
  end;

  PT:=((Q1 * P1) + (Q2 * P2));
  if (Q1+Q2) = 0 then
    result:=P1
  Else
    result:=((PT) / (Q1+Q2));
  
end;
//********************************************************************************************//
procedure TfrmEditarProduccion.btnGrabarClick(Sender: TObject);
var
  i:integer;
  j:integer;
  sql,s:string;
  CantidadQueFalta,r:Real;
  maximo:integer;
  descr,aux5,aux6, articulos_producidos, id_operador:string;
  aux2,aux3:real;
  id_articulo:integer;
  conversion:real;
  cantidad:real;
  precio, costo_receta:real;
  cantUsuario:real;
  id_articuloProduccion,code,sw:integer;
  precioPonderado,preciounit,enstock,costounit:real;
  xq2,xq1,xp1,xp2,xpt:real;
  id_detmovart,id_movi,Id_Mov,id_tipo,Numero_mov,Articulo,Precio_Unit:string;
  k:integer;
  costou,debe,haber,Stock_ant,Costo_Unit,Total,Cantidad_a_rebajar:real;
  TSaldoartAnt,TsaldoArt,invxcompra,Cantidad_antigua:real;
  UltimoSaldoDetmovart,Cantidad_nueva,Saldo_en_bodega,Stock_total:real;
  Movimiento,Movimto:integer;
  Id_bodega_origen,Id_bodega_destino,Costo_unit_ant,id_subreceta:string;
  Id_bodega,Centro_Ingreso,B_origen,B_destino,Id_art_producido,Id_Produccion:string;
  suma_rebaje,Cantidad_subreceta1:real;
  sqlOK: boolean;
  Id_MovEditado:integer;
begin

  sqlOK:=true;  //alejandra commit
  PQuery(Q1,'begin','e','transac produccion');        //---------alejandra     commit

  //PROCESO DE VALIDACION
  //---------------------
  if txtCantidad.Text='' then
  begin
    Application.MessageBox('¡Ingrese la cantidad!','Error',MB_ICONERROR);
    txtCantidad.SetFocus;
    Exit;
  end;
  val(txtCantidad.Text,r,code);
  if code<>0 then
  begin
    Application.MessageBox('¡Ingrese un número válido!','Error',MB_ICONERROR);
    txtCantidad.Text:='';
    txtCantidad.SetFocus;
    Exit;
  end;
  //---------------------

  //Proceso rediseñado by Alex 05/06/2008

  s:='select * from detmovart where borigen="PRODUCCION" and id_mov="'+txt0.Text+'"'
    +'and id_articulo="'+txt1.Text+'" and id_tipo='+IntToStr(TMA_PRODUCCION);
  PQuery(Q1,s,'o','Consulta articulos con rebaje produccion de la receta actual');
  Cantidad_antigua:=Q1.FieldbyName('Cant').asfloat;
  Cantidad_nueva:=StrToFloat(txtCantidad.text);
  Cantidad_nueva:=Cantidad_nueva - Cantidad_antigua;
  if Cantidad_nueva < 0 then
     Movimiento:=-1
  else
     Movimiento:=1;

  Id_Mov:=Q1.FieldbyName('Id_mov').asstring;
  id_tipo:=Q1.FieldbyName('Id_tipo').asstring;
  Numero_mov:=Id_mov;
  Articulo:=txt1.text;
  Id_Articulo:=StrToInt(Articulo);
  Precio_Unit:=Q1.FieldbyName('PrecioUnit').asstring;
  Saldo_en_bodega:=FnSaldoArtBod(Id_Articulo,Q1.FieldbyName('Id_bodega').asinteger) + Cantidad_nueva;
  Stock_total:=FnSaldoArt(Id_Articulo) + Cantidad_nueva;
  Id_bodega_origen:=Q1.FieldbyName('Id_BodOrigen').asstring;
  Id_bodega_destino:=Q1.FieldbyName('Id_BodDestino').asstring;
  if Movimiento > 0 then begin
    debe:=Cantidad_nueva;
    haber:=0;
  end
  else begin
    Cantidad_nueva:=Cantidad_nueva * -1;
    debe:=0;
    haber:=Cantidad_nueva;
  end;
  Costo_unit_ant:=Q1.FieldbyName('CostoUnitAnt').asstring;
  Stock_ant:=FnSaldoArt(Id_Articulo);
  Id_bodega:=Q1.FieldbyName('Id_bodega').asstring;
  Costo_Unit:=Q1.FieldbyName('CostoUnit').asfloat;
  Centro_Ingreso:=Q1.FieldbyName('id_centroingreso').asstring;
  B_origen:='EDIC.PRODUCCION';
  B_destino:=Q1.FieldbyName('BDestino').asstring;
  //Id_art_producido:=Q1.FieldbyName('id_art_producido').asstring;
  Total:=Costo_Unit * Cantidad_nueva;

  //Actualizo tabla detalle_produccion
  s:='select id_produccion from produccion where id_mov = '+Id_Mov;
  PQuery(Q1,s,'o','Buscando Id_Produccion');

  Id_Produccion:=Q1.FieldbyName('id_produccion').asstring;
  s:='update detalle_produccion set cantidad = '+txtCantidad.text //Format('%12.5f',[Cantidad_nueva])
    +' where id_articulo = '+Articulo+' and id_produccion = '+Id_Produccion;
  if (sqlOK)then
        sqlOK:= PQuery(Q1,s,'e','Actualizando tabla Detalle_produccion')
  else
    begin
        PQuery(Q1,'rollback','e','Actualizando tabla Detalle_produccion');
        FrmEditarProduccion.Close;
        showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
        exit;
    end;
  //-------Fin Detalle_Produccion


  //MovArt
  ShortDateFormat:='YYYY-MM-DD';
  s:='insert into movart (tipo,fecha,descripcion,borigen,bdestino) values ('
      +'45,' //Edicion de una Produccion
      +'"'+DateToStr(date)+'",'
      +'"EDITA PRODUCCION ART.ELABORADOS",'
      +'"'+B_destino+'",'
      +'"'+B_destino+'")';
  if (sqlOK) then                                                         //alejandra commit
        sqlOK:=Pquery(Modulobd.qvacia,s,'e','Generando Movimiento en MovArt')
  else
       begin
           PQuery(Q1,'rollback','e','Edita producciones');
           FrmEditarProduccion.Close;
           showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
           exit;
       end;

  s:='select last_insert_id() as ultimo';
  Pquery(Modulobd.qvacia,s,'o','Generando Movimiento en MovArt');
  Id_MovEditado:=Modulobd.qvacia.fieldbyname('ultimo').asinteger;
  //------------------------------------------------

  //Inserto en la DetMovArt el movimiento inverso, para contrarestar el articulo producido
  s:='insert into detmovart'
   + ' (ID_mov,id_tipo,nmov,ID_articulo,PrecioUnit,Cant,enStock,ID_bodOrigen,'
   + ' ID_bodDestino,Mov,saldo,debe,haber,Total,CostoUnitAnt,StockAnt,id_bodega,'
   + ' costounit,id_centroingreso,borigen,bdestino)'
   + ' values ('
   + IntToStr(Id_MovEditado) + ','
   + '45,' //Edición de produccion
   + Numero_mov + ','
   + Articulo + ','
   + Precio_unit + ','
   + Format('%12.5f',[Cantidad_nueva]) + ','
   + Format('%12.5f',[Stock_total]) + ','
   + Id_bodega_origen + ','
   + Id_bodega_destino + ','
   + IntToStr(Movimiento) + ','
   + Format('%12.5f',[Saldo_en_bodega]) + ','
   + Format('%12.5f',[debe]) + ','
   + Format('%12.5f',[haber]) + ','
   + Format('%12.5f',[Total]) + ','
   + Costo_unit_ant + ','
   + Format('%12.5f',[Stock_ant]) + ','
   + Id_bodega + ','
   + Format('%12.5f',[Costo_unit]) + ','
   + Centro_ingreso + ',"'
   + B_origen + '","'
   + B_destino + '")';
   //+ Id_Art_producido + '")';
   if (sqlOK)then
        sqlOK:= PQuery(Q1,s,'e','Insertando en DetMovArt - Edicion de Producción')
   else
     begin
        PQuery(Q1,'rollback','e','Insertando en DetMovArt - Edicion de Producción');
        FrmEditarProduccion.Close;
        showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
        exit;
    end;

  //Actualizo bodega para el Articulo Producido
  if Movimiento > 0 then
     AgregaAStockBodegaXbodega(Articulo,Cantidad_nueva, Id_bodega)
  else
     AgregaAStockBodegaXbodega(Articulo,Cantidad_nueva*-1, Id_bodega);

  //GUARDAR CANT, ID_ARTICULO Y PPP REBAJADOS
  //-----------------------------------------
  sql:='select * from detmovart where borigen="REBJ.PRODUCCION" and id_mov="'+txt0.Text+'"'
      +'and id_art_producido="'+txt1.Text+'" and id_tipo='+IntToStr(TMA_PRODUCCION);
  PQuery(Q1,sql,'o','Consulta articulos con rebaje produccion de la receta actual');
  LlenaGrid(GTemp, Q1, [],[]);
  //-----------------------------------------

  //1º Caso: Edito la Producción por menos Cantidad
  if Movimiento < 0 then begin
     for i:=1 to Gtemp.Rowcount-1 do begin
        Articulo:=Gtemp.Cells[4,i];
        Id_Articulo:=StrToInt(Articulo);
        Precio_unit:=Gtemp.Cells[5,i];
        Costo_unit:=StrToFloat(Gtemp.Cells[18,i]);
        //Calculo el rebaje x articulo
        s:='select a.cantidad, b.recetaxinv '
          +'from receta_ingrediente a, '
          +'conversion_unid b '
          +'where a.id_receta = '+ txt4.Text +' and a.id_articulo = '
          + Articulo +' and a.id_articulo = b.id_articulo';
        PQuery(Q1,s,'o','Sacando cantidad de rebaje de  receta');
        if not Q1.Eof then begin
            Cantidad_a_rebajar:=Q1.FieldbyName('cantidad').asfloat * Cantidad_nueva;
            Cantidad_a_rebajar:=Cantidad_a_rebajar / Q1.FieldbyName('recetaxinv').asfloat;
        end
        else begin //El articulo no tiene recetas asociadas. revisar si tiene subrecetas
            s:='select cantidad,id_subreceta from receta_ingrediente where id_receta = '
              + txt4.Text + ' and id_subreceta is not null';
            PQuery(Q1,s,'o','Sacando cantidad de rebaje de receta');
            suma_rebaje:=0;
            While not Q1.Eof do begin
                Cantidad_subreceta1:=Q1.FieldbyName('cantidad').asfloat;
                id_subreceta:=Q1.FieldbyName('id_subreceta').asstring;
                s:='select a.cantidad, b.recetaxinv '
                  +'from subreceta_ingrediente a, '
                  +'conversion_unid b '
                  +'where a.id_subreceta = '+id_subreceta
                  +' and a.id_articulo = '+Articulo+' and a.id_articulo = b.id_articulo';
                PQuery(Q2,s,'o','Sacando cantidad de rebaje de subreceta');
                if not Q2.Eof then begin
                    Cantidad_a_rebajar:=Cantidad_subreceta1 * Q2.FieldbyName('cantidad').asfloat;
                    Cantidad_a_rebajar:=Cantidad_a_rebajar / Q2.FieldbyName('recetaxinv').asfloat;
                    suma_rebaje:=suma_rebaje + Cantidad_a_rebajar;
                end;
                Q1.Next;
            end;
            Cantidad_a_rebajar:=suma_rebaje * Cantidad_nueva;
        end;
        //----------------------------
        Stock_total:=FnSaldoArt(Id_Articulo) + Cantidad_a_rebajar;
        Saldo_en_bodega:=FnSaldoArtBod(Id_Articulo,StrToInt(Id_bodega)) + Cantidad_a_rebajar;
        Movimto:=1;
        debe:=Cantidad_a_rebajar;
        haber:=0;
        Total:=Costo_Unit * Cantidad_a_rebajar;
        Stock_total:=FnSaldoArt(Id_Articulo) + Cantidad_a_rebajar;
        Costo_unit_ant:=Gtemp.Cells[15,i];
        Stock_ant:=FnSaldoArt(Id_Articulo);
        Centro_Ingreso:=Gtemp.Cells[19,i];
        B_origen:='EDIC.PRODUCCION';
        B_destino:=Gtemp.Cells[21,i];
        Id_art_producido:=Gtemp.Cells[22,i];

        //Actualizo tabla detalle_produccion
        s:='update detalle_produccion set cantidad = '+Format('%12.5f',[Cantidad_a_rebajar])
          +' where id_articulo = '+Articulo+' and id_produccion = '+Id_Produccion;
        if (sqlOK)then
            sqlOK:= PQuery(Q1,s,'e','Actualizando tabla Detalle_produccion')
        else
        begin
            PQuery(Q1,'rollback','e','Actualizando tabla Detalle_produccion');
            FrmEditarProduccion.Close;
            showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
            exit;
        end;
        //-------Fin Detalle_Produccion

        //Inserto en la DetMovArt el movimiento inverso, para contrarestar
        //los ingredientes de la receta del Art.Producido
        s:='insert into detmovart'
         + ' (ID_mov,id_tipo,nmov,ID_articulo,PrecioUnit,Cant,enStock,ID_bodOrigen,'
         + ' ID_bodDestino,Mov,saldo,debe,haber,Total,CostoUnitAnt,StockAnt,id_bodega,'
         + ' costounit,id_centroingreso,borigen,bdestino,id_art_producido)'
         + ' values ('
         + IntToStr(Id_MovEditado) + ','
         + '45,' //Edicion de una produccion
         + Numero_mov + ','
         + Articulo + ','
         + Precio_unit + ','
         + Format('%12.5f',[Cantidad_a_rebajar]) + ','
         + Format('%12.5f',[Stock_total]) + ','
         + Id_bodega_origen + ','
         + Id_bodega_destino + ','
         + IntToStr(Movimto) + ','
         + Format('%12.5f',[Saldo_en_bodega]) + ','
         + Format('%12.5f',[debe]) + ','
         + Format('%12.5f',[haber]) + ','
         + Format('%12.5f',[Total]) + ','
         + Costo_unit_ant + ','
         + Format('%12.5f',[Stock_ant]) + ','
         + Id_bodega + ','
         + Format('%12.5f',[Costo_unit]) + ','
         + Centro_ingreso + ',"'
         + B_origen + '","'
         + B_destino + '","'
         + Id_Art_producido + '")';
        if (sqlOK) then
            sqlOK:=PQuery(Q1,s,'e','Insertando en DetMovArt - Edicion de Producción')
        else
        begin
            PQuery(Q1,'rollback','e','Insertando en DetMovArt - Edicion de Producción');
            FrmEditarProduccion.Close;
            showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
            exit;
        end;

        //Actualizamos Stock_Bodega
        AgregaAStockBodegaXbodega(Articulo,Cantidad_a_rebajar, Id_bodega);
     end;
     //sqlOK:=false;
     if (sqlOK) then
        sqlOK:=PQuery(Q1,'commit','e','Insertando en DetMovArt - Edicion de Producción')
     else
        begin
            PQuery(Q1,'rollback','e','Insertando en DetMovArt - Edicion de Producción');
            FrmEditarProduccion.Close;
            showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
            exit;
        end;     
  end
  else begin //2º Caso: Edito la Producción por más Cantidad
     for i:=1 to Gtemp.Rowcount-1 do begin
        Articulo:=Gtemp.Cells[4,i];
        Id_Articulo:=StrToInt(Articulo);
        Precio_unit:=Gtemp.Cells[5,i];
        Costo_unit:=StrToFloat(Gtemp.Cells[18,i]);
        //Calculo el rebaje x articulo
        s:='select a.cantidad, b.recetaxinv '
          +'from receta_ingrediente a, '
          +'conversion_unid b '
          +'where a.id_receta = '+ txt4.Text +' and a.id_articulo = '
          + Articulo +' and a.id_articulo = b.id_articulo';
        PQuery(Q1,s,'o','Sacando cantidad de rebaje de  receta');
        if not Q1.Eof then begin
            Cantidad_a_rebajar:=Q1.FieldbyName('cantidad').asfloat * Cantidad_nueva;
            Cantidad_a_rebajar:=Cantidad_a_rebajar / Q1.FieldbyName('recetaxinv').asfloat;
        end
        else begin //El articulo no tiene recetas asociadas. revisar si tiene subrecetas
            s:='select cantidad,id_subreceta from receta_ingrediente where id_receta = '
              + txt4.Text + ' and id_subreceta is not null';
            PQuery(Q1,s,'o','Sacando cantidad de rebaje de receta');
            suma_rebaje:=0;
            While not Q1.Eof do begin
                Cantidad_subreceta1:=Q1.FieldbyName('cantidad').asfloat;
                id_subreceta:=Q1.FieldbyName('id_subreceta').asstring;
                s:='select a.cantidad, b.recetaxinv '
                  +'from subreceta_ingrediente a, '
                  +'conversion_unid b '
                  +'where a.id_subreceta = '+id_subreceta
                  +' and a.id_articulo = '+Articulo+' and a.id_articulo = b.id_articulo';
                PQuery(Q2,s,'o','Sacando cantidad de rebaje de subreceta');
                if not Q2.Eof then begin
                    Cantidad_a_rebajar:=Cantidad_subreceta1 * Q2.FieldbyName('cantidad').asfloat;
                    Cantidad_a_rebajar:=Cantidad_a_rebajar / Q2.FieldbyName('recetaxinv').asfloat;
                    suma_rebaje:=suma_rebaje + Cantidad_a_rebajar;
                end;
                Q1.Next;
            end;
            Cantidad_a_rebajar:=suma_rebaje * Cantidad_nueva * -1;
        end;
        //----------------------------
        Stock_total:=FnSaldoArt(Id_Articulo) + Cantidad_a_rebajar;
        Saldo_en_bodega:=FnSaldoArtBod(Id_Articulo,StrToInt(Id_bodega)) + Cantidad_a_rebajar;
        Movimto:=-1;
        debe:=Cantidad_a_rebajar;
        haber:=0;
        Total:=Costo_Unit * Cantidad_a_rebajar;
        Stock_total:=FnSaldoArt(Id_Articulo) + Cantidad_a_rebajar;
        Costo_unit_ant:=Gtemp.Cells[15,i];
        Stock_ant:=FnSaldoArt(Id_Articulo);
        Centro_Ingreso:=Gtemp.Cells[19,i];
        B_origen:='EDIC.PRODUCCION';
        B_destino:=Gtemp.Cells[21,i];
        Id_art_producido:=Gtemp.Cells[22,i];

        //Actualizo tabla detalle_produccion
        s:='update detalle_produccion set cantidad = '+Format('%12.5f',[Cantidad_a_rebajar])
          +' where id_articulo = '+Articulo+' and id_produccion = '+Id_Produccion;
        if (sqlOK) then
            sqlOK:= PQuery(Q1,s,'e','Actualizando tabla Detalle_produccion')  //commit alejandra
        else
        begin
            PQuery(Q1,'rollback','e','Insertando en DetMovArt - Edicion de Producción');
            FrmEditarProduccion.Close;
            showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
            exit;
        end;
        //-------Fin Detalle_Produccion

        //Inserto en la DetMovArt el movimiento inverso, para contrarestar
        //los ingredientes de la receta del Art.Producido
        s:='insert into detmovart'
         + ' (ID_mov,id_tipo,nmov,ID_articulo,PrecioUnit,Cant,enStock,ID_bodOrigen,'
         + ' ID_bodDestino,Mov,saldo,debe,haber,Total,CostoUnitAnt,StockAnt,id_bodega,'
         + ' costounit,id_centroingreso,borigen,bdestino,id_art_producido)'
         + ' values ('
         + IntToStr(Id_MovEditado) + ','
         + '45,'  //Edicion de una produccion
         + Numero_mov + ','
         + Articulo + ','
         + Precio_unit + ','
         + Format('%12.5f',[Cantidad_a_rebajar]) + ','
         + Format('%12.5f',[Stock_total]) + ','
         + Id_bodega_origen + ','
         + Id_bodega_destino + ','
         + IntToStr(Movimto) + ','
         + Format('%12.5f',[Saldo_en_bodega]) + ','
         + Format('%12.5f',[debe]) + ','
         + Format('%12.5f',[haber]) + ','
         + Format('%12.5f',[Total]) + ','
         + Costo_unit_ant + ','
         + Format('%12.5f',[Stock_ant]) + ','
         + Id_bodega + ','
         + Format('%12.5f',[Costo_unit]) + ','
         + Centro_ingreso + ',"'
         + B_origen + '","'
         + B_destino + '","'
         + Id_Art_producido + '")';
        if (sqlOK) then
           sqlOK:= PQuery(Q1,s,'e','Insertando en DetMovArt - Edicion de Producción')
        else
        begin
            PQuery(Q1,'rollback','e','Insertando en DetMovArt - Edicion de Producción');
            FrmEditarProduccion.Close;
            showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
            exit;
        end;

        //Actualizamos Stock_Bodega
        AgregaAStockBodegaXbodega(Articulo,Cantidad_a_rebajar, Id_bodega);
     end;

     if (sqlOK) then
        sqlOK:=PQuery(Q1,'commit','e','Insertando en DetMovArt - Edicion de Producción')
     else
        begin
            PQuery(Q1,'rollback','e','Insertando en DetMovArt - Edicion de Producción');
            FrmEditarProduccion.Close;
            showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
            exit;
        end;
  end;


  //ACTUALIZAR GRILLA DE ARTICULOS
  //----------------------------------------------
  {frmMProduccionArticulos.Q1.Active:=False;
  frmMProduccionArticulos.Q1.Active:=True;
  frmMProduccionArticulos.Q1.Active:=False;
  frmMProduccionArticulos.Q1.Active:=True;
  frmMProduccionArticulos.LlenaGrid(frmMProduccionArticulos.G, frmMProduccionArticulos.Q1, [50,50,200,70,-1,70,60,200],[]);}
  frmMProduccionArticulos.Q1.Close;
  frmMProduccionArticulos.Q1.SQL.Clear;
  frmMProduccionArticulos.Q1.SQL.Add('select P.id_mov, DP.id_articulo, A.nombre, DP.cantidad, CU.id_unid_inventario,'
      +' U.nombre, DP.id_receta, R.nombre as Nombre_Receta'
      +' from produccion P,'
      +' detalle_produccion DP,'
      +' articulo A,'
      +' conversion_unid CU,'
      +' unidad U,'
      +' receta R'
      +' where P.id_produccion = DP.id_produccion and DP.movimiento = 1 and DP.id_articulo = A.id_articulo'
      +' and DP.id_articulo = CU.id_articulo and CU.id_unid_inventario = U.id_unidad and DP.id_receta = R.id_receta'
      +' order by P.id_produccion desc');
  frmMProduccionArticulos.Q1.Open;
  FrmMProduccionArticulos.ValoresGrilla;


  frmMProduccionArticulos.G.Cells[0,0]:='ID_MOV';
  frmMProduccionArticulos.G.Cells[1,0]:='ID_ART.';
  frmMProduccionArticulos.G.Cells[2,0]:='NOMBRE ARTICULO';
  frmMProduccionArticulos.G.Cells[3,0]:='CANT.PROD.';
  frmMProduccionArticulos.G.Cells[4,0]:='ID_UNIDAD';
  frmMProduccionArticulos.G.Cells[5,0]:='UNIDAD';
  frmMProduccionArticulos.G.Cells[6,0]:='ID_REC.';
  frmMProduccionArticulos.G.Cells[7,0]:='NOMBRE RECETA';
  //----------------------------------------------

  CLose;
  
end;


procedure TfrmEditarProduccion.txtCantidadExit(Sender: TObject);
begin
    If (trim(txtCantidad.text) = '') then begin
       ShowMessage('Favor ingrese un valor en la Cantidad a Editar');
       txtCantidad.SetFocus;
       Exit;
    end;

    if (trim(txtCantidad.text) ='0') then begin
        Showmessage('No se pueden Editar las Producciones en 0');
        txtCantidad.SetFocus;
        Exit;
    end;
end;

end.
