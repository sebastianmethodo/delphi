unit UFrmNotaPedidoBodega;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Registry,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Grids, Vcl.DBGrids,
  Vcl.Buttons, Data.DB, DmBD, Data.Win.ADODB, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons, Vcl.DBCtrls;

type
  TFrmNotaPedidoBodega = class(TForm)
    GroupBox2: TGroupBox;
    RadioButton2: TRadioButton;
    RadioButton1: TRadioButton;
    GroupBox1: TGroupBox;
    EPatron: TEdit;
    DataSource1: TDataSource;
    Label1: TLabel;
    Label2: TLabel;
    GroupBox3: TGroupBox;
    BtnSalir: TcxButton;
    GroupBox4: TGroupBox;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    Nuevo: TcxButton;
    GroupBox5: TGroupBox;
    DBGrid1: TDBGrid;
    CheckBox3: TCheckBox;
    Editar: TcxButton;
    Borrar: TcxButton;
    RadioButton3: TRadioButton;
    RadioButton6: TRadioButton;
    qSS_NP: TADOQuery;
    qSS_NPPEDIDO: TAutoIncField;
    qSS_NPORIGEN: TWideStringField;
    qSS_NPDESTINO: TWideStringField;
    qSS_NPdescripcion: TWideStringField;
    qSS_NPobservacion: TWideStringField;
    qSS_NPINGRESO: TDateField;
    qSS_NPINGRESA: TWideStringField;
    qSS_NPAUTORIZA: TStringField;
    qSS_NPESTADO: TStringField;
    sp_inosoft: TADOStoredProc;
    Txt_CambiaEstado: TEdit;
    GroupBox6: TGroupBox;
    CheckBox4: TCheckBox;
    CheckBox5: TCheckBox;
    CheckBox6: TCheckBox;
    ds_BodegaDestino: TDataSource;
    qBodegaDestino: TADOQuery;
    Label3: TLabel;
    cbx_BodegaDestino: TDBLookupComboBox;
    procedure BtnSalirClick(Sender: TObject);
    procedure NuevoClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure CheckBox2Click(Sender: TObject);
    procedure CheckBox3Click(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure EPatronChange(Sender: TObject);
    procedure RadioButton3Click(Sender: TObject);
    procedure RadioButton6Click(Sender: TObject);
    procedure EPatronKeyPress(Sender: TObject; var Key: Char);
    procedure CheckBox4Click(Sender: TObject);
    procedure CheckBox5Click(Sender: TObject);
    procedure CheckBox6Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure cbx_BodegaDestinoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function LastIdMovArt: Integer;
    function LastIdTransfe: Integer;

  end;

var
  FrmNotaPedidoBodega: TFrmNotaPedidoBodega;
  filtro: string;

implementation

{$R *.dfm}

uses UFrmSolicituPedido, Main, Shared, DecGral, UFrmNotaPedidoAbierta;

var
  Nombre: string;
  json: TextFile;
  NombreLog, estado_envio: String;

procedure TFrmNotaPedidoBodega.BorrarClick(Sender: TObject);
var

   sidcomision, selec, squery, s, etiqueta, idoperadorlogin, newidmov, newidmovtransfe,
   nombreoperador, UnidadMedida, nbodegao, nbodegad: string;

   id_turno, iidevento, bodegao, bodegad, i: Integer;

   Punitcompra, enstock, costoart, impx, stockant_origen, stockant_destino, SaldoArt,
   CostoArtAnt, STockArtAnt, cant_articulo, StockOrigen: real;

   TempBookmark: TBookMark;

   bautorizada: boolean;

   listaodbc: TStringList;

begin

   bautorizada := false;

   Application.Title := 'METHODO S.A.';

   VALOR_RESPUESTA := MessageDlg('CONFIRMAR ELIMINACION NOTA PEDIDO' + #13#13 + ' ¿ESTA SEGURO?', mtConfirmation, [mbYes, mbNo], 0);

   if (VALOR_RESPUESTA = 1) or (VALOR_RESPUESTA = 6) then begin

      s := 'select nombre,id_operador from operador where login=''' + mainform.login + '''';

      ModuloBD.qSS_Query1.Close;
      ModuloBD.qSS_Query1.SQL.Clear;
      ModuloBD.qSS_Query1.SQL.Add(s);
      ModuloBD.qSS_Query1.Open;

      nombreoperador  := ModuloBD.qSS_Query1.FieldByName('nombre').AsString;
      idoperadorlogin := ModuloBD.qSS_Query1.FieldByName('id_operador').AsString;

      DBGrid1.DataSource.DataSet.DisableControls;

      with DBGrid1.SelectedRows do

         if Count > 0 then begin

            TempBookmark := DBGrid1.DataSource.DataSet.GetBookmark;

            for i := 0 to Count - 1 do begin

               if IndexOf(Items[i]) > -1 then begin

                  DBGrid1.DataSource.DataSet.Bookmark := Items[i];

                  selec := DBGrid1.DataSource.DataSet.Fields[0].AsString;

                  if DBGrid1.DataSource.DataSet.FieldByName('destino').AsString = 'EVENTOS' then begin

                     // BY HSB verifico si existe DNS ODBC
                     {
                     if not existeodbc('inosoft') then begin

                        ShowMessage('Debe Configurar el DNS ODBC con el nombre "inosoft" ');
                        exit;

                     end;

                     // BY HSB ejecuto stored procdure inosoft

                     bd_sqlserver_Inosoft.Connected := false;
                     bd_sqlserver_Inosoft.Connected := True;
                     }

                     // BY HSB uso de los storeprocedures de base datos inosoft
                     s := 'select ID_COMISION from conf_sistema';

                     ModuloBD.qSS_Q1.Close;
                     ModuloBD.qSS_Q1.SQL.Clear;
                     ModuloBD.qSS_Q1.SQL.Add(s);
                     ModuloBD.qSS_Q1.Open;

                     sidcomision := ModuloBD.qSS_Q1.FieldByName('ID_COMISION').AsString;

                     s := 'select ESTADO,ID_EVENTO from nota_pedido where id_pedido=' + selec;

                     ModuloBD.qSS_Q1.Close;
                     ModuloBD.qSS_Q1.SQL.Clear;
                     ModuloBD.qSS_Q1.SQL.Add(s);
                     ModuloBD.qSS_Q1.Open;

                     iidevento := ModuloBD.qSS_Q1.FieldByName('ID_EVENTO').AsInteger;

                     if ModuloBD.qSS_Q1.FieldByName('ID_EVENTO').IsNull then begin

                        ShowMessage('El campo ID_EVENTO se encuentra vacio. Verifiquelo por favor.');

                        s := 'select t.eliminado,t.id_pedido as PEDIDO, b.nombre as ORIGEN,bb.nombre as DESTINO,t.descripcion,t.observacion,'
                           + 't.fecha_ingreso as INGRESO,op.login as INGRESA,(CASE WHEN t.op_autoriza=0 THEN ''PENDIENTE'''
                           + ' else ''Autorizada'' END) as AUTORIZA,(CASE WHEN t.estado=0 THEN ''PENDIENTE'' ELSE ''PROCESADA'' END )'
                           + ' as ESTADO from nota_pedido t, bodega b,bodega bb,operador op '
                           + ' where b.id_bodega=t.bodega_origen and bb.id_bodega=t.bodega_destino and op.ID_OPERADOR=t.op_ingresa and t.eliminado=0';

                        qSS_NP.Close;
                        qSS_NP.SQL.Clear;
                        qSS_NP.SQL.Add(s);
                        qSS_NP.Open;

                        exit;

                     end;

                     if   ModuloBD.qSS_Q1.FieldByName('ESTADO').AsInteger = 1
                     then bautorizada := True;

                     if bautorizada then begin

                        // BY HSB Movimiento transferencia inverso
                        squery := 'Insert into movart (descripcion,fecha,borigen,bdestino,tipo,id_comision,centralizado) values '
                                + '(''[Elim] Transferencia N Pedido Nº' + selec + ''','''
                                + Fechabd(date) + ''',''' + 'EVENTOS' + ''','''
                                + 'CENTRAL' + ''',2,'
                                + '''' + ID_COMISION_CENTRALIZADO + ''','
                                + '1)';

                        ModuloBD.qSS_Qrebaje.Close;
                        ModuloBD.qSS_Qrebaje.SQL.Clear;
                        ModuloBD.qSS_Qrebaje.SQL.Add(squery);

                        try

                           ModuloBD.qSS_Qrebaje.ExecSQL;

                           // BY HSB obtenr ultimo idmov
                           newidmov := IntToStr(LastIdMovArt);

                        except

                           on E: Exception do
                           begin

                              ShowMessage(E.ClassName + ' error raised, with message : ' + E.Message);
                              ModuloBD.qSS_Qrebaje.Close;

                           end;

                        end;

                        /// BY HSB busco los articulos del pedido para grabar en detmovart
                        s := 'select * from bodega where nombre=' + QuotedStr('EVENTOS');

                        ModuloBD.qSS_Q1.Close;
                        ModuloBD.qSS_Q1.SQL.Clear;
                        ModuloBD.qSS_Q1.SQL.Add(s);
                        ModuloBD.qSS_Q1.Open;

                        bodegao := ModuloBD.qSS_Q1.FieldByName('id_bodega').AsInteger;

                        s := 'select * from bodega where nombre=' + QuotedStr('CENTRAL');

                        ModuloBD.qSS_Q1.Close;
                        ModuloBD.qSS_Q1.SQL.Clear;
                        ModuloBD.qSS_Q1.SQL.Add(s);
                        ModuloBD.qSS_Q1.Open;

                        bodegad := ModuloBD.qSS_Q1.FieldByName('id_bodega').AsInteger;

                        s := 'select * from nota_pedido_detalle where id_pedido=' + selec;

                        ModuloBD.qSS_Q1.Close;
                        ModuloBD.qSS_Q1.SQL.Clear;
                        ModuloBD.qSS_Q1.SQL.Add(s);
                        ModuloBD.qSS_Q1.Open;

                        ModuloBD.qSS_Q1.First;
                        stockant_destino := 0;
                        stockant_origen  := 0;

                        // BY HSB inserto en tabla tranferencia
                        s := 'insert into transferencia (fecha,descripcion,id_borigen,id_bdestino,'
                            +'id_mov,externa_estado,id_merma,comentario,ID_OPERADOR,HORA) values ('
                            +'''' + Fechabd(date) + ''','''
                            +'El operador ' + nombreoperador + ' elimino la N Pedido Nº' + selec + ''','
                            +IntToStr(bodegad) + ',' + IntToStr(bodegao) + ','
                            +newidmov + ','
                            +'0' + ','
                            +'0' + ','''
                            +'' + '''' + ','
                            +idoperadorlogin + ','
                            +QuotedStr(formatdatetime('HH:nn', time))
                            +')';

                        ModuloBD.qSS_Qrebaje.Close;
                        ModuloBD.qSS_Qrebaje.SQL.Clear;
                        ModuloBD.qSS_Qrebaje.SQL.Add(s);

                        try

                           ModuloBD.qSS_Qrebaje.ExecSQL;

                           // BY HSB obtenr ultimo idmov
                           newidmovtransfe := IntToStr(LastIdTransfe);

                        except

                           on E: Exception do
                           begin

                               ShowMessage(E.ClassName + ' error raised, with message : ' + E.Message);
                               ModuloBD.qSS_Qrebaje.Close;

                           end;

                        end;

                        while not ModuloBD.qSS_Q1.eof do begin

                           // Actualización de Bodega - Antes estaba despues de DetMovArt, cambiado 18/05/2009
                           s := 'select * from Stock_bodega S,Bodega B where S.id_articulo='+IntToStr(ModuloBD.qSS_Q1.FieldByName('id_articulo').AsInteger)
                               +' and S.id_bodega=' + IntToStr(bodegao) + ''
                               +' And S.Id_Bodega=B.Id_Bodega';

                           ModuloBD.qSS_sql.Close;
                           ModuloBD.qSS_sql.SQL.Clear;
                           ModuloBD.qSS_sql.SQL.Add(s);
                           ModuloBD.qSS_sql.Open;

                           /// ////VALIDO REGISTRO BODEGA
                           if   not ModuloBD.qSS_sql.eof
                           then stockant_origen := ModuloBD.qSS_sql.FieldByName('cantidad').AsFloat;

                           s := 'select sum(st.cantidad) as cantidad, ar.precio as precio from stock_bodega st,'
                              + 'articulo ar where st.id_Articulo='
                              + IntToStr(ModuloBD.qSS_Q1.FieldByName('id_articulo').AsInteger)
                              + ' and ar.ID_ARTICULO=st.ID_ARTICULO GROUP BY ar.precio';
                           ModuloBD.qSS_Qrebaje.Close;
                           ModuloBD.qSS_Qrebaje.SQL.Clear;
                           ModuloBD.qSS_Qrebaje.SQL.Add(s);
                           ModuloBD.qSS_Qrebaje.Open;

                           Punitcompra := ModuloBD.qSS_Qrebaje.FieldByName('precio').AsFloat;

                           enstock := FnSaldoArt(ModuloBD.qSS_Q1.FieldByName('id_articulo').AsInteger);

                           // BY HSB esto no estaba por eso grababa 0 en costounit en version MYSQL tambien esta mal.
                           costoart := FnCostoActualArt(ModuloBD.qSS_Q1.FieldByName('id_articulo').AsInteger);

                           // BY HSB
                           ModuloBD.qSS_Q2.Close;
                           ModuloBD.qSS_Q2.SQL.Text := 'select impuesto2 from articulo where id_articulo='
                                                     +IntToStr(ModuloBD.qSS_Q1.FieldByName('id_articulo').AsInteger);
                           ModuloBD.qSS_Q2.Open;

                           if (ModuloBD.qSS_Q2.FieldByName('impuesto2').AsFloat <> 0) and
                              (ModuloBD.qSS_Q2.FieldByName('impuesto2').AsFloat <> NULL) then begin

                              impx := 1 + (ModuloBD.qSS_Q2.FieldByName('impuesto2').AsFloat / 100);
                              Punitcompra := costoart / impx;

                           end;

                           SetFormats;

                           // Detvomart 1 eventos
                           // saco origen - - - - - - - - - - - -
                           s := 'update Stock_bodega set subida_cloud=0, cantidad=cantidad+'
                               + FloatToStr(ModuloBD.qSS_Q1.FieldByName('cantidad').AsFloat)
                               +' where id_articulo=' + IntToStr(ModuloBD.qSS_Q1.FieldByName('id_articulo').AsInteger)
                               +' and id_bodega=' + IntToStr(bodegad);

                           ModuloBD.qSS_Qrebaje.Close;
                           ModuloBD.qSS_Qrebaje.SQL.Clear;
                           ModuloBD.qSS_Qrebaje.SQL.Add(s);

                           try

                              ModuloBD.qSS_Qrebaje.ExecSQL;

                           except

                              on E: Exception do
                              begin

                                 ShowMessage(E.ClassName + ' error raised, with message : ' + E.Message);
                                 ModuloBD.qSS_Qrebaje.Close;

                              end;

                           end;

                           SaldoArt := FnSaldoArtBod(ModuloBD.qSS_Q1.FieldByName('id_articulo').AsInteger, bodegad);

                           squery := 'insert into detMovArt (id_mov, id_tipo,nmov,id_articulo,PrecioUnit,cant,'
                                    +'enstock,id_bodega,id_bodOrigen,id_bodDestino,mov,saldo,debe,haber,total,'
                                    +'CostoUnitAnt,StockAnt,costoUnit,id_centroINgreso,borigen,bdestino,id_comision,'
                                    +'centralizado) '
                                    +' values ('
                                    +newidmov + ','
                                    +IntToStr(TRANSFERENCIA) + ','
                                    +selec + ','
                                    +IntToStr(ModuloBD.qSS_Q1.FieldByName('id_articulo').AsInteger) + ','
                                    +FloatToStr(Punitcompra) + ','
                                    +FloatToStr(ModuloBD.qSS_Q1.FieldByName('cantidad').AsInteger) + ','
                                    +FloatToStr(enstock) + ',' // enstock
                                    +IntToStr(bodegad) + ','
                                    +IntToStr(bodegad) + ','
                                    +IntToStr(bodegao) + ','
                                    +'1,'
                                    +Format('%12.2f', [SaldoArt])
                                    +',' + FloatToStr(ModuloBD.qSS_Q1.FieldByName('cantidad').AsInteger) + ',' // DEBE
                                    +'0,' // HABER
                                    +Format('%12.2f', [SaldoArt * costoart]) + ','
                                    +Format('%12.2f', [CostoArtAnt]) + ','
                                    +Format('%12.2f', [STockArtAnt]) + ','
                                    +Format('%12.2f', [costoart]) + ',1,'''
                                    +'[ELIM NP] EVENTOS' + ''','''
                                    +'CENTRAL' + ''','
                                    +''''+ID_COMISION_CENTRALIZADO+''','
                                    +'1)';

                           ModuloBD.qSS_Qrebaje.Close;
                           ModuloBD.qSS_Qrebaje.SQL.Clear;
                           ModuloBD.qSS_Qrebaje.SQL.Add(squery);

                           try

                              ModuloBD.qSS_Qrebaje.ExecSQL

                           except

                              on E: Exception do
                              begin

                                 ModuloBD.qSS_Qrebaje.Close;

                              end;

                           end;

                           // Detvomart 2 central
                           // ingreso en destino - - - - - - - - - - - - - - - - - - - -
                           s := 'update Stock_bodega set subida_cloud=0, cantidad=cantidad-'
                               +FloatToStr(ModuloBD.qSS_Q1.FieldByName('cantidad').AsFloat)
                               +' where id_articulo=' + IntToStr(ModuloBD.qSS_Q1.FieldByName('id_articulo').AsInteger)
                               +' and id_bodega=' + IntToStr(bodegao);
                           ModuloBD.qSS_Qrebaje.Close;
                           ModuloBD.qSS_Qrebaje.SQL.Clear;
                           ModuloBD.qSS_Qrebaje.SQL.Add(s);

                           try

                              ModuloBD.qSS_Qrebaje.ExecSQL;

                           except

                              on E: Exception do
                              begin

                                 ShowMessage(E.ClassName + ' error raised, with message : ' + E.Message);
                                 ModuloBD.qSS_Qrebaje.Close;

                              end;

                           end;

                           SaldoArt := FnSaldoArtBod(ModuloBD.qSS_Q1.FieldByName('id_articulo').AsInteger, bodegao);

                           squery := 'insert into detMovArt (id_mov, id_tipo,nmov,id_articulo,PrecioUnit,cant,'
                                    +'enstock,id_bodega,id_bodOrigen, id_bodDestino,mov,saldo,debe,haber,total,'
                                    +'CostoUnitAnt,StockAnt,costoUnit,id_centroINgreso,borigen,bdestino,id_comision,'
                                    +'centralizado) '
                                    +' values ('
                                    +newidmov + ','
                                    + IntToStr(TRANSFERENCIA) + ','
                                    + selec + ','
                                    + IntToStr(ModuloBD.qSS_Q1.FieldByName('id_articulo').AsInteger) + ','
                                    + FloatToStr(Punitcompra) + ','
                                    + FloatToStr(ModuloBD.qSS_Q1.FieldByName('cantidad').AsInteger) + ','
                                    + FloatToStr(enstock) + ',' // enstock
                                    + IntToStr(bodegao) + ','
                                    + IntToStr(bodegad) + ','
                                    + IntToStr(bodegao) + ','
                                    + '-1,'
                                    + Format('%12.2f', [SaldoArt]) + ','
                                    + '0,' // DEBE
                                    + FloatToStr(ModuloBD.qSS_Q1.FieldByName('cantidad').AsInteger) + ',' // HABER
                                    + Format('%12.2f', [SaldoArt * costoart]) + ','
                                    + Format('%12.2f', [CostoArtAnt]) + ','
                                    + Format('%12.2f', [STockArtAnt]) + ','
                                    + Format('%12.2f', [costoart]) + ',1,'''
                                    + '[ELIM NP] EVENTOS' + ''','''
                                    + 'CENTRAL' + ''','
                                    + ''''+ID_COMISION_CENTRALIZADO+''','
                                    + '1)';

                           ModuloBD.qSS_Qrebaje.Close;
                           ModuloBD.qSS_Qrebaje.SQL.Clear;
                           ModuloBD.qSS_Qrebaje.SQL.Add(squery);

                           try

                              ModuloBD.qSS_Qrebaje.ExecSQL

                           except

                              on E: Exception do
                              begin

                                 ModuloBD.qSS_Qrebaje.Close;

                              end;

                           end;

                           // BY HSB detalle de transferencia
                           s := 'select c.id_unid_inventario, u.abrev from conversion_unid c, unidad u where c.id_articulo = '
                               +ModuloBD.qSS_Q1.FieldByName('id_articulo').AsString
                               +' and c.id_unid_inventario=u.id_unidad';
                           PQueryADO(ModuloBD.qSS2, s, 'o', '');

                           UnidadMedida := ModuloBD.qSS2.FieldByName('abrev').AsString;

                           s := 'insert into Detalle_transferencia (id_transferencia,id_articulo,cantidad,unid)'
                               +' values ('
                               +newidmovtransfe + ','
                               +ModuloBD.qSS_Q1.FieldByName('id_articulo').AsString + ','
                               +FloatToStr(ModuloBD.qSS_Q1.FieldByName('cantidad').AsFloat) + ','''
                               +trim(UnidadMedida) + ''')';

                           ModuloBD.qSS_Qrebaje.Close;
                           ModuloBD.qSS_Qrebaje.SQL.Clear;
                           ModuloBD.qSS_Qrebaje.SQL.Add(s);

                           try

                              ModuloBD.qSS_Qrebaje.ExecSQL

                           except

                              on E: Exception do
                              begin

                                 ModuloBD.qSS_Qrebaje.Close;

                              end;

                           end;

                           ModuloBD.qSS_Q1.Next;

                        end;

                        // BY HSB FOLIO_INVENTARIO
                        insertofolioinventario := false;

                        repeat

                            ModuloBD.qSS_Query1.Close;

                            s := 'insert into folio_inventario (ID_DOCUMENTO,ID_MOV,ID_TIPO_REGISTRO,DESCRIPCION,FECHA) values ('
                                + newidmovtransfe + ','
                                + newidmov + ','
                                + '20,'
                                + QuotedStr('Transferencia') + ','
                                + QuotedStr(Fechabd(date)) + ')';

                            ModuloBD.qSS_Query1.SQL.Text := s;
                            ModuloBD.qSS_Query1.ExecSQL;

                            ModuloBD.qryexecute.Close;
                            ModuloBD.qryexecute.SQL.Text := 'select ID_DOCUMENTO from folio_inventario where ID_DOCUMENTO=' + newidmovtransfe;
                            ModuloBD.qryexecute.Open;

                            if   ModuloBD.qryexecute.recordcount > 0
                            then insertofolioinventario := True;

                        until insertofolioinventario;

                        // BY HSB Operador transaccion de la transferencia
                        id_turno := FnSelectTurno;
                        GetIP(Host, IP, Err);

                        s := 'INSERT INTO operador_transaccion (ID_OPERADOR,LOGIN,ID_TIPO_REGISTRO,'
                             +'N_REGISTRO,FECHA,OBSERVACION,HORA,turno,numero_ip) VALUES ('
                             + idoperadorlogin + ','
                             + '''' + mainform.login + ''','
                             + '17,' + ''''
                             + newidmovtransfe + ''','
                             + '''' + Fechabd(date) + ''','
                             + '''El operador ' + nombreoperador + ' elimino la N Pedido Nº' + selec + ' -  Transferencia ID nº '
                             + newidmovtransfe + '  ' + 'EVENTOS' + '-->' + 'CENTRAL' + '' + ''','
                             + '''' + TimeToStr(time) + ''','
                             + IntToStr(id_turno) + ','
                             + '''' + IP + ''')';

                        ModuloBD.qSS_Q1.Close;
                        ModuloBD.qSS_Q1.SQL.Clear;
                        ModuloBD.qSS_Q1.SQL.Add(s);
                        ModuloBD.qSS_Q1.ExecSQL;

                     end;

                     // BY HSB Marco como eliminado
                     s := 'update nota_pedido set eliminado=1 where id_pedido='+selec;

                     ModuloBD.qSS_Q1.Close;
                     ModuloBD.qSS_Q1.SQL.Clear;
                     ModuloBD.qSS_Q1.SQL.Add(s);
                     ModuloBD.qSS_Q1.ExecSQL;


                     sp_inosoft.Parameters.Clear;

                     sp_inosoft.ProcedureName := 'eventos.prc_deshabilitar_nota_pedido';

                     with sp_inosoft.Parameters.AddParameter do begin

                        Name := '@correlativo';
                        Direction := pdInput;
                        DataType := ftInteger;

                     end;

                     with sp_inosoft.Parameters.AddParameter do begin

                        Name := '@id_comision';
                        Direction := pdInput;
                        DataType := ftString;

                     end;

                     try

                        sp_inosoft.Parameters.ParamByName('@correlativo').Value := iidevento;

                        sp_inosoft.Parameters.ParamByName('@id_comision').Value := sidcomision;

                        sp_inosoft.ExecProc;

                     except

                        LogNotAjuste('', 'Error al actualizar tabla INOSOFT -> ID_evento: ' + IntToStr(iidevento)
                                   + ' ID_comision: ' + sidcomision);


                     end;


                  end
                  else begin

                     s := 'select estado from nota_pedido where id_pedido=' + selec;

                     ModuloBD.qSS_Q1.Close;
                     ModuloBD.qSS_Q1.SQL.Clear;
                     ModuloBD.qSS_Q1.SQL.Add(s);
                     ModuloBD.qSS_Q1.Open;

                     s := 'select * from nota_pedido where id_pedido=' + selec;
                     ModuloBD.qSS_Q1.Close;
                     ModuloBD.qSS_Q1.SQL.Clear;
                     ModuloBD.qSS_Q1.SQL.Add(s);
                     ModuloBD.qSS_Q1.Open;

                     if   ModuloBD.qSS_Q1.FieldByName('ESTADO').AsInteger = 1
                     then bautorizada := True;

                     if   bautorizada
                     then begin

                        bodegao := ModuloBD.qSS_Q1.FieldByName('bodega_origen').AsInteger;
                        bodegad := ModuloBD.qSS_Q1.FieldByName('bodega_destino').AsInteger;

                        s := 'select * from bodega where ID_BODEGA=' + IntToStr(bodegao);
                        ModuloBD.qSS_Q1.Close;
                        ModuloBD.qSS_Q1.SQL.Clear;
                        ModuloBD.qSS_Q1.SQL.Add(s);
                        ModuloBD.qSS_Q1.Open;

                        nbodegao := ModuloBD.qSS_Q1.FieldByName('nombre').AsString;

                        s := 'select * from bodega where ID_BODEGA=' + IntToStr(bodegad);
                        ModuloBD.qSS_Q1.Close;
                        ModuloBD.qSS_Q1.SQL.Clear;
                        ModuloBD.qSS_Q1.SQL.Add(s);
                        ModuloBD.qSS_Q1.Open;

                        nbodegad := ModuloBD.qSS_Q1.FieldByName('nombre').AsString;

                        // BY HSB Movimiento transferencia inverso
                        squery := 'Insert into movart (descripcion,fecha,borigen,bdestino,tipo,id_comision,centralizado) values '
                                + '(''[Elim] Transferencia N Pedido Nº' + selec + ''','''
                                + Fechabd(date) + ''','''
                                + nbodegao + ''','''
                                + nbodegad + ''',2,'
                                + '''' + ID_COMISION_CENTRALIZADO + ''','
                                + '1)';
                        ModuloBD.qSS_Qrebaje.Close;
                        ModuloBD.qSS_Qrebaje.SQL.Clear;
                        ModuloBD.qSS_Qrebaje.SQL.Add(squery);

                        try

                           ModuloBD.qSS_Qrebaje.ExecSQL;

                           // BY HSB obtenr ultimo idmov
                           newidmov := IntToStr(LastIdMovArt);

                        except

                           on E: Exception do
                           begin

                              ShowMessage(E.ClassName + ' error raised, with message : ' + E.Message);
                              ModuloBD.qSS_Qrebaje.Close;

                           end;

                        end;

                        // BY HSB inserto en tabla tranferencia
                        s := 'insert into transferencia (fecha,descripcion,id_borigen,id_bdestino,id_mov,externa_estado,'
                            +'id_merma,comentario,ID_OPERADOR,HORA) values ('
                            + '''' + Fechabd(date) + ''','''
                            + 'El operador ' + nombreoperador + ' elimino la N Pedido Nº' + selec + ''','
                            + IntToStr(bodegad) + ','
                            + IntToStr(bodegao) + ','
                            + newidmov + ','
                            + '0' + ',' + '0'
                            + ',''' + ''
                            + '''' + ',' + idoperadorlogin + ','
                            + QuotedStr(formatdatetime('HH:nn', time)) + ')';
                        ModuloBD.qSS_Qrebaje.Close;
                        ModuloBD.qSS_Qrebaje.SQL.Clear;
                        ModuloBD.qSS_Qrebaje.SQL.Add(s);

                        try

                           ModuloBD.qSS_Qrebaje.ExecSQL;

                           // BY HSB obtenr ultimo idmov
                           newidmovtransfe := IntToStr(LastIdTransfe);

                        except

                           on E: Exception do
                           begin

                              ShowMessage(E.ClassName + ' error raised, with message : ' + E.Message);
                              ModuloBD.qSS_Qrebaje.Close;

                           end;

                        end;

                        /// BY HSB busco los articulos del pedido para grabar en detmovart

                        s := 'select * from nota_pedido_detalle where id_pedido=' + selec;
                        ModuloBD.qSS_Q1.Close;
                        ModuloBD.qSS_Q1.SQL.Clear;
                        ModuloBD.qSS_Q1.SQL.Add(s);

                        ModuloBD.qSS_Q1.Open;
                        ModuloBD.qSS_Q1.First;

                        stockant_destino := 0;
                        stockant_origen := 0;

                        while not ModuloBD.qSS_Q1.eof do
                        begin

                           // Actualización de Bodega - Antes estaba despues de DetMovArt, cambiado 18/05/2009
                           s := 'select * from Stock_bodega S,Bodega B where S.id_articulo='
                               +IntToStr(ModuloBD.qSS_Q1.FieldByName('id_articulo').AsInteger)
                               +' and S.id_bodega=' + IntToStr(bodegao) + '' + ' And S.Id_Bodega=B.Id_Bodega';
                           ModuloBD.qSS_sql.Close;
                           ModuloBD.qSS_sql.SQL.Clear;
                           ModuloBD.qSS_sql.SQL.Add(s);
                           ModuloBD.qSS_sql.Open;

                           /// ////VALIDO REGISTRO BODEGA
                           if   not ModuloBD.qSS_sql.eof
                           then stockant_origen := ModuloBD.qSS_sql.FieldByName('cantidad').AsFloat;

                           s := 'select sum(st.cantidad) as cantidad, ar.precio as precio from stock_bodega st,'
                               +'articulo ar where st.id_Articulo='+IntToStr(ModuloBD.qSS_Q1.FieldByName('id_articulo').AsInteger)
                               +' and ar.ID_ARTICULO=st.ID_ARTICULO GROUP BY ar.precio';
                           ModuloBD.qSS_Qrebaje.Close;
                           ModuloBD.qSS_Qrebaje.SQL.Clear;
                           ModuloBD.qSS_Qrebaje.SQL.Add(s);
                           ModuloBD.qSS_Qrebaje.Open;

                           Punitcompra := ModuloBD.qSS_Qrebaje.FieldByName('precio').AsFloat;

                           enstock := FnSaldoArt(ModuloBD.qSS_Q1.FieldByName('id_articulo').AsInteger);

                           // BY HSB esto no estaba por eso grababa 0 en costounit en version MYSQL tambien esta mal.
                           costoart := FnCostoActualArt(ModuloBD.qSS_Q1.FieldByName('id_articulo').AsInteger);

                           // BY HSB
                           ModuloBD.qSS_Q2.Close;
                           ModuloBD.qSS_Q2.SQL.Text := 'select impuesto2 from articulo where id_articulo='
                                                      +IntToStr(ModuloBD.qSS_Q1.FieldByName('id_articulo').AsInteger);
                           ModuloBD.qSS_Q2.Open;

                           if   (ModuloBD.qSS_Q2.FieldByName('impuesto2').AsFloat <> 0) and
                                (ModuloBD.qSS_Q2.FieldByName('impuesto2').AsFloat <> NULL)
                           then begin

                              impx := 1 + (ModuloBD.qSS_Q2.FieldByName('impuesto2').AsFloat / 100);
                              Punitcompra := costoart / impx;

                           end;

                           SetFormats;

                           // detmvart 1 origen
                           // saco origen - - - - - - - - - - - -
                           s := 'update Stock_bodega set subida_cloud=0, cantidad=cantidad+'
                               +FloatToStr(ModuloBD.qSS_Q1.FieldByName('cantidad').AsFloat)
                               +' where id_articulo=' + IntToStr(ModuloBD.qSS_Q1.FieldByName('id_articulo').AsInteger)
                               +' and id_bodega=' + IntToStr(bodegao);
                           ModuloBD.qSS_Qrebaje.Close;
                           ModuloBD.qSS_Qrebaje.SQL.Clear;
                           ModuloBD.qSS_Qrebaje.SQL.Add(s);

                           try

                             ModuloBD.qSS_Qrebaje.ExecSQL;

                           except

                              on E: Exception do
                              begin

                                 ShowMessage(E.ClassName + ' error raised, with message : ' + E.Message);
                                 ModuloBD.qSS_Qrebaje.Close;

                              end;

                           end;

                           SaldoArt := FnSaldoArtBod(ModuloBD.qSS_Q1.FieldByName('id_articulo').AsInteger, bodegao);

                           squery := 'insert into detMovArt (id_mov, id_tipo,nmov,id_articulo,PrecioUnit,cant, enstock,id_bodega,'
                                    +'id_bodOrigen,id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,StockAnt,costoUnit,'
                                    +'id_centroINgreso,borigen,bdestino,id_comision,centralizado)'
                                    +' values ('
                                    + newidmov + ','
                                    + IntToStr(TRANSFERENCIA) + ','
                                    + selec + ','
                                    + IntToStr(ModuloBD.qSS_Q1.FieldByName('id_articulo').AsInteger) + ','
                                    + FloatToStr(Punitcompra) + ','
                                    + FloatToStr(ModuloBD.qSS_Q1.FieldByName('cantidad').AsInteger) + ','
                                    + FloatToStr(enstock) + ',' // enstock
                                    + IntToStr(bodegao) + ','
                                    + IntToStr(bodegad) + ','
                                    + IntToStr(bodegao) + ','
                                    + '1,' + Format('%12.2f', [SaldoArt]) + ','
                                    + FloatToStr(ModuloBD.qSS_Q1.FieldByName('cantidad').AsInteger) + ',' // DEBE
                                    + '0,' // HABER
                                    + Format('%12.2f', [SaldoArt * costoart]) + ','
                                    + Format('%12.2f', [CostoArtAnt]) + ','
                                    + Format('%12.2f', [STockArtAnt]) + ','
                                    + Format('%12.2f', [costoart]) + ',1,'''
                                    + '[ELIM NP] ' + nbodegao + ''','''
                                    + nbodegad + ''','
                                    + ''''+ID_COMISION_CENTRALIZADO+''','
                                    + '1)';
                           ModuloBD.qSS_Qrebaje.Close;
                           ModuloBD.qSS_Qrebaje.SQL.Clear;
                           ModuloBD.qSS_Qrebaje.SQL.Add(squery);

                           try

                              ModuloBD.qSS_Qrebaje.ExecSQL

                           except

                              on E: Exception do
                              begin

                                 ModuloBD.qSS_Qrebaje.Close;

                              end;

                           end;

                           // detmvart 2 destino
                           // ingreso en destino - - - - - - - - - - - - - - - - - - - -
                           s := 'update Stock_bodega set subida_cloud=0, cantidad=cantidad-'
                               + FloatToStr(ModuloBD.qSS_Q1.FieldByName('cantidad').AsFloat)
                               +' where id_articulo=' + IntToStr(ModuloBD.qSS_Q1.FieldByName('id_articulo').AsInteger)
                               +' and id_bodega=' + IntToStr(bodegad);
                           ModuloBD.qSS_Qrebaje.Close;
                           ModuloBD.qSS_Qrebaje.SQL.Clear;
                           ModuloBD.qSS_Qrebaje.SQL.Add(s);

                           try

                              ModuloBD.qSS_Qrebaje.ExecSQL;

                           except

                              on E: Exception do
                              begin

                                 ShowMessage(E.ClassName + ' error raised, with message : ' + E.Message);
                                 ModuloBD.qSS_Qrebaje.Close;

                              end;

                           end;

                           SaldoArt := FnSaldoArtBod(ModuloBD.qSS_Q1.FieldByName('id_articulo').AsInteger, bodegad);

                           squery := 'insert into detMovArt (id_mov, id_tipo,nmov, id_articulo,PrecioUnit,cant,'
                                    +'enstock,id_bodega,id_bodOrigen,id_bodDestino,mov,saldo,debe,haber,total,'
                                    +'CostoUnitAnt,StockAnt,costoUnit,id_centroINgreso,borigen,bdestino,id_comision,'
                                    +'centralizado) '
                                    + ' values ('
                                    + newidmov + ','
                                    + IntToStr(TRANSFERENCIA) + ','
                                    + selec + ','
                                    + IntToStr(ModuloBD.qSS_Q1.FieldByName('id_articulo').AsInteger) + ','
                                    + FloatToStr(Punitcompra) + ','
                                    + FloatToStr(ModuloBD.qSS_Q1.FieldByName('cantidad').AsInteger) + ','
                                    + FloatToStr(enstock) + ',' // enstock
                                    + IntToStr(bodegad) + ','
                                    + IntToStr(bodegad) + ','
                                    + IntToStr(bodegao) + ','
                                    + '-1,'
                                    + Format('%12.2f', [SaldoArt]) + ','
                                    + '0,' // DEBE
                                    + FloatToStr(ModuloBD.qSS_Q1.FieldByName('cantidad').AsInteger) + ',' // HABER
                                    + Format('%12.2f', [SaldoArt * costoart]) + ','
                                    + Format('%12.2f', [CostoArtAnt]) + ','
                                    + Format('%12.2f', [STockArtAnt]) + ','
                                    + Format('%12.2f', [costoart]) + ',1,'''
                                    + '[ELIM NP] ' + nbodegao + ''','''
                                    + nbodegad + ''','
                                    + ''''+ID_COMISION_CENTRALIZADO+''','
                                    + '1)';
                           ModuloBD.qSS_Qrebaje.Close;
                           ModuloBD.qSS_Qrebaje.SQL.Clear;
                           ModuloBD.qSS_Qrebaje.SQL.Add(squery);

                           try

                              ModuloBD.qSS_Qrebaje.ExecSQL

                           except

                              on E: Exception do
                              begin

                                 ModuloBD.qSS_Qrebaje.Close;

                              end;

                           end;

                           // BY HSB detalle de transferencia
                           s := 'select c.id_unid_inventario, u.abrev from conversion_unid c, unidad u where c.id_articulo = '
                               +ModuloBD.qSS_Q1.FieldByName('id_articulo').AsString
                               +' and c.id_unid_inventario=u.id_unidad';
                           PQueryADO(ModuloBD.qSS2, s, 'o', '');

                           UnidadMedida := ModuloBD.qSS2.FieldByName('abrev').AsString;

                           s := 'insert into Detalle_transferencia (id_transferencia,id_articulo,cantidad,unid)'
                               +' values (' + newidmovtransfe + ','
                               +ModuloBD.qSS_Q1.FieldByName('id_articulo').AsString + ','
                               +FloatToStr(ModuloBD.qSS_Q1.FieldByName('cantidad').AsFloat) + ','''
                               +trim(UnidadMedida)
                               +''')';
                           ModuloBD.qSS_Qrebaje.Close;
                           ModuloBD.qSS_Qrebaje.SQL.Clear;
                           ModuloBD.qSS_Qrebaje.SQL.Add(s);

                           try

                              ModuloBD.qSS_Qrebaje.ExecSQL

                           except

                              on E: Exception do
                              begin

                                 ModuloBD.qSS_Qrebaje.Close;

                              end;

                           end;

                           ModuloBD.qSS_Q1.Next;

                        end;

                        // BY HSB FOLIO_INVENTARIO
                        insertofolioinventario := false;

                        repeat

                           ModuloBD.qSS_Query1.Close;

                           s := 'insert into folio_inventario (ID_DOCUMENTO,ID_MOV,ID_TIPO_REGISTRO,DESCRIPCION,FECHA) values ('
                               + newidmovtransfe + ',' + newidmov + ','
                               + '20,'
                               + QuotedStr('Transferencia') + ','
                               + QuotedStr(Fechabd(date)) + ')';
                           ModuloBD.qSS_Query1.SQL.Text := s;

                           ModuloBD.qSS_Query1.ExecSQL;

                           ModuloBD.qryexecute.Close;
                           ModuloBD.qryexecute.SQL.Text := 'select ID_DOCUMENTO from folio_inventario where ID_DOCUMENTO='+newidmovtransfe;
                           ModuloBD.qryexecute.Open;

                           if   ModuloBD.qryexecute.recordcount > 0
                           then insertofolioinventario := True;

                        until insertofolioinventario;

                        // BY HSB Operador transaccion de la transferencia
                        id_turno := FnSelectTurno;

                        GetIP(Host, IP, Err);

                        s := ' INSERT INTO operador_transaccion (ID_OPERADOR,LOGIN,ID_TIPO_REGISTRO,'
                            +'N_REGISTRO,FECHA,OBSERVACION,HORA,turno,numero_ip) VALUES ('
                            + idoperadorlogin + ','
                            + '''' + mainform.login + ''','
                            + '17,'
                            + '''' + newidmovtransfe + ''','
                            + '''' + Fechabd(date) + ''','
                            + '''El operador ' + nombreoperador + ' elimino la N Pedido Nº' + selec
                            + ' -  Transferencia ID nº ' + newidmovtransfe + '  ' + nbodegao + '-->' + nbodegad + ''
                            + ''',' + '''' + TimeToStr(time) + ''','
                            + IntToStr(id_turno) + ','
                            + '''' + IP + ''')';
                        ModuloBD.qSS_Q1.Close;
                        ModuloBD.qSS_Q1.SQL.Clear;
                        ModuloBD.qSS_Q1.SQL.Add(s);
                        ModuloBD.qSS_Q1.ExecSQL;

                     end;

                     s := 'update nota_pedido set eliminado=1 where id_pedido='+DBGrid1.DataSource.DataSet.Fields[0].AsString;

                     ModuloBD.qSS_Q1.Close;
                     ModuloBD.qSS_Q1.SQL.Clear;
                     ModuloBD.qSS_Q1.SQL.Add(s);
                     ModuloBD.qSS_Q1.ExecSQL;

                     NombreLog := ExtractFilePath(ParamStr(0)) + 'Backoffice' + DateTimeToStr(date) + '.txt';

                     AssignFile(json, NombreLog);
                         {$I-}

                     append(json);
                        {$I+}

                     if   IOResult <> 0
                     then Rewrite(json);

                     Writeln(json, 'fecha :' + DateToStr(date) + ' Hora :' + TimeToStr(time));
                     Writeln(json, 'Operador ' + mainform.login + ' Elimina nota de pedido N°' + selec);

                     CloseFile(json);

                  end;

               end;

            end;

         end;

      DBGrid1.DataSource.DataSet.GotoBookmark(TempBookmark);

      DBGrid1.DataSource.DataSet.FreeBookmark(TempBookmark);

      DBGrid1.DataSource.DataSet.EnableControls;

      s := 'select t.eliminado,t.id_pedido as PEDIDO, b.nombre as ORIGEN,bb.nombre as DESTINO,t.descripcion,t.observacion,'
         + 't.fecha_ingreso as INGRESO,op.login as INGRESA,(CASE WHEN t.op_autoriza=0 THEN ''PENDIENTE'''
         + ' else ''Autorizada'' END) as AUTORIZA,(CASE WHEN t.estado=0 THEN ''PENDIENTE'' ELSE ''PROCESADA'' END )'
         + ' as ESTADO from nota_pedido t, bodega b,bodega bb,operador op '
         + ' where b.id_bodega=t.bodega_origen and bb.id_bodega=t.bodega_destino and op.ID_OPERADOR=t.op_ingresa and t.eliminado=0';

      qSS_NP.Close;
      qSS_NP.SQL.Clear;
      qSS_NP.SQL.Add(s);
      qSS_NP.Open;

   end;

