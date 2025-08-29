unit UFrmDevolucionMerma;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, shared, AdvObj, BaseGrid, AdvGrid, AdvUtil, cxGraphics,
  dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmAjusteMerma = class(TForm)
    Txt_IdMov: TEdit;
    Bt_Aceptar: TcxButton;
    Bt_Cancelar: TcxButton;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label5: TLabel;
    Fecha: TEdit;
    BodegaOrigen: TEdit;
    GroupBox2: TGroupBox;
    Label9: TLabel;

    Txt_IdTransferencia: TEdit;
    IdBodega: TEdit;
    IdCentroIngreso: TEdit;
    IdBodegaOrigen: TEdit;
    Grid: TAdvStringGrid;
    procedure Bt_CancelarClick(Sender: TObject);
    procedure GridKeyPress(Sender: TObject; var Key: Char);
    procedure GridExit(Sender: TObject);
    procedure Bt_AceptarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
   FrmAjusteMerma: TFrmAjusteMerma;
   Costo,CostoArtAnt:real;
   TSaldoArtAnt,EnStock:real;
   SaldoArt,StockArtAnt:real;
   PUnitMerma:real;



implementation

uses DmBD, Main;

{$R *.DFM}

procedure TFrmAjusteMerma.Bt_CancelarClick(Sender: TObject);
begin
   close;
end;

procedure TFrmAjusteMerma.GridKeyPress(Sender: TObject; var Key: Char);
begin
  If key=chr(13) then key:=chr(0);

  If Grid.col=4 then begin
      If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
  end;
end;

procedure TFrmAjusteMerma.GridExit(Sender: TObject);
begin

      if trim(Grid.Cells[4,Grid.Row]) = '' then
         Grid.Cells[4,Grid.Row]:='0.00';

end;


procedure TFrmAjusteMerma.Bt_AceptarClick(Sender: TObject);
var

   i,id_articulo:integer;
   Cantidad:real;
   Id_Mov:integer;
   s,id_operador:string;
   id_turno:integer;

