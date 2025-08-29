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
  CostoPP,En_stock,NuevoCPP,StockRecalculado,Total,precio_unit,cpp_anterior,Cant_anterior,CPPElab:real;
  PrecioUnit,cantidad_eliminada,CostoArtant,CostoArt,SaldoAnt,Saldo_en_bodega,TotalSaldoAnt:real;
  CPPIngrediente,CantIngrediente,CantIngredienteAnterior:real;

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
  sql,s,IdSubRec,squery,IdDetMovArt:string;
  CantidadQueFalta,r:Real;
  maximo:integer;
  bod_origen,id_operador,bod_destino:string;
  id_articulo,bodega_origen,bodega_destino,id_centro_ingreso:integer;
  conversion:real;
  cantidad:real;
  precio,costo_receta,CostoSubReceta,CantSubRec:real;
  cantUsuario:real;
  id_articuloProduccion,code,sw:integer;
  Movimiento:integer;
  Id_bodega,Centro_Ingreso,B_origen,B_destino,Id_art_producido,Id_Produccion:string;
  suma_rebaje,Cantidad_subreceta1,Cantidad_nueva:real;
  sqlOK,TieneRendimiento: boolean;
  Id_MovEditado,Id_MovOriginal,Id_ArtElaborado,IdArtIngrediente:integer;