end;

procedure TFrmNotaPedidoBodega.BtnSalirClick(Sender: TObject);
var
  s: string;
begin

   s := habilita_campos;
   PQueryADO(ModuloBD.qSS_QCierraFn, s, 'e', '');

   Close;

end;

procedure TFrmNotaPedidoBodega.Button1Click(Sender: TObject);
var

   selec, s, etiqueta: string;

begin

   CheckBox1.Checked := false;
   CheckBox2.Checked := false;
   CheckBox3.Checked := false;

   s := 'select t.id_pedido as PEDIDO, b.nombre as ORIGEN,bb.nombre as DESTINO,t.descripcion,'
      + 't.fecha_ingreso as INGRESO,op.login as INGRESA,(CASE WHEN t.op_autoriza=0 THEN ''PENDIENTE'''
      + ' else ''Autorizada'' END) as AUTORIZA,(CASE WHEN t.estado=0 THEN ''PENDIENTE'' ELSE ''PROCESADA'' END )'
      + ' as ESTADO from nota_pedido t, bodega b,bodega bb,operador op '
      + ' where b.id_bodega=t.bodega_origen and bb.id_bodega=t.bodega_destino and op.ID_OPERADOR=t.op_ingresa';
   qSS_NP.Close;
   qSS_NP.SQL.Clear;
   qSS_NP.SQL.Add(s);
   qSS_NP.Open;

   selec := DBGrid1.DataSource.DataSet.FieldByName('pedido').AsString;

   NombreLog := ExtractFilePath(ParamStr(0)) + 'Backoffice' + DateTimeToStr(date) + '.txt';

   AssignFile(json, NombreLog);
      {$I-}
   append(json);
      {$I+}

   if   IOResult <> 0
   then Rewrite(json);

   Writeln(json, 'fecha :' + DateToStr(date) + ' Hora :' + TimeToStr(time));
   Writeln(json, 'Operador edita una nota de pedido N°' + selec);

   CloseFile(json);

   if   selec = 'Pedido'
   then begin

      Application.MessageBox('¡Primero debe seleccionar el artículo!', 'Error',
                             MB_OK + MB_ICONEXCLAMATION);

      exit;

   end;

   s := 'select bodega_origen,bodega_destino,estado,DESCRIPCION from nota_pedido where id_pedido=' + selec;

   Application.CreateForm(TFrmSolicituPedido, FrmSolicituPedido);

   ModuloBD.qSS_Query1.Close;
   ModuloBD.qSS_Query1.SQL.Clear;
   ModuloBD.qSS_Query1.SQL.Add(s);
   ModuloBD.qSS_Query1.Open;

   if   ModuloBD.qSS_Query1.FieldByName('estado').AsString = '0'
   then etiqueta := 'Pendiente';

   if   ModuloBD.qSS_Query1.FieldByName('estado').AsString = '1'
   then etiqueta := 'Autorizada';

   FrmSolicituPedido.Estado.Caption := etiqueta;

   FrmSolicituPedido.bodegao.KeyValue := ModuloBD.qSS_Query1.FieldByName('bodega_origen').AsString;
   FrmSolicituPedido.bodegad.KeyValue := ModuloBD.qSS_Query1.FieldByName('bodega_destino').AsString;

   FrmSolicituPedido.Edit1.Text := ModuloBD.qSS_Query1.FieldByName('descripcion').AsString;

   FrmSolicituPedido.npedido.Text := selec;

   FrmSolicituPedido.ShowModal;

