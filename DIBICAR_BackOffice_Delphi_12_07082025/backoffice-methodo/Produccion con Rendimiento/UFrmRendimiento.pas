unit UFrmRendimiento;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Grids, Aligrid, DB, DBTables,shared;

type
  TFrmRendimiento = class(TForm)
    GroupBox2: TGroupBox;
    Grid: TStringAlignGrid;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label5: TLabel;
    Fecha: TEdit;
    BodegaOrigen: TEdit;
    IdBodega: TEdit;
    Button1: TButton;
    Button2: TButton;
    IdProduccion: TEdit;
    IdMov: TEdit;
    Q1: TQuery;
    IdOperador: TEdit;
    procedure Button2Click(Sender: TObject);
    procedure GridKeyPress(Sender: TObject; var Key: Char);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmRendimiento: TFrmRendimiento;
  Diferencia:real;

implementation

uses DmBD, Main, UProduccionArticulos;

{$R *.dfm}

procedure TFrmRendimiento.Button2Click(Sender: TObject);
begin
     Close;
end;

procedure TFrmRendimiento.GridKeyPress(Sender: TObject; var Key: Char);
begin
  If key=chr(13) then key:=chr(0);

  If Grid.col=3 then begin
      If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
  end;
end;

procedure TFrmRendimiento.Button1Click(Sender: TObject);
var
   i,Id_Mov,IdBodOrigen,IdBodDestino,IdCentroIngreso:integer;
   Ajusto,sqlOK:Boolean;
   s,bod_destino:string;
   costo,Cantidad,En_Stock,Saldo_en_bodega,cpp_anterior:real;
   SaldoAnt,Debe,Haber:real;
   id_turno,Movimiento:integer;