begin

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

  Id_MovOriginal:=StrToInt(txt0.Text);
  Id_ArtElaborado:=StrToInt(txt1.Text);

  //Busco IdProduccion
  s:='select id_produccion from produccion where id_mov = '+IntToStr(Id_MovOriginal);
  PQuery(Q1,s,'o','Buscando Id_Produccion');
  Id_Produccion:=Q1.FieldByName('id_produccion').AsString;
  TieneRendimiento:=False;

  {Reviso si tengo ajustes por rendimiento despues de la edicion
   pq habria ke eliminarlos y no considerarlos en el recalculo
   también se debe eliminar los rendimientos asociados, ya que no seria real}
  s:='select id_detmovart from detmovart where id_tipo=48 and id_articulo='+IntToStr(Id_ArtElaborado)
      +' and id_mov > '+IntToStr(Id_MovOriginal)+' and nmov = '+IntToStr(Id_MovOriginal);
  PQuery(Q1,s,'o','Buscando movimientos de rendimiento');
  While not Q1.Eof do begin
      TieneRendimiento:=True;
      IdDetMovArt:=Q1.FieldByName('id_detmovart').AsString;
      s:='update detmovart set borigen=concat("[E]-",borigen) where id_detmovart = '+IdDetMovArt;
      PQuery(Q2,s,'e','Actualizando BORIGEN en DetMovArt Rendimiento');

      Q1.Next;
  end;

  s:='delete from rendimiento where id_produccion = '+Id_Produccion;
  PQuery(Q2,s,'e','Eliminando rendimientos asociados');
  //----

  //buscamos la linea a cambiar en DetMovArt
  s:='select Cant,preciounit,costounit,id_bodorigen,id_boddestino,'
       +' id_centroingreso,borigen,bdestino,id_bodega from detmovart '
       +' where borigen="PRODUCCION" and id_articulo = '+IntToStr( Id_ArtElaborado)
       +' and id_mov = '+InttoStr(Id_MovOriginal)+' and id_tipo='+IntToStr(TMA_PRODUCCION);
  PQuery(Q1,s,'o','Consulta articulos con rebaje produccion de la receta actual');
  precio_unit:=Q1.fieldbyname('preciounit').asfloat;
  Cant_anterior:=Q1.fieldbyname('cant').asfloat;
  cpp_anterior:=Q1.fieldbyname('costounit').asfloat;
  bodega_origen:=Q1.fieldbyname('id_bodorigen').asinteger;
  bodega_destino:=Q1.fieldbyname('id_boddestino').asinteger;
  id_centro_ingreso:=Q1.fieldbyname('id_centroingreso').asinteger;
  bod_origen:=Q1.fieldbyname('borigen').asstring;
  bod_destino:=Q1.fieldbyname('bdestino').asstring;
  id_bodega:= Q1.fieldbyname('id_bodega').asstring;


  //Ahora puedo recalcular!!!!
  CostoPP:=RecalculaElaboradosCPP(Id_ArtElaborado,Id_MovOriginal);

  //MovArt
  ShortDateFormat:='YYYY-MM-DD';
  s:='insert into movart (tipo,fecha,descripcion,borigen,bdestino) values ('
      +'45,' //Edicion de una Produccion
      +'"'+DateToStr(date)+'",'
      +'"EDITA PRODUCCION ART.ELABORADOS",'
      +'"EDIC.PRODUCCION",'
      +'"'+bod_destino+'")';
  Pquery(Modulobd.qvacia,s,'e','Generando Movimiento en MovArt');

  s:='select last_insert_id() as ultimo';
  Pquery(Modulobd.qvacia,s,'o','Generando Movimiento en MovArt');
  Id_MovEditado:=Modulobd.qvacia.fieldbyname('ultimo').asinteger;
  //------------------------------------------------

  ActualizarCostoReceta(txt4.Text); //Funcion ke actualiza costos de la receta


  

  //CostoActual de la Receta
  s:=' select sum(r.costo) as costo'
       +' from receta_ingrediente r, articulo a'
       +' where r.id_receta=a.id_receta'
       +' and a.id_articulo="'+IntToStr(Id_ArtElaborado)+'"'
       +' and r.id_receta="'+txt4.Text+'"';
  Pquery(Modulobd.qvacia,s,'o','Costo Receta en Edic.Produccion');
  if trim(Modulobd.qvacia.FieldByName('costo').AsString)<>'' then
      costo_receta:=Modulobd.qvacia.FieldByName('costo').AsFloat;

  //Revisamos si tiene sub-receta
  s:='select id_subreceta,cantidad from receta_ingrediente where id_receta='+txt4.Text
      +' and id_subreceta is not null';
  Pquery(Modulobd.qvacia,s,'o','Busco SubRecetas');
  CostoSubReceta:=0;
  while not Modulobd.qvacia.Eof do begin
     CantSubRec:=Modulobd.qvacia.FieldByName('cantidad').AsFloat;
     IdSubRec:=Modulobd.qvacia.FieldByName('id_subreceta').AsString;

     s:='select sum(costo) as costosubreceta from subreceta_ingrediente where id_subreceta='+IdSubRec;
     PQuery(Q1,s,'o','Sumando Costo SubReceta');
     CostoSubReceta:=CostoSubReceta + (CantSubRec * Q1.FieldByName('costosubreceta').AsFloat);

     Modulobd.qvacia.Next;
  end;

  //COSTO TOTAL DEL ARTICULO ELABORADO
  costo_receta:=costo_receta + CostoSubReceta;

  Cantidad_nueva:=StrToFloat(txtCantidad.Text);
  En_Stock:=StockOculto(Id_ArtElaborado) + Cantidad_nueva;
  if TieneRendimiento then begin //Calculo el Saldo a partir de la 1º linea de Rendimientos, ya ke ese era el saldoanterior correcto
      s:='select stockant from detmovart where id_tipo=48 and id_articulo='+IntToStr(Id_ArtElaborado)
          +' and id_mov > '+IntToStr(Id_MovOriginal)+' and nmov = '+IntToStr(Id_MovOriginal)+' limit 1';
      PQuery(Q1,s,'o','Buscando movimientos de rendimiento');
      SaldoAnt:=Q1.FieldByName('stockant').AsFloat;
      Saldo_en_bodega:=(SaldoAnt - Cant_anterior) + Cantidad_nueva;
      TotalSaldoAnt:=SaldoAnt - Cant_anterior;
  end
  else begin
      Saldo_en_bodega:=(FnSaldoArtBod(Id_ArtElaborado,strtoint(id_bodega)) - Cant_anterior) + Cantidad_nueva;
      SaldoAnt:=FnSaldoArtBod(Id_ArtElaborado,strtoint(id_bodega));
      TotalSaldoAnt:=StockOculto(Id_ArtElaborado);
  end;

  s:='select impuesto2 from articulo where id_articulo= '+intToStr(id_articulo);
  PQuery(ModuloBD.qVacia3,s,'o','Buscando Imp2');
  Imp2:=(ModuloBD.qVacia3.FieldByName('impuesto2').AsFloat / 100) + 1;
  costo_receta:=costo_receta * Imp2;
  if MANTIENE_PRECIO_CPP then //Mantiene el costo de la receta, en caso que el stock sea negativo
          if TotalSaldoAnt <= 0 then  //si el stock ke trae es NEGATIVO, se mantiene el costo de la receta como CPP
              CPPElab:=costo_receta
          else
              CPPElab:=((TotalSaldoAnt * CostoPP) + (Cantidad_nueva * costo_receta)) / En_Stock
  else
          if En_Stock = 0 then  //evita division por cero. 02/06/09
              CPPElab:=costo_receta
          else
              CPPElab:=((TotalSaldoAnt * CostoPP) + (Cantidad_nueva * costo_receta)) / En_Stock;


  s:='insert into detmovart'
       + ' (ID_mov,id_tipo,nmov,ID_articulo,PrecioUnit,Cant,enStock,ID_bodOrigen,'
       + ' ID_bodDestino,Mov,saldo,debe,haber,Total,CostoUnitAnt,StockAnt,id_bodega,'
       + ' costounit,id_centroingreso,borigen,bdestino)'
       + ' values ('
       + IntToStr(Id_MovEditado) + ','
       + '45,' //Edición de produccion
       + IntToStr(Id_MovOriginal) + ','
       + IntToStr(Id_ArtElaborado) + ','
       + Format('%12.2f',[costo_receta]) + ','
       + Format('%12.2f',[Cantidad_nueva]) + ','
       + Format('%12.2f',[En_Stock]) + ','
       + IntToStr(bodega_origen) + ','
       + IntToStr(bodega_destino) + ','
       + '1,'
       + Format('%12.2f',[Saldo_en_bodega]) + ','
       + Format('%12.2f',[Cantidad_nueva]) + ','
       + '0,'
       + Format('%12.2f',[Saldo_en_bodega * CPPElab]) + ','
       + Format('%12.2f',[cpp_anterior]) + ','
       + Format('%12.2f',[SaldoAnt]) + ','
       + Id_bodega + ','
       + Format('%12.2f',[CPPElab]) + ','
       + IntToStr(id_centro_ingreso) + ',"[R]-Edita Produccion","'
       + bod_destino + '")';
   PQuery(Q1,s,'e','Insertando en DetMovArt - Edicion de Producción');

   //Actualizando Cantidad en Detalle_Produccion ---> ARTICULO ELABORADO (+)
   s:='update detalle_produccion set cantidad = '+txtCantidad.text
        +' where id_articulo = '+IntToStr(Id_ArtElaborado)+' and id_produccion = '+Id_Produccion;
   PQuery(Q1,s,'e','Actualizando tabla Detalle_produccion');

   //Actualizando en Produccion ---> ID_MOV de edicion
   s:='update produccion set id_mov='+IntToStr(Id_MovEditado)
       +' where id_produccion = '+Id_Produccion;
   PQuery(Q1,s,'e','Actualizando tabla Detalle_produccion');

   //Actualizo el precio
   s:='update articulo set precio='+Format('%12.2f',[CPPElab])
       +' where id_articulo='+IntToStr(Id_ArtElaborado);
   PQuery(Q1,s,'e','Actualiza valor del articulo');

   //Actualizar la bodega de PRODUCCION
   s:='update stock_bodega set cantidad='+n2bd(Saldo_en_bodega)
       +' where id_articulo = '+IntToStr(Id_ArtElaborado)
       +' and id_bodega = '+id_bodega;
   PQuery(Q1,s,'e','Actualizando los saldos en bodega compra');

   //Actualizo CPP_RECALCULADO y STOCK_TOTAL_OCULTO
   s:='update detmovart set cpp_recalculado = '+Format('%12.2f',[CPPElab])+','
       +' stock_total_oculto = '+Format('%12.2f',[En_Stock])
       +' where id_mov = '+IntToStr(Id_MovEditado)
       +' and id_articulo = '+IntToStr(Id_ArtElaborado);
   PQuery(Q1,s,'e','Actualizando campos ocultos de la detmovart');

   //Procesamiento de INGREDIENTES DE LA RECETA
   sql:='select * from detalle_produccion where id_produccion = '+Id_Produccion
         +' and movimiento=-1';
   PQuery(Q1,sql,'o','Consulta articulos con rebaje produccion de la receta actual');
   LlenaGrid(GTemp, Q1, [],[]);

   //showmessage('stop');
   for i:=1 to Gtemp.Rowcount-1 do begin
      IdArtIngrediente:=StrToInt(Gtemp.Cells[1,i]);
      CantIngredienteAnterior:=StrToFloat(Gtemp.Cells[2,i]);
      CantIngrediente:=(CantIngredienteAnterior / Cant_anterior) * Cantidad_nueva;

      CPPIngrediente:=RecalculaCPP(IdArtIngrediente,Id_MovOriginal); //CPP RECALCULADO --> INGREDIENTE
      En_stock:=StockOculto(IdArtIngrediente); //STOCK OCULTO

      //buscamos la linea a eliminar en DetMovArt
      s:='select preciounit,costounitant,id_bodorigen,id_boddestino,'
          +' id_centroingreso,borigen,bdestino,id_bodega from detmovart '
          +' where id_articulo = '+IntToStr(IdArtIngrediente)
          +' and id_mov = '+InttoStr(Id_MovOriginal);
     PQuery(Q2,s,'o','buscando ultimo cpp del articulo en detmovart');
     precio_unit:=Q2.fieldbyname('preciounit').asfloat;
     cpp_anterior:=Q2.fieldbyname('costounitant').asfloat;
     bodega_origen:=Q2.fieldbyname('id_bodorigen').asinteger;
     bodega_destino:=Q2.fieldbyname('id_boddestino').asinteger;
     id_centro_ingreso:=Q2.fieldbyname('id_centroingreso').asinteger;
     bod_origen:=Q2.fieldbyname('borigen').asstring;
     bod_destino:=Q2.fieldbyname('bdestino').asstring;
     id_bodega:= Q2.fieldbyname('id_bodega').asstring;

     movimiento:=-1;
     Saldo_en_bodega:=FnSaldoArtBod(IdArtIngrediente,StrToInt(id_bodega)) - CantIngrediente;
     Saldo_en_Bodega:=Saldo_en_Bodega + CantIngredienteAnterior;
     total:=Saldo_en_bodega*CPPIngrediente;

     CostoArt:=CPPIngrediente; //El nuevo CPP va a corresponder al que nos entregue la función de Re-Calculo
     CostoArtant:=cpp_anterior;
     SaldoAnt:=FnSaldoArtBod(IdArtIngrediente,StrToInt(id_bodega));

     En_Stock:=En_Stock - CantIngrediente; //StockRecalculado - Cant Editada = StockTotal

     //insercion en la demovart
     squery:='insert into detMovArt (id_mov,id_tipo,nmov,'
                +'id_articulo,PrecioUnit,cant,'
                +'enstock,id_bodOrigen,'
                +'id_bodDestino,mov,saldo,debe,haber,total,'
                +'CostoUnitAnt,CostoUnit,StockAnt,id_bodega,id_centroingreso,borigen,bdestino)'
                +' values ('
                +IntToStr(Id_MovEditado)+','
                +'45,'                      //Edicion Produccion ---> Rebajes de los Ingredientes
                +IntToStr(Id_MovOriginal)+','
                +IntToStr(IdArtIngrediente)+','
                + n2bd(precio_unit)+','
                + n2bd(CantIngrediente)+','
                + n2bd(En_Stock)+','
                +IntToStr(bodega_origen)+','
                +IntToStr(bodega_destino)+','
                +IntToStr(movimiento)+','
                +FloatToStr(saldo_en_bodega)+','
                +'0,'
                +n2bd(CantIngrediente)+','
                +Format('%12.2f',[total])+','
                +Format('%12.2f',[cpp_anterior])+','
                +Format('%12.2f',[CostoArt])+','
                +Format('%12.2f',[SaldoAnt])+','
                +Id_bodega+','
                +IntToStr(id_centro_ingreso)+',"[R]-Edita RebajProduc"'
                +',"'
                + bod_destino+'"'
                +')';
     PQuery(Q2,squery,'e','Eliminando Consumo Directo');

     //ACTUALIZO LA BODEGA DEL CONSUMO DIRECTO
     s:='update stock_bodega set cantidad='+n2bd(Saldo_en_bodega)
         +' where id_articulo = '+IntToStr(IdArtIngrediente)
         +' and id_bodega = '+id_bodega;
     PQuery(Q2,s,'e','Actualizando los saldos en bodega compra');

     //Actualizo CPP_RECALCULADO y STOCK_TOTAL_OCULTO
     s:='update detmovart set cpp_recalculado = '+Format('%12.2f',[CostoArt])+','
         +' stock_total_oculto = '+Format('%12.2f',[En_Stock])
         +' where id_mov = '+IntToStr(Id_MovEditado)
         +' and id_articulo = '+IntToStr(IdArtIngrediente);
     PQuery(Q2,s,'e','Actualizando campos ocultos de la detmovart');

   end;

  //ACTUALIZAR GRILLA DE ARTICULOS
  //----------------------------------------------
  frmMProduccionArticulos.Q1.Close;
  frmMProduccionArticulos.Q1.SQL.Clear;
  frmMProduccionArticulos.Q1.SQL.Add('select P.id_mov, DP.id_articulo, A.nombre, DP.cantidad, D.cantidad_ajustar as "RENDIMIENTO", '
        +'CU.id_unid_inventario, U.nombre, DP.id_receta, R.nombre as Nombre_Receta '
        +'from produccion P, '
        +'detalle_produccion DP, '
        +'articulo A, '
        +'conversion_unid CU, '
        +'unidad U, '
        +'receta R '
        +'left join rendimiento D on DP.id_articulo = D.id_articulo and P.id_produccion = D.id_produccion '
        +'where P.id_produccion = DP.id_produccion and DP.movimiento = 1 and DP.id_articulo = A.id_articulo '
        +'and DP.id_articulo = CU.id_articulo and CU.id_unid_inventario = U.id_unidad and DP.id_receta = R.id_receta '
        +'order by P.id_produccion desc ');
   frmMProduccionArticulos.Q1.Open;
   FrmMProduccionArticulos.ValoresGrilla;

   FrmMProduccionArticulos.G.Cells[0,0]:='ID_MOV';
   FrmMProduccionArticulos.G.Cells[1,0]:='ID_ART.';
   FrmMProduccionArticulos.G.Cells[2,0]:='NOMBRE ARTICULO';
   FrmMProduccionArticulos.G.Cells[3,0]:='CANT.PROD.';
   FrmMProduccionArticulos.G.Cells[4,0]:='RENDIMIENTO';
   FrmMProduccionArticulos.G.Cells[5,0]:='ID_UNIDAD';
   FrmMProduccionArticulos.G.Cells[6,0]:='UNIDAD';
   FrmMProduccionArticulos.G.Cells[7,0]:='ID_REC.';
   FrmMProduccionArticulos.G.Cells[8,0]:='NOMBRE RECETA';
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