end;

procedure TFrmNotaPedidoBodega.cbx_BodegaDestinoClick(Sender: TObject);
var
   s : string;
begin

   if cbx_BodegaDestino.Text <> '' then begin

      s := 'select t.eliminado, t.id_pedido as PEDIDO, b.nombre as ORIGEN, bb.nombre as DESTINO, t.descripcion, '
         + 't.observacion, t.fecha_ingreso as INGRESO, op.login as INGRESA, '
         + '(CASE WHEN t.op_autoriza=0 THEN ''PENDIENTE'' else ''Autorizada'' END) as AUTORIZA, '
         + '(CASE WHEN t.estado=0 THEN ''PENDIENTE'' ELSE ''PROCESADA'' END ) as ESTADO '
         + 'from nota_pedido t, bodega b, bodega bb, operador op '
         + 'where b.id_bodega=t.bodega_origen and bb.id_bodega=t.bodega_destino and op.ID_OPERADOR=t.op_ingresa and t.eliminado=0 '
         + 'and t.bodega_destino=' + IntToStr(cbx_BodegaDestino.KeyValue);

      qSS_NP.Close;
      qSS_NP.SQL.Clear;
      qSS_NP.SQL.Add(s);
      qSS_NP.Open;

      CheckBox3.Checked := False;

   end;