begin
      //Validaciones
      Ajusto:=False;
      For i:=1 to Grid.RowCount-1 do
           if (Trim(Grid.Cells[0,i]) <> '') then
              if StrToFloat(Grid.Cells[2,i]) <> StrToFloat(Grid.Cells[3,i]) then
                  Ajusto:=True;

      if Ajusto then begin
           //ShowMessage('Ajuste');
           sqlOK:=true;
           PQuery(Q1,'begin','e','transac produccion');
           
           //En MovArt...
           ShortDateFormat:='YYYY-MM-DD';
           s:='insert into movart (tipo,fecha,descripcion) values ('
                +'48,' //AJUSTE x RENDIENTO EN PRODUCCIONES
                +'"'+DateToStr(date)+'",'
                +'"AJUSTE x RENDIENTO EN PRODUCCIONES")';
           if (sqlOK) then
              sqlOK:=Pquery(Modulobd.qvacia,s,'e','Generando Movimiento en MovArt')
           else begin
                 PQuery(Q1,'rollback','e','Rendimiento de Produccion');
                 showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                 FrmRendimiento.Close;
                 exit;
           end;

           s:='select last_insert_id() as ultimo';
           Pquery(Modulobd.qvacia,s,'o','Generando Movimiento en MovArt');
           Id_Mov:=Modulobd.qvacia.fieldbyname('ultimo').asinteger;
           //------------------------------------------------

           For i:=1 to Grid.RowCount-1 do
               if (Trim(Grid.Cells[0,i]) <> '') then
                    if StrToFloat(Grid.Cells[2,i]) <> StrToFloat(Grid.Cells[3,i]) then begin
                         Diferencia:=StrToFloat(Grid.Cells[3,i]) - StrToFloat(Grid.Cells[2,i]);

                         //Elimino e Inserto en Rendimiento
                         s:='delete from rendimiento where id_produccion='+IdProduccion.Text
                            +' and id_articulo='+Grid.Cells[0,i];
                         Pquery(Q1,s,'e','Eliminando Rendimiento Produccion');

                         s:='insert into rendimiento (id_produccion,id_articulo,id_mov_rendimiento,cantidad_ajustar) '
                            +' values ('
                            +IdProduccion.Text+','
                            +Grid.Cells[0,i]+','
                            +IntToStr(Id_Mov)+','
                            +Format('%12.2f',[StrToFloat(Grid.Cells[3,i])])
                            +')';
                         if (sqlOK) then
                              sqlOK:=Pquery(Q1,s,'e','Insertando Rendimiento Produccion')
                         else begin
                               PQuery(Q1,'rollback','e','Rendimiento de Produccion');
                               showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                               FrmRendimiento.Close;
                               exit;
                         end;

                         //Costo del Elaborado el momento de la produccion
                         s:='select costounit, id_bodorigen, id_boddestino, id_centroingreso, bdestino, CostoUnitAnt '
                            +' from detmovart where id_mov='+IdMov.Text
                            +' and id_articulo='+Grid.Cells[0,i];
                         Pquery(Q1,s,'o','Buscando costo en detmovart');
                         costo:=Q1.FieldByName('costounit').AsFloat;
                         IdBodOrigen:=Q1.FieldByName('id_bodorigen').AsInteger;
                         IdBodDestino:=Q1.FieldByName('id_boddestino').AsInteger;
                         IdCentroIngreso:=Q1.FieldByName('id_centroingreso').AsInteger;
                         bod_destino:=Q1.FieldByName('bdestino').AsString;
                         cpp_anterior:=Q1.FieldByName('CostoUnitAnt').AsFloat;

                         //Saldo en Bodega
                         s:='select sum(cantidad) as saldo from stock_bodega where id_articulo='+Grid.Cells[0,i]
                             +' and id_bodega='+IdBodega.Text;
                         Pquery(Q1,s,'o','sumando saldo en bodega [Rendimiento]');
                         Saldo_en_bodega:=Q1.FieldByName('saldo').AsFloat + Diferencia;
                         SaldoAnt:=Q1.FieldByName('saldo').AsFloat;

                         //Stock del artículo
                         s:='select id_bodega from bodega where merma=1';
                         Pquery(Q1,s,'o','Buscando bodega de merma');
                         if Q1.FieldByName('id_bodega').AsString <> '' then
                             s:='select sum(cantidad) as stock from stock_bodega where id_articulo='+Grid.Cells[0,i]
                                 +' and id_bodega <> '+Q1.FieldByName('id_bodega').AsString
                         else
                             s:='select sum(cantidad) as stock from stock_bodega where id_articulo='+Grid.Cells[0,i];

                         Pquery(Q1,s,'o','Sumando Stock total [Rendimiento]');
                         En_Stock:=Q1.FieldByName('stock').AsFloat + Diferencia;

                         if Diferencia < 0 then begin
                              Debe:=0;
                              Haber:=Diferencia * -1;
                              Movimiento:=-1;
                              Cantidad:=Diferencia * -1;
                         end
                         else begin
                              Debe:=Diferencia;
                              Haber:=0;
                              Movimiento:=1;
                              Cantidad:=Diferencia;
                         end;

                         //Inserto en DetMovArt
                         s:='insert into detmovart'
                             + ' (ID_mov,id_tipo,nmov,ID_articulo,PrecioUnit,Cant,enStock,ID_bodOrigen,'
                             + ' ID_bodDestino,Mov,saldo,debe,haber,Total,CostoUnitAnt,StockAnt,id_bodega,'
                             + ' costounit,id_centroingreso,borigen,bdestino)'
                             + ' values ('
                             + IntToStr(Id_Mov) + ','
                             + '48,' //Ajuste rendimiento en producciones
                             + IdMov.Text + ','         //IdMov.Text (IdMov Original) --> número movimiento
                             + Grid.Cells[0,i] + ','    //id_articulo elaborado
                             + Format('%12.2f',[costo]) + ','
                             + Format('%12.2f',[Cantidad]) + ','
                             + Format('%12.2f',[En_Stock]) + ','
                             + IntToStr(IdBodOrigen) + ','
                             + IntToStr(IdBodDestino) + ','
                             + IntToStr(Movimiento) + ','
                             + Format('%12.2f',[Saldo_en_bodega]) + ','
                             + Format('%12.2f',[Debe]) + ','
                             + Format('%12.2f',[Haber]) + ','
                             + Format('%12.2f',[Saldo_en_bodega * Costo]) + ','
                             + Format('%12.2f',[cpp_anterior]) + ','
                             + Format('%12.2f',[SaldoAnt]) + ','
                             + IdBodega.Text + ','
                             + Format('%12.2f',[Costo]) + ','
                             + IntToStr(IdCentroIngreso) + ',"Rendimiento Produc.","'
                             + bod_destino + '")';
                         if (sqlOK)then
                              sqlOK:= PQuery(Q1,s,'e','Insertando en DetMovArt - Rendimiento de Produccion')
                         else begin
                               PQuery(Q1,'rollback','e','Rendimiento de Produccion');
                               showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                               FrmRendimiento.Close;
                               exit;
                         end;

                         //Actualizo en Stock_Bodega
                         s:='update stock_bodega set cantidad=cantidad + '+Format('%12.2f',[Diferencia])
                            +' where id_bodega='+IdBodega.Text+' and id_articulo='+Grid.Cells[0,i];
                         if (sqlOK) then
                              sqlOK:=Pquery(Q1,s,'e','Insertando Rendimiento Produccion')
                         else begin
                               PQuery(Q1,'rollback','e','Rendimiento de Produccion');
                               showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                               FrmRendimiento.Close;
                               exit;
                         end;

                         //Inserto en Operador_Transaccion
                         id_turno:=FnSelectTurno;

                         s:='INSERT INTO operador_transaccion (ID_OPERADOR,LOGIN,ID_TIPO_REGISTRO,'
                             +'N_REGISTRO,FECHA,OBSERVACION,HORA,turno) VALUES ('
                             + IdOperador.Text + ','
                             + '"' + mainform.login + '",'
                             + '48,'
                             + '"'+ IntToStr(Id_Mov) + '",'
                             + '"'+ FechaBD(date)+ '",'
                             + '"Ajuste x Rendimiento de Producción",'
                             + '"'+ TimeToStr(time)+ '",'
                             +IntToStr(id_turno)+')';
                         PQuery(ModuloBD.qvacia,s,'e','Operador Transaccion Rendimiento');

                    end;


           if (sqlOK) then
                sqlOK:=Pquery(Modulobd.qvacia,'commit','e','Rendimiento de Produccion')
           else begin
                 PQuery(Q1,'rollback','e','Rendimiento de Produccion');
                 showMessage('No fue posible realizar la operacion. Favor intentar nuevamente.');
                 FrmRendimiento.Close;
                 exit;
           end;
      end;



      //Seteando variables para volver al formulario principal
      FrmMProduccionArticulos.Q1.SQL.Clear;
      s:='select P.id_mov, DP.id_articulo, A.nombre, DP.cantidad, D.cantidad_ajustar as "RENDIMIENTO", '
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
          +'order by P.id_produccion desc ';
      FrmMProduccionArticulos.Q1.SQL.Add(s);
      FrmMProduccionArticulos.Q1.Active:=False;
      FrmMProduccionArticulos.Q1.Active:=True;
      FrmMProduccionArticulos.LlenaGrid(frmMProduccionArticulos.G, frmMProduccionArticulos.Q1, [50,50,200,70,70,-1,70,60,200],[]);
      FrmMProduccionArticulos.G.Cells[0,0]:='ID_MOV';
      FrmMProduccionArticulos.G.Cells[1,0]:='ID_ART.';
      FrmMProduccionArticulos.G.Cells[2,0]:='NOMBRE ARTICULO';
      FrmMProduccionArticulos.G.Cells[3,0]:='CANT.PROD.';
      FrmMProduccionArticulos.G.Cells[4,0]:='RENDIMIENTO';
      FrmMProduccionArticulos.G.Cells[5,0]:='ID_UNIDAD';
      FrmMProduccionArticulos.G.Cells[6,0]:='UNIDAD';
      FrmMProduccionArticulos.G.Cells[7,0]:='ID_REC.';
      FrmMProduccionArticulos.G.Cells[8,0]:='NOMBRE RECETA';

      FrmRendimiento.Close;

end;

end.