begin

   FormatSettings.THOUSANDSEPARATOR := ',';
   FormatSettings.DecimalSeparator  := '.';

   for i:=1 to Grid.RowCount-1 do

   if (Trim(Grid.Cells[0,i]) <> '') then begin

      if Trim(Grid.Cells[4,Grid.Row]) = '' then begin

         ShowMessage('Debe ingresar un valor númerico');
         Exit;

      end;

      if StrToFloat(Grid.Cells[2,i]) = 0 then begin

         ShowMessage('No puede re-integrar, ya que NO existen datos en la transferencia');
         Exit;

      end;

      if StrToFloat(Grid.Cells[4,i]) > StrToFloat(Grid.Cells[2,i]) then begin

         ShowMessage('La cantidad a re-integrar debe ser menor a la transferida originalmente');
         Exit;

      end;

      if StrToFloat(Grid.Cells[4,Grid.Row]) < 0 then begin

         ShowMessage('La cantidad a re-integrar debe ser mayor que cero');
         Exit;

      end;

   end;

   FormatSettings.ShortDateFormat := 'yyyy-mm-dd';

   s:='insert into movart (tipo,fecha,descripcion,id_comision,centralizado) values ('
      +'40,'
      +''''+DateToStr(date)+''','
      +'''Ajuste Devolucion MERMA'','
      +''''+ID_COMISION_CENTRALIZADO+''','
      +'1)';
   PQueryADO(ModuloBD.qSS,s,'e','Generando Movimiento en MovArt');

   s:='SELECT SCOPE_IDENTITY() AS ultimo';
   PQueryADO(ModuloBD.qSS,s,'o','Generando Movimiento en MovArt');

   Id_Mov:=Modulobd.qSS.fieldbyname('ultimo').asinteger;

   for i:=1 to Grid.RowCount-1 do

   if (Trim(Grid.Cells[0,i]) <> '') then begin

      id_articulo:=StrToInt(Grid.Rows[i].strings[0]);
      Cantidad:=StrToFloat(Grid.Rows[i].strings[4]);
      PUnitMerma:=StrToFloat(Grid.Rows[i].strings[3]);

      SaldoArt:=FnSaldoArtBod(id_articulo,StrToInt(IdBodega.Text))+Cantidad;
      StockArtAnt:=FnSaldoArtBod(id_articulo,StrToInt(IdBodega.Text));
      CostoArtAnt:=FnCostoActualArt(id_articulo);
      TSaldoartAnt:=FnSaldoArt(id_articulo);
      EnStock:=TSaldoartAnt+Cantidad;

      if   EnStock = 0
      then Costo:=CostoArtAnt
      else Costo:=((TSaldoArtAnt * CostoArtAnt) + (Cantidad * PUnitMerma)) / EnStock;

      //En DetMovart
      s:='insert into detMovArt (id_mov,id_tipo,nmov,id_articulo,PrecioUnit,cant,enstock,id_bodOrigen,'
        +'id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,CostoUnit,StockAnt,id_bodega,'
        +'id_centroingreso,borigen,bdestino,id_comision,centralizado)'
        +' values ('
        +intToStr(Id_Mov)+','
        +'40,'
        +intToStr(Id_Mov)+','
        + IntToStr(id_articulo)+','
        + Format('%12.2f',[PUnitMerma])+','
        + Format('%12.2f',[Cantidad])+','
        + Format('%12.2f',[EnStock])+','
        +IdBodegaOrigen.Text+','
        +IdBodega.Text+','
        +'1,'
        +Format('%12.2f',[SaldoArt])+','
        +Format('%12.2f',[Cantidad])+','
        +'0,'
        +Format('%12.2f',[SaldoArt*Costo])+','
        +Format('%12.2f',[CostoArtant])+','
        +Format('%12.2f',[Costo])+','
        +Format('%12.2f',[StockArtant])+','
        +IdBodega.Text+','
        +IdCentroIngreso.Text+','
        +'''AJUSTE MERMA'','
        +''''+BodegaOrigen.Text+''','
        +''''+ID_COMISION_CENTRALIZADO+''','
        +'1)';
      PQueryADO(ModuloBD.qSS3,s,'e','Insertando en DetMovArt - Ajuste Merma');

      s:='update stock_bodega set subida_cloud=0, cantidad=cantidad-'+Format('%12.2f',[Cantidad])
        +' where id_articulo = '+IntToStr(id_articulo)+' and id_bodega = '+IdBodegaOrigen.Text;
      PQueryADO(ModuloBD.qSS3,s,'e','Actualizando Stock Total Bodega - Ajuste Merma');

      s:='update stock_bodega set subida_cloud=0, cantidad=cantidad+'+Format('%12.2f',[Cantidad])
        +' where id_articulo = '+IntToStr(id_articulo)+' and id_bodega = '+IdBodega.Text;
      PQueryADO(ModuloBD.qSS3,s,'e','Actualizando Stock Total Bodega - Ajuste Merma');

      s:='UPDATE ARTICULO'
        + ' SET precio='+Format('%12.2f',[Costo])+', subida_cloud=0 '
        + ' WHERE id_articulo='+IntToStr(id_articulo);
      PQueryADO(ModuloBD.qSS3,s,'e','Actualiza articulo');

      s:='update detalle_transferencia set cantidad=cantidad-'+ Format('%12.2f',[Cantidad])
         +',subida_cloud=0 Where id_transferencia = '+ Txt_IdTransferencia.Text
         +' and id_articulo = '+IntToStr(id_articulo);
      PQueryADO(ModuloBD.qSS3,s,'e','Actualiza articulo');

   end;

   s:='select * from operador where login =' + #39 + mainform.login + #39;
   PQueryADO(ModuloBD.qSS,s,'o','Ingresando transferencia');

   id_operador:=ModuloBD.qSS.fieldbyname('id_operador').asstring;
   id_turno:=FnSelectTurno;

   if   GetIP(Host, IP, Err)
   then IP:=IP
   else IP:='';

   s:= ' INSERT INTO operador_transaccion (ID_OPERADOR,LOGIN,ID_TIPO_REGISTRO,N_REGISTRO,'
        +'FECHA,OBSERVACION,HORA,turno,NUMERO_IP) VALUES ('
        + id_operador + ','
        + '''' + mainform.login + ''','
        + '40,'// Ajuste merma
        + ''''+ Txt_IdTransferencia.Text + ''','
        + ''''+ FechaBD(date)+ ''','
        + '''Realizó AJUSTE DE MERMA Transferencia nº ' + Txt_IdTransferencia.Text + ' BODEGA: '+bodegaOrigen.text+''','
        + ''''+ TimeToStr(time)+ ''','
        +IntToStr(id_turno)+','
        +''''+IP+''')';
   PQueryADO(ModuloBD.qSS,s,'e','Ingresando transferencia');

   Close;

end;

end.