end;

procedure TFrmNotaPedidoBodega.CheckBox1Click(Sender: TObject);
var

   s, solicitud: String;

begin

   solicitud := '';

   if CheckBox1.Checked = True
   then begin

      CheckBox3.Checked := false;
      CheckBox2.Checked := false;

      if   CheckBox4.Checked
      then solicitud := ' and t.externa=1 ';

      if   CheckBox5.Checked
      then solicitud := ' and t.externa=0 ';

      s := 'select t.eliminado,t.id_pedido as PEDIDO, b.nombre as ORIGEN,bb.nombre as DESTINO,t.descripcion,t.observacion,'
         + 't.fecha_ingreso as INGRESO,op.login as INGRESA,(CASE WHEN t.op_autoriza=0 THEN ''PENDIENTE'''
         + ' else ''Autorizada'' END) as AUTORIZA,(CASE WHEN t.estado=0 THEN ''PENDIENTE'' ELSE ''PROCESADA'' END )'
         + ' as ESTADO from nota_pedido t, bodega b,bodega bb,operador op '
         + ' where b.id_bodega=t.bodega_origen and bb.id_bodega=t.bodega_destino and op.ID_OPERADOR=t.op_ingresa'
         + ' And t.estado=0 and t.eliminado=0';

      qSS_NP.Close;
      qSS_NP.SQL.Clear;
      qSS_NP.SQL.Add(s);

      qSS_NP.Open;

   end;

