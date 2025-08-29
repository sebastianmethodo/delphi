unit UFrmMCD;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Db, Grids, DBGrids, Buttons, ExtCtrls, shared, decgral,
  ufrmutilitarios,
  Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmMCD = class(TForm)
    Panel1: TPanel;
    Editar: TcxButton;
    Nuevo: TcxButton;
    Borrar: TcxButton;
    g: TDBGrid;
    DataSource1: TDataSource;
    BtnSalir: TcxButton;
    GroupBox2: TGroupBox;
    RadioButton2: TRadioButton;
    GroupBox1: TGroupBox;
    EPatron: TEdit;
    qSS_Qm: TADOQuery;
    qSS_Qmid_consumodirecto: TAutoIncField;
    qSS_Qmid_mov: TStringField;
    qSS_Qmfecha: TDateField;
    qSS_Qmnombodeda: TWideStringField;
    qSS_Qmnomcentrogasto: TStringField;
    procedure BtnSalirClick(Sender: TObject);
    procedure NuevoClick(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure EPatronChange(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMCD: TFrmMCD;
  FInicio: string;
  PrecioUnit, cantidad_eliminada, CostoArtant, CostoArt, stock_ant,
    CostoPP: real;
  En_Stock, Saldo_en_bodega, Total: real;
  CierraVentana: Boolean;

implementation

uses UFrmConsumodirecto, DmBD, UFrmMNotaAjuste, Main;

{$R *.DFM}

procedure TFrmMCD.BtnSalirClick(Sender: TObject);
Var
  s: string;
begin
  s := habilita_campos;
  PQueryADO(ModuloBD.qSS_QCierraFn, s, 'e', '');
  CierraVentana := True;
  modalresult := 1;
end;

procedure TFrmMCD.NuevoClick(Sender: TObject);
begin

  Application.CreateForm(TFrmConsumoDirecto, FrmConsumoDirecto);
  FrmConsumoDirecto.BtnProcesar.enabled := True;
  FrmConsumoDirecto.btnimprimir.Visible := false;
  FrmConsumoDirecto.Eliminar.enabled := True;
  FrmConsumoDirecto.showmodal;
  FrmConsumoDirecto.Edicionvale := false;
  FrmConsumoDirecto.free;

end;

procedure TFrmMCD.EditarClick(Sender: TObject);
var
  sg: TStringList;
  i: integer;
  s, bori, bdest: string;
begin

   if not TienePrivilegio(Operador, 274) then begin

      Showmessage('No tiene privilegios para realizar esta operacion.!');
      exit;

   end;

   Application.CreateForm(TFrmConsumoDirecto, FrmConsumoDirecto);
   FrmConsumoDirecto.Edicionvale := True;

   if FrmMCD.g.fields[0].asString = '' then begin

      Showmessage('No hay Consumos Directos que Editar');
      exit;

   end;

   if not TienePrivilegio(Operador, EDICIONVALECONSUMO) then begin

      FrmConsumoDirecto.BtnProcesar.enabled := false;
      FrmConsumoDirecto.Eliminar.enabled := false;

   end
   else begin

      FrmConsumoDirecto.BtnProcesar.enabled := True;
      FrmConsumoDirecto.Eliminar.enabled := True;

   end;

   s := 'select DC.id_consumodirecto, DC.id_articulo, DC.cantidad, DC.total, A.nombre, U.abrev, CD.id_bodega, CD.id_centroingreso,'
      + 'cd.comentario as comentario,cd.id_cliente as cliente '
      + 'from consumo_directo CD,detalle_consumo_directo DC, articulo A, conversion_unid CU, unidad U '
      + 'where DC.id_consumodirecto = ' + FrmMCD.g.fields[4].asString
      + ' and DC.id_articulo = A.id_articulo and A.id_articulo = CU.id_articulo '
      + ' and CU.id_unid_inventario=U.id_unidad and CD.id_consumodirecto = DC.id_consumodirecto';

   PQueryADO(ModuloBD.qSS, s, 'o', 'Vales de Consumo:');

   i := 1;
   bori := FrmMCD.g.fields[1].asString;
   bdest := FrmMCD.g.fields[2].asString;

   while not ModuloBD.qSS.eof do begin

      sg := TStringList.Create;

      with sg do begin

         Add('I');
         Add(ModuloBD.qSS.fieldbyname('id_articulo').asString);
         Add(ModuloBD.qSS.fieldbyname('nombre').asString);
         Add(formatfloat('0.00', ModuloBD.qSS.fieldbyname('cantidad').AsFloat));
         Add(ModuloBD.qSS.fieldbyname('Abrev').asString);
         Add(n2bd(ModuloBD.qSS.fieldbyname('total').AsFloat));

      end;

      FrmConsumoDirecto.sgingredientes.Rows[i] := sg;
      FrmConsumoDirecto.sgc.Rows[i] := sg;
      FrmConsumoDirecto.sgingredientes.rowcount := FrmConsumoDirecto.sgingredientes.rowcount + 1;
      FrmConsumoDirecto.sgc.rowcount := FrmConsumoDirecto.sgc.rowcount + 1;

      sg.free;

      ModuloBD.qSS.next;

      i := i + 1

   end;

   FrmConsumoDirecto.btnimprimir.Visible := True;
   FrmConsumoDirecto.bori.ItemIndex := FrmConsumoDirecto.bori.items.indexof(bori);
   FrmConsumoDirecto.bdest.ItemIndex := FrmConsumoDirecto.bdest.items.indexof(bdest);
   FrmConsumoDirecto.comentario.Text := ModuloBD.qSS.fieldbyname('comentario').asString;
   FrmConsumoDirecto.CB_cliente.KeyValue := ModuloBD.qSS.fieldbyname('cliente').asString;
   FrmConsumoDirecto.eid_mov.Text := FrmMCD.g.fields[0].asString;
   FrmConsumoDirecto.Fecha.date := StrToDate(FrmMCD.g.fields[3].asString);
   FrmConsumoDirecto.Fecha.enabled := false;
   FrmConsumoDirecto.Id_ConsumoDirecto.Text := FrmMCD.g.fields[4].asString;

   FrmConsumoDirecto.showmodal;

   FrmConsumoDirecto.free;

end;

procedure TFrmMCD.FormActivate(Sender: TObject);
var
  s: string;
begin
  CierraVentana := false;
  Imprimo_CD := false;
  s := 'select CD.id_consumodirecto, cast(CD.id_mov as char) as id_mov, CD.fecha, '
    + 'B.nombre as nombodeda, ' + 'CG.nombre as nomcentrogasto ' +
    'from consumo_directo CD, bodega B, centro_gasto CG ' +
    'where CD.id_bodega = B.id_bodega and CD.id_centrogasto = CG.id';

  PQueryADO(qSS_Qm, s, 'o', 'FRMCD');

  g.Repaint;
  formatsettings.ShortDateFormat := VSDFRPT;

end;

procedure TFrmMCD.EPatronChange(Sender: TObject);
var
  s: string;
begin
  if EPatron.Text = '' then
  begin
    qSS_Qm.close;
    s := 'select CD.id_consumodirecto, cast(CD.id_mov as char) as id_mov, CD.fecha, '
      + 'B.nombre as nombodeda, ' + 'CG.nombre as nomcentrogasto ' +
      'from consumo_directo CD, bodega B, centro_gasto CG ' +
      'where CD.id_bodega = B.id_bodega and CD.id_centrogasto = CG.id';
    qSS_Qm.sql.Text := s;
    qSS_Qm.open;
    exit;
  end;

  qSS_Qm.close;
  s := 'select CD.id_consumodirecto, cast(CD.id_mov as char) as id_mov, CD.fecha, '
    + 'B.nombre as nombodeda, ' + 'CG.nombre as nomcentrogasto ' +
    'from consumo_directo CD, bodega B, centro_gasto CG ' +
    'where cd.id_mov like ' + quotedstr(EPatron.Text + '%') +
    ' and CD.id_bodega = B.id_bodega and CD.id_centrogasto = CG.id';
  qSS_Qm.sql.Text := s;
  qSS_Qm.open;

end;

procedure TFrmMCD.BorrarClick(Sender: TObject);
var

   s, ndocto, Id_MovAEliminar, squery, id_operador, bod_origen,
   bod_destino, id_bodega, IdCD : string;

   Id_MovElimina, id_nc, id_articulo, bodega_origen, bodega_destino,
   id_centro_ingreso, movimiento, id_turno, IdMovCD : integer;

   cantidad, precio, cpp_anterior: real;

   sqlOK: Boolean;

begin

   if not TienePrivilegio(Operador, 275) then begin

     Showmessage('No tiene privilegios para realizar esta operacion.!');
     exit;

   end;

   if FrmMCD.g.fields[0].asString = '' then begin

     Showmessage('No hay Consumos Directos que Eliminar');
     exit;

   end;

   VALOR_RESPUESTA := MessageDlg('¿Esta seguro de Eliminar un Consumo Directo?', mtConfirmation, [mbYes, mbNo], 0);

   if (VALOR_RESPUESTA = 1) or (VALOR_RESPUESTA = 6) then begin

      formatsettings.ShortDateFormat := 'yyyy-mm-dd';

      s := 'insert into movart (tipo,fecha,descripcion,borigen,bdestino,id_comision,centralizado) values ('
         + '44,'
         + '''' + DateToStr(date) + ''',' + '''Elimina Consumos Directos'',' + ''''','
         + ''''','
         + '''' + ID_COMISION_CENTRALIZADO + ''','
         + '1)';
      PQueryADO(ModuloBD.qSS, s, 'e', 'Generando Movimiento en MovArt');

      s := 'SELECT SCOPE_IDENTITY() AS ultimo';
      PQueryADO(ModuloBD.qSS, s, 'o', 'Generando Movimiento en MovArt');

      Id_MovElimina := ModuloBD.qSS.fieldbyname('ultimo').asinteger;

      IdCD    := FrmMCD.g.fields[4].asString;
      IdMovCD := strtoint(trim(FrmMCD.g.fields[0].asString));

      s := 'Select id_articulo,cantidad from detalle_consumo_directo where id_consumodirecto = ' + IdCD;
      PQueryADO(ModuloBD.qSS, s, 'o', 'Detalle Consumo Directo');

      while not ModuloBD.qSS.eof do begin

         id_articulo := ModuloBD.qSS.fieldbyname('id_articulo').asinteger;
         cantidad_eliminada := ModuloBD.qSS.fieldbyname('cantidad').AsFloat;

         if VerificaNotaAjuste(id_articulo, IdMovCD) then begin

            s := 'update DetMovArt set borigen=concat(''[E]-'',borigen)'
                +' where id_mov = ' + IntToStr(IdMovCD)
                +' and id_articulo = ' + IntToStr(id_articulo);
            PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'Linea en detmovart [E]');

         end
         else begin

            CostoPP := RecalculaCPP(id_articulo, IdMovCD);

            s := 'select * from detmovart where id_articulo='+IntToStr(id_articulo)
               + ' and id_mov = ' + IntToStr(IdMovCD);
            PQueryADO(ModuloBD.qSS_Q2, s, 'o', '');

            PrecioUnit := ModuloBD.qSS_Q2.fieldbyname('preciounit').AsFloat;
            cpp_anterior := ModuloBD.qSS_Q2.fieldbyname('costounitant').AsFloat;
            cantidad_eliminada := ModuloBD.qSS_Q2.fieldbyname('cant').AsFloat;
            bodega_origen := ModuloBD.qSS_Q2.fieldbyname('id_bodorigen').asinteger;
            bodega_destino := ModuloBD.qSS_Q2.fieldbyname('id_boddestino').asinteger;
            id_centro_ingreso := ModuloBD.qSS_Q2.fieldbyname('id_centroingreso').asinteger;
            bod_origen := ModuloBD.qSS_Q2.fieldbyname('borigen').asString;
            bod_destino := ModuloBD.qSS_Q2.fieldbyname('bdestino').asString;
            id_bodega := ModuloBD.qSS_Q2.fieldbyname('id_bodega').asString;
            En_Stock := StockOculto(id_articulo);
            movimiento := 1;
            Saldo_en_bodega := FnSaldoArtBod(id_articulo, strtoint(id_bodega)) + cantidad_eliminada;
            Total := cantidad_eliminada * CostoPP;
            CostoArt := CostoPP;

            CostoArtant := CostoArt;
            stock_ant := Saldo_en_bodega;

            squery := 'insert into detMovArt (id_mov, id_tipo, nmov, id_articulo, PrecioUnit, cant, enstock, id_bodOrigen,'
                     +'id_bodDestino, mov, saldo, debe, haber, total, CostoUnitAnt, CostoUnit, StockAnt, id_bodega,'
                     +'id_centroingreso, borigen, bdestino, id_comision, centralizado) values ('
                     + IntToStr(Id_MovElimina) + ','
                     + '44,'
                     + IntToStr(Id_MovElimina) + ','
                     + IntToStr(id_articulo) + ','
                     + n2bd(PrecioUnit) + ','
                     + n2bd(cantidad_eliminada) + ','
                     + n2bd(En_Stock) + ','
                     + IntToStr(bodega_origen) + ','
                     + IntToStr(bodega_destino) + ','
                     + IntToStr(movimiento) + ','
                     + FloatToStr(Saldo_en_bodega) + ','
                     + n2bd(cantidad_eliminada) + ','
                     + '0,'
                     + Format('%12.2f', [Total]) + ','
                     + Format('%12.2f', [cpp_anterior]) + ','
                     + Format('%12.2f', [CostoArt]) + ','
                     + Format('%12.2f', [stock_ant]) + ','
                     + id_bodega + ','
                     + IntToStr(id_centro_ingreso) + ',''[R]-Elimina C.Directo: '
                     + IntToStr(IdMovCD) + ''','''
                     + bod_destino + ''','
                     + '''' + ID_COMISION_CENTRALIZADO + ''','
                     + '1)';

            PQueryADO(ModuloBD.qSS_Q2, squery, 'e', '');

            s := 'update stock_bodega set cantidad=cantidad + '
                +n2bd(cantidad_eliminada)
                +', subida_cloud=0 '
                +' where id_articulo = ' + IntToStr(id_articulo)
                +' and id_bodega = ' + id_bodega;

            PQueryADO(ModuloBD.qSS_Q2, s, 'e', '');

            s := 'update detmovart set cpp_recalculado = ' +
              Format('%12.2f', [CostoArt]) + ',' + ' stock_total_oculto = ' +
              Format('%12.2f', [En_Stock]) + ' where id_mov = ' +
              IntToStr(Id_MovElimina) + ' and id_articulo = ' +
              IntToStr(id_articulo);
            PQueryADO(ModuloBD.qSS_Q2, s, 'e', '');

         end;

         ModuloBD.qSS.next;

      end;

      s := 'update movart set tipo=NULL where id_mov=' + IntToStr(IdMovCD);
      PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'Actualizando MovArt');

      s := 'update detmovart set id_tipo=NULL where id_mov=' + IntToStr(IdMovCD);
      PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'Actualizando DetMovArt');

      s := 'Delete from consumo_directo where id_consumodirecto = ' + IdCD;
      PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'Eliminando ConsumoDirecto');

      s := 'Delete from detalle_consumo_directo where id_consumodirecto = ' +
        IdCD;
      PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'Eliminando Detalle_ConsumoDirecto');

      s := 'select * from operador where login =' + #39 + mainform.login + #39;
      PQueryADO(ModuloBD.qSS, s, 'o', 'Ingresando transferencia');
      id_operador := ModuloBD.qSS.fieldbyname('id_operador').asString;
      id_turno := FnSelectTurno;

      if   GetIP(Host, IP, Err)
      then IP := IP
      else IP := '';

      if   Id_MovAEliminar=''
      then Id_MovAEliminar:='0';

      s := ' INSERT INTO operador_transaccion (ID_OPERADOR,LOGIN,ID_TIPO_REGISTRO,N_REGISTRO,'
        + 'FECHA,OBSERVACION,HORA,turno,NUMERO_IP) VALUES (' + id_operador + ',' +
        '''' + mainform.login + ''',' + '44,' // Elimina Consumo Directo
        + '''' + Id_MovAEliminar + ''',' + '''' + FechaBD(date) + ''',' +
        '''ELIMINA CONSUMO DIRECTO ID_CONSUMODIRECTO=' + FrmMCD.g.fields[4]
        .asString + '. ID_MOV=' + IntToStr(IdMovCD) + ''',' + '''' +
        TimeToStr(time) + ''',' + IntToStr(id_turno) + ',' + '''' + IP + ''')';
      PQueryADO(ModuloBD.qSS, s, 'e', 'Ingresando transferencia');

      qSS_Qm.close;
      qSS_Qm.open;

   end;

end;

procedure TFrmMCD.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (CanClose) and not(CierraVentana) then
  begin
    Application.Title := 'METHODO S.A';
    Showmessage
      ('Favor, cierre la ventana de Consumos Directos de forma correcta.' +
      chr(13) + '                                   ¡¡Muchas Gracias!!');
    CanClose := false;
  end;
end;

end.