end;

procedure TFrmNotaPedidoBodega.CheckBox2Click(Sender: TObject);
var

   s, solicitud: String;

begin

   solicitud := '';

   if   CheckBox2.Checked = True
   then begin

      CheckBox1.Checked := false;
      CheckBox3.Checked := false;

      if   CheckBox4.Checked
      then solicitud := ' and t.externa=1 ';

      if   CheckBox5.Checked
      then solicitud := ' and t.externa=0 ';

      s := 'select t.eliminado,t.id_pedido as PEDIDO, b.nombre as ORIGEN,bb.nombre as DESTINO,t.descripcion,t.observacion,'
         + 't.fecha_ingreso as INGRESO,op.login as INGRESA,(CASE WHEN t.op_autoriza=0 THEN ''PENDIENTE'''
         + ' else ''Autorizada'' END) as AUTORIZA,(CASE WHEN t.estado=0 THEN ''PENDIENTE'' ELSE ''PROCESADA'' END )'
         + ' as ESTADO from nota_pedido t, bodega b,bodega bb,operador op '
         + ' where b.id_bodega=t.bodega_origen and bb.id_bodega=t.bodega_destino and op.ID_OPERADOR=t.op_ingresa'
         + ' And t.estado=1 and t.eliminado=0';
      qSS_NP.Close;
      qSS_NP.SQL.Clear;
      qSS_NP.SQL.Add(s);
      qSS_NP.Open;

   end;

end;

procedure TFrmNotaPedidoBodega.CheckBox3Click(Sender: TObject);
var

  s, solicitud: String;

begin

   solicitud := '';

   if   CheckBox3.Checked then begin

      CheckBox1.Checked := false;
      CheckBox2.Checked := false;

      if   CheckBox4.Checked
      then solicitud := ' and t.externa=1 ';

      if   CheckBox5.Checked
      then solicitud := ' and t.externa=0 ';

      s := 'select t.eliminado,t.id_pedido as PEDIDO, b.nombre as ORIGEN,bb.nombre as DESTINO,t.descripcion,t.observacion,'
         + 't.fecha_ingreso as INGRESO,op.login as INGRESA,(CASE WHEN t.op_autoriza=0 THEN ''PENDIENTE'''
         + ' else ''Autorizada'' END) as AUTORIZA,(CASE WHEN t.estado=0 THEN ''PENDIENTE'' ELSE ''PROCESADA'' END )'
         + ' as ESTADO from nota_pedido t, bodega b,bodega bb,operador op '
         + ' where b.id_bodega=t.bodega_origen and bb.id_bodega=t.bodega_destino and op.ID_OPERADOR=t.op_ingresa and t.eliminado=0';

      qSS_NP.Close;
      qSS_NP.SQL.Clear;
      qSS_NP.SQL.Add(s);
      qSS_NP.Open;

      cbx_BodegaDestino.KeyValue := 0;

   end;

end;

procedure TFrmNotaPedidoBodega.CheckBox4Click(Sender: TObject);
var

  s, solicitud: String;

begin

   solicitud := '';

   if   CheckBox4.Checked = True
   then begin

      CheckBox5.Checked := false;
      CheckBox6.Checked := false;

      if   CheckBox1.Checked
      then solicitud := ' and t.estado=0';

      if   CheckBox2.Checked
      then solicitud := ' and t.estado=1';

      s := 'select t.id_pedido as PEDIDO, b.nombre as ORIGEN,bb.nombre as DESTINO,t.descripcion,t.observacion,'
         + 't.fecha_ingreso as INGRESO,op.login as INGRESA,(CASE WHEN t.op_autoriza=0 THEN ''PENDIENTE'''
         + ' else ''Autorizada'' END) as AUTORIZA,(CASE WHEN t.estado=0 THEN ''PENDIENTE'' ELSE ''PROCESADA'' END )'
         + ' as ESTADO from nota_pedido t, bodega b,bodega bb,operador op '
         + ' where b.id_bodega=t.bodega_origen and bb.id_bodega=t.bodega_destino and op.ID_OPERADOR=t.op_ingresa'
         + ' And t.externa=' + solicitud;
      qSS_NP.Close;
      qSS_NP.SQL.Clear;
      qSS_NP.SQL.Add(s);
      qSS_NP.Open;

   end;

end;

procedure TFrmNotaPedidoBodega.CheckBox5Click(Sender: TObject);
var

   s, solicitud: String;

begin

   solicitud := '';

   if   CheckBox5.Checked = True
   then begin

      CheckBox4.Checked := false;
      CheckBox6.Checked := false;

      if   CheckBox1.Checked
      then solicitud := ' and t.estado=0';

      if   CheckBox2.Checked
      then solicitud := ' and t.estado=1';

      s := 'select t.id_pedido as PEDIDO, b.nombre as ORIGEN,bb.nombre as DESTINO,t.descripcion,t.observacion,'
         + 't.fecha_ingreso as INGRESO,op.login as INGRESA,(CASE WHEN t.op_autoriza=0 THEN ''PENDIENTE'''
         + ' else ''Autorizada'' END) as AUTORIZA,(CASE WHEN t.estado=0 THEN ''PENDIENTE'' ELSE ''PROCESADA'' END )'
         + ' as ESTADO from nota_pedido t, bodega b,bodega bb,operador op '
         + ' where b.id_bodega=t.bodega_origen and bb.id_bodega=t.bodega_destino and op.ID_OPERADOR=t.op_ingresa'
         + ' And t.externa=0';
      qSS_NP.Close;
      qSS_NP.SQL.Clear;
      qSS_NP.SQL.Add(s);
      qSS_NP.Open;

   end;

end;

procedure TFrmNotaPedidoBodega.CheckBox6Click(Sender: TObject);
var

   s, solicitud: String;

begin

   solicitud := '';

   if CheckBox6.Checked = True
   then begin

      CheckBox5.Checked := false;
      CheckBox4.Checked := false;

      if   CheckBox1.Checked
      then solicitud := ' and t.estado=0';

      if   CheckBox2.Checked
      then solicitud := ' and t.estado=1';

      s := 'select t.id_pedido as PEDIDO, b.nombre as ORIGEN,bb.nombre as DESTINO,t.descripcion,t.observacion,'
         + 't.fecha_ingreso as INGRESO,op.login as INGRESA,(CASE WHEN t.op_autoriza=0 THEN ''PENDIENTE'''
         + ' else ''Autorizada'' END) as AUTORIZA,(CASE WHEN t.estado=0 THEN ''PENDIENTE'' ELSE ''PROCESADA'' END )'
         + ' as ESTADO from nota_pedido t, bodega b,bodega bb,operador op '
         + ' where b.id_bodega=t.bodega_origen and bb.id_bodega=t.bodega_destino and op.ID_OPERADOR=t.op_ingresa';
      qSS_NP.Close;
      qSS_NP.SQL.Clear;
      qSS_NP.SQL.Add(s);
      qSS_NP.Open;

   end;

end;

procedure TFrmNotaPedidoBodega.DBGrid1DblClick(Sender: TObject);
begin

   Editar.Click;

end;

procedure TFrmNotaPedidoBodega.DBGrid1DrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin

   // BY HSB
   if qSS_NP.FieldByName('ESTADO').AsString = 'PENDIENTE' then begin

      DBGrid1.Canvas.Font.Color := clRed;
      DBGrid1.DefaultDrawColumnCell(Rect, DataCol, Column, State);

   end;

end;

function TFrmNotaPedidoBodega.LastIdMovArt: Integer;
begin

   Result := 0;
   ModuloBD.qSS1.Close;
   ModuloBD.qSS1.SQL.Text := 'select IDENT_CURRENT(' + QuotedStr('movart') + ') as lastid';
   ModuloBD.qSS1.Open;

   Result := ModuloBD.qSS1.FieldByName('lastid').AsInteger;

end;

function TFrmNotaPedidoBodega.LastIdTransfe: Integer;
begin

   Result := 0;
   ModuloBD.qSS1.Close;
   ModuloBD.qSS1.SQL.Text := 'select IDENT_CURRENT(' + QuotedStr('transferencia') + ') as lastid';

   ModuloBD.qSS1.Open;

   Result := ModuloBD.qSS1.FieldByName('lastid').AsInteger;

end;

procedure TFrmNotaPedidoBodega.EditarClick(Sender: TObject);
var

  selec, s, etiqueta, Filtro : string;

  i, j, MaxFila : integer;

  Fila : TStringList;

begin

   selec := DBGrid1.DataSource.DataSet.FieldByName('pedido').AsString;

   // solo se debe validar las notas de pedido sin procesar

   s := 'select  nota_abierta from  nota_pedido  where id_pedido='+selec+' and nota_abierta=1 and estado=0';

   ModuloBD.qSS1.Close;
   ModuloBD.qSS1.SQL.Text:=s;
   ModuloBD.qSS1.Open;

   if ModuloBD.qSS1.RecordCount=1 then begin

      Application.CreateForm(TFrmNotaPedidoAbierta, FrmNotaPedidoAbierta);

      // Limpio las grillas
      for i := 1 to FrmNotaPedidoAbierta.grilla_notaabierta.RowCount-1 do

      for j := 0 to FrmNotaPedidoAbierta.grilla_notaabierta.ColCount-1
      do  FrmNotaPedidoAbierta.grilla_notaabierta.Cells[j,i]  :=  '';

      FrmNotaPedidoAbierta.grilla_notaabierta.RowCount := 2;

      s := 'SELECT np.id_pedido, np.descripcion, FORMAT(np.fecha_ingreso, ''dd-MM-yyyy'') AS fecha, op_ingresa, '
          +'o.NOMBRE, np.NOMBRE_PC_AUTORIZA '
          +'FROM nota_pedido np, operador o '
          +'WHERE np.op_ingresa=o.ID_OPERADOR AND np.estado=0 AND np.NOTA_ABIERTA=1';

      PQueryADO(ModuloBD.qSS1, s, 'o', '');

      MaxFila := 1;

      while not(ModuloBD.qSS1.Eof) do begin

         Fila := TStringList.Create;

         with Fila do begin

            Add(ModuloBD.qSS1.FieldByName('id_pedido').AsString);
            Add(ModuloBD.qSS1.FieldByName('descripcion').AsString);
            Add(ModuloBD.qSS1.FieldByName('nombre').AsString);
            Add(ModuloBD.qSS1.FieldByName('fecha').AsString);
            Add(ModuloBD.qSS1.FieldByName('nombre_pc_autoriza').AsString);

         end;

         FrmNotaPedidoAbierta.grilla_notaabierta.Rows[MaxFila] := Fila;
         FrmNotaPedidoAbierta.grilla_notaabierta.RowCount      := FrmNotaPedidoAbierta.grilla_notaabierta.RowCount+1;

         Fila.Free;

         MaxFila := MaxFila+1;

         ModuloBD.qSS1.Next;

      end;

      for i := 1 to FrmNotaPedidoAbierta.grilla_notaabierta.RowCount - 1 do

      if FrmNotaPedidoAbierta.grilla_notaabierta.Rows[i].Strings[0] <> '' then begin

         FrmNotaPedidoAbierta.grilla_notaabierta.Alignments[0,i] := taCenter;
         FrmNotaPedidoAbierta.grilla_notaabierta.AddCheckBox(5, i, false, false);

      end;

      FrmNotaPedidoAbierta.ShowModal;

      FrmNotaPedidoAbierta.Release;

      //ShowMessage('La Nota de Pedido esta siendo editada por otro equipo.!');

      if   Txt_CambiaEstado.Text = '0'
      then Exit;

   end;

   CheckBox1.Checked := false;
   CheckBox2.Checked := false;
   CheckBox3.Checked := false;

   s := 'update  nota_pedido set nota_abierta=1 where id_pedido=' + selec;

   ModuloBD.qSS1.Close;
   ModuloBD.qSS1.SQL.Text := s;
   ModuloBD.qSS1.ExecSQL;

   selec := DBGrid1.DataSource.DataSet.FieldByName('pedido').AsString;

   NombreLog := ExtractFilePath(ParamStr(0)) + 'Backoffice' + DateTimeToStr(date) + '.txt';

   AssignFile(json, NombreLog);
      {$I-}

   append(json);
      {$I+}

   if   IOResult <> 0
   then Rewrite(json);

   Writeln(json, 'fecha :' + DateToStr(date) + ' Hora :' + TimeToStr(time));
   Writeln(json, 'Operador edita una nota de pedido N°' + selec);

   CloseFile(json);

   if selec = 'Pedido' then begin

      Application.MessageBox('¡Primero debe seleccionar el artículo!', 'Error', MB_OK + MB_ICONEXCLAMATION);
      exit;

   end;

   if   selec = ''
   then exit;

   s := 'select bodega_origen,bodega_destino,id_evento,estado,DESCRIPCION,Observacion from nota_pedido where id_pedido=' + selec;

   Application.CreateForm(TFrmSolicituPedido, FrmSolicituPedido);

   ModuloBD.qSS_Query1.Close;
   ModuloBD.qSS_Query1.SQL.Clear;
   ModuloBD.qSS_Query1.SQL.Add(s);
   ModuloBD.qSS_Query1.Open;

   if   ModuloBD.qSS_Query1.FieldByName('estado').AsString = '0'
   then etiqueta := 'Pendiente';

   if   ModuloBD.qSS_Query1.FieldByName('estado').AsString = '1'
   then etiqueta := 'Autorizada';

   if   ModuloBD.qSS_Query1.FieldByName('id_evento').AsInteger <> NULL
   then FrmSolicituPedido.id_evento := ModuloBD.qSS_Query1.FieldByName('id_evento').AsInteger
   else FrmSolicituPedido.id_evento := -1;

   FrmSolicituPedido.Estado.Caption := etiqueta;

   FrmSolicituPedido.bodegao.KeyValue := ModuloBD.qSS_Query1.FieldByName('bodega_origen').AsString;
   FrmSolicituPedido.bodegad.KeyValue := ModuloBD.qSS_Query1.FieldByName('bodega_destino').AsString;
   FrmSolicituPedido.Edit1.Text       := ModuloBD.qSS_Query1.FieldByName('descripcion').AsString;
   FrmSolicituPedido.Edit2.Text       := ModuloBD.qSS_Query1.FieldByName('observacion').AsString;

   FrmSolicituPedido.npedido.Text := selec;
   FrmSolicituPedido.idproduccion := 0;

   FrmSolicituPedido.ShowModal;

   Filtro := '';

   if   cbx_BodegaDestino.Text <> ''
   then Filtro := ' and t.bodega_destino=' + IntToStr(cbx_BodegaDestino.KeyValue);

   s := 'select t.id_pedido as PEDIDO, b.nombre as ORIGEN, bb.nombre as DESTINO, t.descripcion, t.observacion, '
      + 't.fecha_ingreso as INGRESO,op.login as INGRESA,(CASE WHEN t.op_autoriza=0 THEN ''PENDIENTE'' '
      + 'else ''Autorizada'' END) as AUTORIZA,(CASE WHEN t.estado=0 THEN ''PENDIENTE'' ELSE ''PROCESADA'' END) '
      + 'as ESTADO from nota_pedido t, bodega b,bodega bb,operador op '
      + 'where b.id_bodega=t.bodega_origen and bb.id_bodega=t.bodega_destino and op.ID_OPERADOR=t.op_ingresa and t.eliminado=0 '
     + Filtro;

   qSS_NP.close;
   qSS_NP.sql.Clear;
   qSS_NP.sql.Add(s);
   qSS_NP.open;

   DBGrid1.Refresh;


end;

procedure TFrmNotaPedidoBodega.EPatronChange(Sender: TObject);
var

   s, Estado, solicitud, filtro_cadena: String;

begin

   if   CheckBox1.Checked
   then Estado := ' And t.estado=0';

   if   CheckBox2.Checked
   then Estado := ' And t.estado=1';

   if   CheckBox3.Checked
   then Estado := '';

   if   CheckBox4.Checked
   then solicitud := ' and t.estado=1';

   if   CheckBox5.Checked
   then solicitud := ' and t.estado=0';

   if   CheckBox6.Checked
   then solicitud := '';

   filtro_cadena := '';

   if   EPatron.Text <> ''
   then begin

      if   RadioButton3.Checked = True
      then filtro_cadena := filtro + EPatron.Text;

      if   RadioButton6.Checked = True
      then filtro_cadena := filtro + '''%' + EPatron.Text + '%''';

   end;

   s := 'select t.id_pedido as PEDIDO, b.nombre as ORIGEN,bb.nombre as DESTINO,t.descripcion,t.observacion,'
      + 't.fecha_ingreso as INGRESO,op.login as INGRESA,(CASE WHEN t.op_autoriza=0 THEN ''PENDIENTE'''
      + ' else ''Autorizada'' END) as AUTORIZA,(CASE WHEN t.estado=0 THEN ''PENDIENTE'' ELSE ''PROCESADA'' END )'
      + ' as ESTADO from nota_pedido t, bodega b,bodega bb,operador op '
      + ' where b.id_bodega=t.bodega_origen and bb.id_bodega=t.bodega_destino and op.ID_OPERADOR=t.op_ingresa'
      + '' + filtro_cadena + solicitud + Estado;

   qSS_NP.Close;
   qSS_NP.SQL.Clear;
   qSS_NP.SQL.Add(s);
   qSS_NP.Open;

end;

procedure TFrmNotaPedidoBodega.EPatronKeyPress(Sender: TObject; var Key: Char);
begin

   if   RadioButton3.Checked = True
   then begin

      if   not(Key in ['0' .. '9', #8])
      then Key := #0;

   end;

end;

procedure TFrmNotaPedidoBodega.FormShow(Sender: TObject);
var

   s: string;

begin

   DBGrid1.Options := DBGrid1.Options + [dgMultiSelect];

   // BY HSB
   s := 'select t.eliminado,t.id_pedido as PEDIDO, b.nombre as ORIGEN,bb.nombre as DESTINO,t.descripcion,t.observacion,'
      + 't.fecha_ingreso as INGRESO,op.login as INGRESA,(CASE WHEN t.op_autoriza=0 THEN ''PENDIENTE'''
      + ' else ''Autorizada'' END) as AUTORIZA,(CASE WHEN t.estado=0 THEN ''PENDIENTE'' ELSE ''PROCESADA'' END )'
      + ' as ESTADO from nota_pedido t, bodega b,bodega bb,operador op '
      + ' where b.id_bodega=t.bodega_origen and bb.id_bodega=t.bodega_destino and op.ID_OPERADOR=t.op_ingresa and t.eliminado=0';

   qSS_NP.Close;
   qSS_NP.SQL.Clear;
   qSS_NP.SQL.Add(s);
   qSS_NP.Open;

end;

procedure TFrmNotaPedidoBodega.NuevoClick(Sender: TObject);
var
  s, Filtro: string;
begin

   CheckBox1.Checked := false;
   CheckBox2.Checked := false;
   CheckBox3.Checked := false;

   NombreLog := ExtractFilePath(ParamStr(0)) + 'Backoffice' + DateTimeToStr(date) + '.txt';

   AssignFile(json, NombreLog);
      {$I-}

   append(json);
      {$I+}

   if   IOResult <> 0
   then Rewrite(json);

   Writeln(json, 'fecha :' + DateToStr(date) + ' Hora :' + TimeToStr(time));
   Writeln(json, 'Operador ''' + mainform.login + ''' ingresa una nota de pedido ');

   CloseFile(json);

   Application.CreateForm(TFrmSolicituPedido, FrmSolicituPedido);

   FrmSolicituPedido.Estado.Caption := 'Nueva';
   FrmSolicituPedido.idproduccion   := 0;

   s := 'SELECT top 1 id_bodega, nombre FROM bodega WHERE id_bodega IN (SELECT distinct(id_bodega) FROM articulo) ORDER BY id_bodega';

   PQueryADO(ModuloBD.qSS1, s, 'o', '');

   FrmSolicituPedido.bodegao.KeyValue := ModuloBD.qSS1.FieldByName('id_bodega').AsInteger;

   FrmSolicituPedido.ShowModal;

   Filtro := '';

   if   cbx_BodegaDestino.Text <> ''
   then Filtro := ' and t.bodega_destino=' + IntToStr(cbx_BodegaDestino.KeyValue);

   s := 'select t.id_pedido as PEDIDO, b.nombre as ORIGEN, bb.nombre as DESTINO, t.descripcion, t.observacion, '
      + 't.fecha_ingreso as INGRESO,op.login as INGRESA,(CASE WHEN t.op_autoriza=0 THEN ''PENDIENTE'' '
      + 'else ''Autorizada'' END) as AUTORIZA, (CASE WHEN t.estado=0 THEN ''PENDIENTE'' ELSE ''PROCESADA'' END) '
      + 'as ESTADO from nota_pedido t, bodega b,bodega bb,operador op '
      + 'where b.id_bodega=t.bodega_origen and bb.id_bodega=t.bodega_destino and op.ID_OPERADOR=t.op_ingresa and t.eliminado=0 '
     + Filtro;

   qSS_NP.close;
   qSS_NP.sql.Clear;
   qSS_NP.sql.Add(s);
   qSS_NP.open;

   DBGrid1.Refresh;

end;

procedure TFrmNotaPedidoBodega.RadioButton3Click(Sender: TObject);
begin

   EPatron.Text := '';

   if   RadioButton3.Checked = True
   then begin

      filtro := ' and t.id_pedido=';
      RadioButton6.Checked := false;

   end;

end;

procedure TFrmNotaPedidoBodega.RadioButton6Click(Sender: TObject);
begin

   EPatron.Text := '';

   if   RadioButton6.Checked = True
   then begin

      filtro := ' and t.descripcion Like ';
      RadioButton3.Checked := false;

   end;

end;

end.
