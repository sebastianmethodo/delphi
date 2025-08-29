unit UPuntajes;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Db, DBTables, DBCtrls, ExtCtrls, Buttons, Grids, Aligrid,
  ComCtrls, Tabnotbk, DBGrids;

type
  TfrmPuntajes = class(TForm)
    TAB: TTabbedNotebook;
    lbl_Item: TLabel;
    grp1: TGroupBox;
    lblEditarTipoPuntaje: TLabel;
    lblIDPuntaje: TLabel;
    lblPuntajeDefecto: TLabel;
    txtNombreTipoPuntaje: TEdit;
    Panel1: TPanel;
    Label5: TLabel;
    lblSiEn: TLabel;
    lblProductos: TLabel;
    lblDiasHaVenido: TLabel;
    lblVeces: TLabel;
    lblEntregar1: TLabel;
    lblEntregar2: TLabel;
    lblEntregar3: TLabel;
    lblPuntos1: TLabel;
    lblPuntos2: TLabel;
    lblPuntos3: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    lblPorcentajeIncidencia: TLabel;
    txtPorCantidadItems: TEdit;
    txtPorPesos: TEdit;
    txtPorDias: TEdit;
    txtVeces: TEdit;
    txtFrecuenciaPuntos: TEdit;
    txtPrecioPuntos: TEdit;
    txtItemPuntos: TEdit;
    txtPFrecuencia: TEdit;
    txtPPrecio: TEdit;
    txtPCantidad: TEdit;
    txtPProductos: TEdit;
    Panel2: TPanel;
    lblPorProductos: TLabel;
    lblPorCantidadItems: TLabel;
    lblPorPrecioTotal: TLabel;
    lblPorFrecuencia: TLabel;
    cboCantidadItems: TComboBox;
    cboPrecioTotal: TComboBox;
    txtIDPuntaje: TEdit;
    chkPuntajeDefecto: TCheckBox;
    btnCancelar: TBitBtn;
    btnGrabar: TBitBtn;
    btnNuevo: TBitBtn;
    btnEliminar: TBitBtn;
    G: TStringAlignGrid;
    QTipoPuntaje: TQuery;
    QDetalle: TQuery;
    QParametro: TQuery;
    QClientes: TQuery;
    GProductos: TDBGrid;
    TProductos: TTable;
    DProductos: TDataSource;
    TProductosDESCRIPCION: TStringField;
    TProductosPRECIO1: TFloatField;
    TProductosPRECIO2: TFloatField;
    TProductosPRECIO3: TFloatField;
    TProductosPUNTOS: TIntegerField;
    chkFamilia: TCheckBox;
    QPremios: TQuery;
    TProductosID_FAMILIA: TIntegerField;
    Label4: TLabel;
    GroupBox1: TGroupBox;
    txtBuscar: TEdit;
    BitBtn1: TBitBtn;

    procedure btnNuevoClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnEliminarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnGrabarClick(Sender: TObject);
    procedure txtPorCantidadItemsKeyPress(Sender: TObject; var Key: Char);
    procedure txtPorPesosKeyPress(Sender: TObject; var Key: Char);
    procedure txtPorDiasKeyPress(Sender: TObject; var Key: Char);
    procedure txtVecesKeyPress(Sender: TObject; var Key: Char);
    procedure txtItemPuntosKeyPress(Sender: TObject; var Key: Char);
    procedure txtPrecioPuntosKeyPress(Sender: TObject; var Key: Char);
    procedure txtFrecuenciaPuntosKeyPress(Sender: TObject; var Key: Char);
    procedure txtPProductosKeyPress(Sender: TObject; var Key: Char);
    procedure txtPCantidadKeyPress(Sender: TObject; var Key: Char);
    procedure txtPPrecioKeyPress(Sender: TObject; var Key: Char);
    procedure txtPFrecuenciaKeyPress(Sender: TObject; var Key: Char);
    procedure chkPuntajeDefectoClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure TABClick(Sender: TObject);
    procedure GProductosCellClick(Column: TColumn);
    procedure GProductosKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure chkFamiliaClick(Sender: TObject);
    procedure TProductosPUNTOSSetText(Sender: TField; const Text: String);
    procedure GDblClick(Sender: TObject);
    procedure GKeyPress(Sender: TObject; var Key: Char);
    procedure txtPProductosExit(Sender: TObject);
    procedure txtPCantidadExit(Sender: TObject);
    procedure txtPPrecioExit(Sender: TObject);
    procedure txtPFrecuenciaExit(Sender: TObject);
    procedure txtPorCantidadItemsExit(Sender: TObject);
    procedure txtPorPesosExit(Sender: TObject);
    procedure txtItemPuntosExit(Sender: TObject);
    procedure txtPrecioPuntosExit(Sender: TObject);
    procedure txtFrecuenciaPuntosExit(Sender: TObject);
    procedure txtPorCantidadItemsEnter(Sender: TObject);
    procedure txtPorPesosEnter(Sender: TObject);
    procedure txtItemPuntosEnter(Sender: TObject);
    procedure txtPrecioPuntosEnter(Sender: TObject);
    procedure txtFrecuenciaPuntosEnter(Sender: TObject);
    procedure txtBuscarChange(Sender: TObject);
    procedure txtBuscarExit(Sender: TObject);
    procedure txtBuscarKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure GProductosExit(Sender: TObject);
    procedure txtBuscarEnter(Sender: TObject);

  private
    { Private declarations }
  public
  procedure ActualizarGrilla;
  procedure LlenaGrid(grilla:TStringAlignGrid; Query:TQuery;  medidas:array of integer; cols_derecha: array of integer);

  Function PQuery(var query:TQuery;sql:string;tipo:char;enCasodeError:string):boolean;
  Function EliminaComas(cadena:string):string;
  Procedure SumaHastaCien;
    { Public declarations }
  end;

var
  frmPuntajes: TfrmPuntajes;
  PuntajeDefecto: Integer;

implementation

{$R *.DFM}
//***************************************************************************//
procedure TfrmPuntajes.btnNuevoClick(Sender: TObject);
begin
    //LIMPIA TODO
    lblPuntajeDefecto.Enabled:=True;
    chkPuntajeDefecto.Enabled:=True;
    lblEditarTipoPuntaje.Visible:=true;
    txtNombreTipoPuntaje.Visible:=true;
    txtNombreTipoPuntaje.Text:='';
    txtPorCantidadItems.Text:='';
    txtPorPesos.Text:='';
    txtPorDias.Text:='';
    txtVeces.Text:='';
    txtItemPuntos.Text:='';
    txtPrecioPuntos.Text:='';
    txtFrecuenciaPuntos.Text:='';
    txtPProductos.Text:='';
    txtPCantidad.Text:='';
    txtPPrecio.Text:='';
    txtPFrecuencia.Text:='';
    txtIDPuntaje.Text:='';
    cboCantidadItems.ItemIndex:=-1;
    cboPrecioTotal.ItemIndex:=-1;
    txtNombreTipoPuntaje.Setfocus;
end;
//***************************************************************************//
  //---funcion--
Function TfrmPuntajes.PQuery(var query:TQuery;sql:string;tipo:char;enCasodeError:string):boolean;
var
 arch:textfile;
// q:TQuery;
begin
  Query.SQL.Clear;
  Query.SQL.Add(sql);
  PQuery:=true;
  try
    if tipo='o' then
      Query.Open;
    if tipo='e' then

      Query.ExecSQL;
//    Writeln(arch,'Fecha: '+DateTimeToStr(Now)+' SQL: '+sql);
  except
    on E:EDBEngineError do begin
                                {MessageDlg('El programa ha realizado una operación no válida. Por Favor, notifique a su distribuidor'+chr(VK_RETURN)+
                                           'NO SE PODRÁ REALIZAR CIERRE', mtWarning, [mbOk], 0);}
                                AssignFile(arch,'vigilante.txt');
                                {$i-}
                                append(arch);
                                {$i+}
                                if IOResult<>0 then
                                    Rewrite(arch);
                                Writeln(arch,'************************************************');
                                Writeln(arch,'Fecha: '+DateTimeToStr(Now));
                                Writeln(arch,'Nombre Query: '+query.name);
                                Writeln(arch,'Sentencia: '+sql);
                                Writeln(arch,'');
                                Writeln(arch,'Mensaje Error: ');
                                Writeln(arch,E.message);
                                Writeln(arch,'');
                                Writeln(arch,'Acción Realizada: '+encasodeerror);
                                Writeln(arch,'************************************************');
                                Writeln(arch,'');
                                CloseFile(arch);
                                Pquery:=false;
                               { Query.sql.clear;
                                Query.sql.add('update Conf_sistema set error=true');
                                Query.execsql;}
                               Query.sql.clear;
                               Query.sql.add('insert into Bitacora (fecha,hora,descripcion) values ('
                                 +'"'+ DateToStr(date)+'",'
                                 +'"'+ TimeToStr(time)+'","'
                                 +   EncasodeError+' '+(sql)+'")');
                               //showmessage(query.sql.text);
                               try
                               Query.execsql;
                               except
                               end;

                           end;
  end;

end;
//***************************************************************************//
procedure TfrmPuntajes.btnCancelarClick(Sender: TObject);
begin
   close;
end;
//***************************************************************************//
procedure TfrmPuntajes.btnEliminarClick(Sender: TObject);
var sql : string;
begin
   //VERIFICAR QUE HAY UN TIPO DE PUNTAJE SELECCIONADO
   if txtIdPuntaje.Text='' then
   begin
      Application.MessageBox('¡Primero debe seleccionar el tipo de puntaje!','Error',
      MB_OK+MB_ICONEXCLAMATION);
      G.SetFocus;
      exit;
   end;

   if chkPuntajeDefecto.Checked=True then
   begin
      Application.MessageBox('¡Este tipo de puntaje es por defecto!','Error',
      MB_OK+MB_ICONEXCLAMATION);
      exit;
   end;


   //CONSULTAR SI ES QUE ALGUN CLIENTE TIENE ESTE TIPO DE PUNTAJE,
   //PARA NO BORRARLO
   sql:='select count(*) as cuantos from clientes '
   +'where tipo_puntaje="'+txtIDPuntaje.Text+'"';
   frmPuntajes.PQuery(QClientes,sql,'o','tratando de consultar');
   if (trim(QClientes.FieldByName('cuantos').asstring) <> '') and
   (trim(QClientes.FieldByName('cuantos').asstring) <> '0') then
   begin
      Application.MessageBox(pchar('¡Este tipo de puntaje lo están '
      +'usando '+QClientes.FieldByName('cuantos').asstring+' clientes.'),'Error',
      MB_OK+MB_ICONSTOP);
      exit;
   end;

   if Application.MessageBox('¿Está seguro de eliminar?','Pregunta',
   MB_YESNO+MB_ICONQUESTION)=IDNO then exit;

   //ELIMINAR TIPO DE PUNTAJE EN TABLA TIPO_PUNTAJE
   sql:='delete from tipo_puntaje where id_tipo="'+txtIDPuntaje.text+'"';
   QDetalle.Close;
   frmPuntajes.PQuery(Qdetalle,sql,'e','tratando de borrar');

   //ELIMINAR DETALLE DE PUNTAJE EN TABLA DETALLE_TIPO_PUNTAJE
   sql:='delete from detalle_tipo_puntaje where id_tipo="'+txtIDPuntaje.text+'"';
   QDetalle.close;
   frmPuntajes.PQuery(QDetalle,sql,'e','tratando de borrar');

   //ACTUALIZAR LA GRILLA NUEVAMENTE
   ActualizarGrilla;

   btnNuevoClick(Sender);
   Application.MessageBox('Tipo de puntaje eliminado correctamente','Mensaje',
   MB_OK+MB_ICONINFORMATION);

end;
//***************************************************************************//
procedure TfrmPuntajes.FormActivate(Sender: TObject);
var
  sql:string;
begin
  //CONFIGURACION DE PUNTAJES
  //PUNTAJE POR DEFECTO (ocupamos QParametro para consultar tipo_puntaje)
  if Not QParametro.Eof then
  begin
     PuntajeDefecto:=QParametro.FieldByName('valor').AsInteger;
     sql:='SELECT id_tipo, nombre FROM tipo_puntaje WHERE id_tipo="'+IntToStr(PuntajeDefecto)+'"';
     PQuery(QParametro,sql,'o','Consulta Puntaje Defecto');
     if Not QParametro.Eof then
     begin
      chkPuntajeDefecto.Caption:=QParametro.FieldByName('id_tipo').Asstring+ ' ' + QParametro.FieldByName('nombre').Asstring;
      chkPuntajeDefecto.Checked:=True;
      chkPuntajeDefecto.Enabled:=False;
      lblPuntajeDefecto.Enabled:=False;
     end
     else
     begin
      chkPuntajeDefecto.Caption:='';
      chkPuntajeDefecto.Caption:=G.Cells[0,G.Row]+ ' ' + G.Cells[1,G.Row];
      chkPuntajeDefecto.Checked:=False;
      chkPuntajeDefecto.Enabled:=True;
      lblPuntajeDefecto.Enabled:=True;
     end;
  end;
  //DEJAMOS QParametro COMO ESTABA para cuando se haga clic en la grilla
  sql:='SELECT valor FROM parametro WHERE codigo=16';
  PQuery(QParametro,sql,'o','Consulta parametro');
  ActualizarGrilla;
end;
//**************************************************************************//
procedure TfrmPuntajes.ActualizarGrilla;
var sql : string;
begin
  //llenamos la grilla
  sql:='select id_tipo, nombre from tipo_puntaje';
  PQuery(QTipoPuntaje,sql,'o','Consulta tipos de puntaje');
  LlenaGrid(G, QTipoPuntaje, [50,550], [0]);
end;

//***************************************************************************//
procedure TfrmPuntajes.LlenaGrid(grilla:TStringAlignGrid; Query:TQuery;  medidas:array of integer; cols_derecha: array of integer);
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
//***************************************************************************//
procedure TfrmPuntajes.btnGrabarClick(Sender: TObject);
var
    sql : string;
    maximo : integer;
    modoCantidadItems, modoPrecioTotal : integer;
begin
    //VALIDACION DE DATOS
    // DESCRIPCION TIPO DE PUNTAJE
    if txtNombreTipoPuntaje.Text='' then
    begin
       Application.MessageBox('¡Ingrese el nombre del tipo de puntaje!','Error',
       MB_OK+MB_ICONEXCLAMATION);
       txtNombreTipoPuntaje.Setfocus;
       exit;
    end;
    //VALIDACION DE MODOS 'CADA' Y 'AL ALCANZAR'(COMBOS)
    if cboCantidadItems.Text='' then
    begin
       Application.MessageBox('¡Seleccione el modo (Cada o Al Alcanzar) en '
       +'configuración de '
       +'puntajes por cantidad de items!','Error',MB_OK+MB_ICONEXCLAMATION);
       cboCantidadItems.Setfocus;
       exit;
    end;
    if cboPrecioTotal.Text='' then
    begin
       Application.MessageBox('¡Seleccione el modo (Cada o Al Alcanzar) en '
       +'configuración de '
       +'puntajes por precio total!','Error',MB_OK+MB_ICONEXCLAMATION);
       cboPrecioTotal.Setfocus;
       exit;
    end;
    // CONFIG. DE PUNTAJES POR PRODUCTOS
    if txtPProductos.Text='' then
    begin
       Application.MessageBox('¡Ingrese el porcentaje en configuración de '
       +'puntajes por productos!','Error',MB_OK+MB_ICONEXCLAMATION);
       txtPProductos.Setfocus;
       exit;
    end;
    // CONFIG. DE PUNTAJES POR CANTIDAD DE ITEMS
    if (txtPorCantidadItems.Text='') Or (StrToInt(EliminaComas(txtPorCantidadItems.Text)) < 1) then
    begin
       Application.MessageBox('¡Ingrese n cantidad de productos en '
       +'configuración de puntajes por cantidad de items!','Error',
       MB_OK+MB_ICONEXCLAMATION);
       txtPorCantidadItems.Setfocus;
       exit;
    end;
    if txtItemPuntos.Text='' then
    begin
       Application.MessageBox('¡Ingrese Nº de puntos en configuración de '
       +'puntajes por cantidad de items!','Error',
       MB_OK+MB_ICONEXCLAMATION);
       txtItemPuntos.Setfocus;
       exit;
    end;
    if txtPCantidad.Text='' then
    begin
       Application.MessageBox('¡Ingrese el porcentaje en configuración de '
       +'puntajes por cantidad de items!','Error',MB_OK+MB_ICONEXCLAMATION);
       txtPCantidad.Setfocus;
       exit;
    end;
    // CONFIG. DE PUNTAJES POR PRECIO TOTAL
    if (txtPorPesos.Text='') Or (StrToInt(EliminaComas(txtPorPesos.Text)) < 1) then
    begin
       Application.MessageBox('¡Ingrese cantidad de pesos en configuración de '
       +'puntajes por precio total!','Error',MB_OK+MB_ICONEXCLAMATION);
       txtPorPesos.Setfocus;
       exit;
    end;
    if txtPrecioPuntos.Text='' then
    begin
       Application.MessageBox('¡Ingrese Nº de puntos en configuración de '
       +'puntajes por precio total!','Error',MB_OK+MB_ICONEXCLAMATION);
       txtPrecioPuntos.Setfocus;
       exit;
    end;
    if txtPPrecio.Text='' then
    begin
       Application.MessageBox('¡Ingrese el porcentaje en configuración de '
       +'puntajes por precio total!','Error',MB_OK+MB_ICONEXCLAMATION);
       txtPPrecio.Setfocus;
       exit;
    end;
    // CONFIG. DE PUNTAJES POR FRECUENCIA
    if (txtPorDias.Text='') Or (StrToInt(txtPorDias.Text) < 1) then
    begin
       Application.MessageBox('¡Ingrese la cantidad de días en configuración de '
       +'puntajes por frecuencia!','Error',MB_OK+MB_ICONEXCLAMATION);
       txtPorDias.Setfocus;
       exit;
    end;
    if txtVeces.Text='' then
    begin
       Application.MessageBox('¡Ingrese la cantidad de veces en configuración de '
       +'puntajes por frecuencia!','Error',MB_OK+MB_ICONEXCLAMATION);
       txtVeces.Setfocus;
       exit;
    end;
    if txtFrecuenciaPuntos.Text='' then
    begin
       Application.MessageBox('¡Ingrese Nº de puntos en configuración de '
       +'puntajes por frecuencia!','Error',MB_OK+MB_ICONEXCLAMATION);
       txtFrecuenciaPuntos.Setfocus;
       exit;
    end;
    if txtPFrecuencia.Text='' then
    begin
       Application.MessageBox('¡Ingrese el porcentaje en configuración de '
       +'puntajes por frecuencia!','Error',MB_OK+MB_ICONEXCLAMATION);
       txtPFrecuencia.Setfocus;
       exit;
    end;

    //VALIDAR PORCENTAJES DE 0 A 100
    if (StrToInt(txtPProductos.text)<0) or (StrToInt(txtPProductos.text)>100) then
    begin
       Application.MessageBox('¡Ingrese un porcentaje válido!','Error',
       +MB_OK+MB_ICONEXCLAMATION);
       txtPProductos.Setfocus;
       exit;
    end;
    if (StrToInt(txtPCantidad.text)<0) or (StrToInt(txtPCantidad.text)>100) then
    begin
       Application.MessageBox('¡Ingrese un porcentaje válido!','Error',
       +MB_OK+MB_ICONEXCLAMATION);
       txtPCantidad.Setfocus;
       exit;
    end;
    if (StrToInt(txtPPrecio.text)<0) or (StrToInt(txtPPrecio.text)>100) then
    begin
       Application.MessageBox('¡Ingrese un porcentaje válido!','Error',
       +MB_OK+MB_ICONEXCLAMATION);
       txtPPrecio.Setfocus;
       exit;
    end;
    if (StrToInt(txtPFrecuencia.text)<0) or (StrToInt(txtPFrecuencia.text)>100) then
    begin
       Application.MessageBox('¡Ingrese un porcentaje válido!','Error',
       +MB_OK+MB_ICONEXCLAMATION);
       txtPFrecuencia.Setfocus;
       exit;
    end;

    //VALIDAR SUMA DE PORCENTAJES
    if StrToInt(txtPProductos.Text) + StrToInt(txtPCantidad.Text)+
    StrToInt(txtPPrecio.Text)+StrToInt(txtPFrecuencia.Text)<>100 then
    begin
       Application.MessageBox('¡La suma de porcentajes debe ser = 100!','Error',
       +MB_OK+MB_ICONEXCLAMATION);
       exit;
    end;
    //GUARDAR MODOS EN VARIABLES (POR CANTIDAD DE ITEMS)
    if cboCantidadItems.ItemIndex=0 then
       modoCantidadItems:=1
    else
       modoCantidadItems:=2;

    //GUARDAR MODOS EN VARIABLES (POR PRECIO TOTAL)
    if cboPrecioTotal.ItemIndex=0 then
       modoPrecioTotal:=1
    else
       modoPrecioTotal:=2;

    //PROCESO DE GRABACION
    //SI VAMOS A ACTUALIZAR, BORRAMOS EL REGISTRO COMPLETO (PARA ASEGURARNOS)
    if txtIDPuntaje.Text<>'' then //ACTUALIZACION
    begin
       //BORRAMOS REGISTRO COMPLETO PARA ASEGURARNOS
       //DETALLE_TIPO_PUNTAJE
       sql:='DELETE FROM detalle_tipo_puntaje WHERE id_tipo="'+txtIDPuntaje.text+'"';
       PQuery(QDetalle,sql,'e','Borrando detalle tipo puntaje');
       //TIPO_PUNTAJE
       sql:='DELETE FROM tipo_puntaje WHERE id_tipo="'+txtIDPuntaje.text+'"';
       PQuery(QDetalle,sql,'e','Borrando tipo puntaje');
    end;
    if txtIDPuntaje.Text='' then //INSERCION
    begin
       //SACAR ID MAXIMO
       sql:='select max(id_tipo) as maximo from tipo_puntaje';
       PQuery(QTipoPuntaje,sql,'o','tratando de consultar');

       txtIDPuntaje.Text:=QTipoPuntaje.Fieldbyname('maximo').asstring;

       If trim(txtIDPuntaje.Text)='' then begin
         txtIDPuntaje.Text:='1';
         maximo:=1;
       end else begin
         maximo:=StrToInt(txtIDPuntaje.Text)+1;
         txtIdPuntaje.Text:=IntToStr(maximo);
       end;


    end;

    //GRABAR PUNTAJE POR DEFECTO
    sql:='UPDATE parametro set valor="'+IntToStr(PuntajeDefecto)+'" WHERE codigo=16';
    Pquery(QParametro,sql,'e','Grabando puntaje defecto');

    //GRABAR TIPO PUNTAJE
    sql:='insert into tipo_puntaje (id_tipo,nombre) values'
    +'("'+txtIDPuntaje.Text+'","'+Trim(txtNombreTipoPuntaje.Text)+'")';
    PQuery(QTipoPuntaje,sql,'e','tratando de grabar');

    //GRABAR DETALLE DE TIPO DE PUNTAJE
    //CONFIGURACION DE PUNTAJES POR PRODUCTOS
    sql:='insert into detalle_tipo_puntaje (id_tipo,factor, descripcion,'
    +'porciento) values'
    +'("'+txtIDPuntaje.Text+'","1","Por Producto","'+Trim(txtPProductos.Text)+'")';
    PQuery(QDetalle,sql,'e','tratando de grabar');

    //CONFIGURACION DE PUNTAJES POR CANTIDAD DE ITEMS
    sql:='insert into detalle_tipo_puntaje (id_tipo,factor, descripcion,'
    +'valor1,puntos,modo,porciento) values'
    +'("'+txtIDPuntaje.Text+'","2","Por Cant Items",'
    +'"'+Trim(EliminaComas(txtPorCantidadItems.Text))+'","'+Trim(EliminaComas(txtItemPuntos.Text))+'",'
    +'"'+IntToStr(ModoCantidadItems)+'","'+Trim(txtPCantidad.Text)+'")';
    PQuery(QDetalle,sql,'e','tratando de grabar');

    //CONFIGURACION DE PUNTAJES POR PRECIO TOTAL
    sql:='insert into detalle_tipo_puntaje (id_tipo,factor, descripcion,'
    +'valor1,puntos,modo,porciento) values'
    +'("'+txtIDPuntaje.Text+'","3","Por Precio Total",'
    +'"'+Trim(EliminaComas(txtPorPesos.Text))+'","'+Trim(EliminaComas(txtPrecioPuntos.Text))+'",'
    +'"'+IntToStr(ModoPrecioTotal)+'","'+Trim(txtPPrecio.Text)+'")';
    PQuery(QDetalle,sql,'e','tratando de grabar');

    //CONFIGURACION DE PUNTAJES POR FRECUENCIA
    sql:='insert into detalle_tipo_puntaje (id_tipo,factor, descripcion,'
    +'valor1,valor2,puntos,porciento) values'
    +'("'+txtIDPuntaje.Text+'","4","Por Frecuencia",'
    +'"'+Trim(txtPorDias.Text)+'","'+Trim(txtVeces.Text)+'",'
    +'"'+Trim(EliminaComas(txtFrecuenciaPuntos.Text))+'",'
    +'"'+Trim(txtPFrecuencia.Text)+'")';
    PQuery(QDetalle,sql,'e','tratando de grabar');

    ActualizarGrilla;
    Application.MessageBox('Datos grabados correctamente','Mensaje',
    +MB_OK+MB_ICONINFORMATION);
end;
//***************************************************************************//
procedure TfrmPuntajes.txtPorCantidadItemsKeyPress(Sender: TObject;
  var Key: Char);
begin
  if not(ord(key)in[48..57,8])then
     key:=chr(0);
end;
//***************************************************************************//
procedure TfrmPuntajes.txtPorPesosKeyPress(Sender: TObject; var Key: Char);
begin
   if not(ord(key)in[48..57,8])then
      key:=chr(0);
end;
//***************************************************************************//
procedure TfrmPuntajes.txtPorDiasKeyPress(Sender: TObject; var Key: Char);
begin
  if not(ord(key)in[48..57,8])then
    key:=chr(0);
end;
//***************************************************************************//
procedure TfrmPuntajes.txtVecesKeyPress(Sender: TObject; var Key: Char);
begin
  if not(ord(key)in[48..57,8])then
    key:=chr(0);
end;
//***************************************************************************//
procedure TfrmPuntajes.txtItemPuntosKeyPress(Sender: TObject;
  var Key: Char);
begin
  if not(ord(key)in[48..57,8])then
    key:=chr(0);
end;
//***************************************************************************//
procedure TfrmPuntajes.txtPrecioPuntosKeyPress(Sender: TObject;
  var Key: Char);
begin
  if not(ord(key)in[48..57,8])then
    key:=chr(0);
end;
//***************************************************************************//
procedure TfrmPuntajes.txtFrecuenciaPuntosKeyPress(Sender: TObject;
  var Key: Char);
begin
  if not(ord(key)in[48..57,8])then
    key:=chr(0);
end;
//***************************************************************************//
procedure TfrmPuntajes.txtPProductosKeyPress(Sender: TObject;
  var Key: Char);
begin
  if not(ord(key)in[48..57,8])then
    key:=chr(0);
end;
//***************************************************************************//
procedure TfrmPuntajes.txtPCantidadKeyPress(Sender: TObject;
  var Key: Char);
begin
  if not(ord(key)in[48..57,8])then
    key:=chr(0);
end;
//***************************************************************************//
procedure TfrmPuntajes.txtPPrecioKeyPress(Sender: TObject; var Key: Char);
begin
  if not(ord(key)in[48..57,8])then
    key:=chr(0);
end;
//***************************************************************************//
procedure TfrmPuntajes.txtPFrecuenciaKeyPress(Sender: TObject;
  var Key: Char);
begin
  if not(ord(key)in[48..57,8])then
    key:=chr(0);
end;
//***************************************************************************//
procedure TfrmPuntajes.chkPuntajeDefectoClick(Sender: TObject);
begin
    if chkPuntajeDefecto.Checked=True then
    begin
       if(G.Cells[0,G.Row])<>'' then
          PuntajeDefecto:=StrToInt(G.Cells[0,G.Row]);
    end;
end;
//***************************************************************************//
procedure TfrmPuntajes.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (TProductos.State=dsEdit) or (TProductos.State=dsInsert) then
  begin
    TProductos.Post;
    Application.ProcessMessages;
  end;
  TProductos.Close;
end;
//***************************************************************************//
procedure TfrmPuntajes.TABClick(Sender: TObject);
begin
 if TAB.PageIndex=1 then
 begin
    TProductos.Active:=True;
    //CONFIGURACION DE PRODUCTOS
    GProductos.Columns[0].Color:=clSilver;
    GProductos.Columns[1].Color:=clSilver;
    GProductos.Columns[2].Color:=clSilver;
    GProductos.Columns[3].Color:=clSilver;

    TStringGrid(GProductos).Col:=5;
    TStringGrid(GProductos).Row:=1;
    TStringGrid(GProductos).Setfocus;
 end
 else
    TProductos.Active:=False;
end;
//***************************************************************************//
procedure TfrmPuntajes.GProductosCellClick(Column: TColumn);
var x:string;
begin
  if TStringGrid(GProductos).Col<>5 then
  begin
     TStringGrid(GProductos).Col:=5;  //Columna
     TStringGrid(GProductos).SetFocus;
  end;
end;
//***************************************************************************//
procedure TfrmPuntajes.GProductosKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if TProductos.State=dsInsert then
  begin
    TProductos.Cancel;
  end;

  if TStringGrid(GProductos).Col<>5 then
  begin
    TStringGrid(GProductos).Col:=5;  //Columna
    TStringGrid(GProductos).SetFocus;
  end;
end;
//***************************************************************************//
procedure TfrmPuntajes.chkFamiliaClick(Sender: TObject);
var sql:string;
begin
    //CHEQUED = TRUE
    if chkFamilia.Checked=True then
    begin
      //BUSCAMOS EL ID_FAMILIA QUE CORRESPONDE A LOS PREMIOS
      sql:='SELECT id_familia FROM familia WHERE descripcion="PREMIOS"';
      PQuery(QPremios,sql,'o','Tratando de consultar familia premios');
      If Not QPremios.eof then
      begin
        QPremios.First;
        TProductos.Filter:='ID_FAMILIA='+QPremios.FieldByName('id_familia').AsString;
        TProductos.Filtered:=True;
      end
      else
      begin
        Application.MessageBox('¡No Existe Familia de Premios!','Mensaje',
        +MB_OK+MB_ICONERROR);
        chkFamilia.Checked:=False;
      end;
    end;

    //CHEQUED = FALSE
    if chkFamilia.Checked=False then
       TProductos.Filtered:=False;

end;
//***************************************************************************//
procedure TfrmPuntajes.TProductosPUNTOSSetText(Sender: TField;
  const Text: String);
var
  I, code:integer;
begin
  //VALIDACION SI ES QUE BORRA EL PUNTAJE
  Val(Text, I, Code);
  if Code<>0 then
  begin
    Sender.AsInteger:=0;
    Exit;
  end;

  if (StrToInt(Text)>65000) or (StrToInt(Text)<0) then
    Application.MessageBox('¡El rango de puntos es entre 0 y 65000!','Error',
    +MB_OK+MB_ICONERROR)
  else
    Sender.AsInteger:=StrToInt(Text);
end;
//***************************************************************************//
procedure TfrmPuntajes.GDblClick(Sender: TObject);
var sql:string;
begin
    btnNuevoClick(Sender);
   lblEditarTipoPuntaje.Visible:=True;
   txtNombreTipoPuntaje.Visible:=True;
   txtNombreTipoPuntaje.Text:=G.Cells[1,G.Row];
   txtNombreTipoPuntaje.Setfocus;
   txtIDPuntaje.text:=G.Cells[0,G.Row];

   sql:='select factor,descripcion,valor1,valor2,puntos,modo,porciento '
   +'from detalle_tipo_puntaje '
   +'where id_tipo="'+G.Cells[0,G.Row]+'"'
   +'order by factor asc';
   PQuery(QDetalle,sql,'o','Tratando de consultar');

   //TIPO PUNTAJE POR DEFECTO
   sql:='SELECT valor FROM parametro WHERE codigo=16';
   Pquery(QParametro,sql,'o','Consultando valor de tabla parametro');
   if QParametro.FieldByName('valor').AsString = G.Cells[0,G.Row] then
   begin
      chkPuntajeDefecto.Caption:=G.Cells[0,G.Row]+ ' ' + G.Cells[1,G.Row];
      chkPuntajeDefecto.Checked:=True;
   end
   else
   begin
      chkPuntajeDefecto.Caption:='';
      chkPuntajeDefecto.Caption:=G.Cells[0,G.Row]+ ' ' + G.Cells[1,G.Row];
      chkPuntajeDefecto.Checked:=False;
   end;
   
   //CASILLAS POR PRODUCTOS
   if Not QDetalle.EOF then
   begin
      //QDetalle.First;
      txtPProductos.Text:=QDetalle.FieldByName('porciento').asstring;
   end;
   //CASILLAS POR CANTIDAD DE ITEMS
   QDetalle.Next;
   if Not QDetalle.EOF then
   begin
      txtPorCantidadItems.Text:=QDetalle.FieldByName('valor1').asstring;
      txtItemPuntos.Text:=QDetalle.FieldByname('puntos').asstring;
      txtPCantidad.Text:=QDetalle.FieldByName('porciento').asstring;
      if QDetalle.FieldByName('modo').asstring='1' then
         cboCantidadItems.ItemIndex:=0
      else
         cboCantidadItems.ItemIndex:=1;
   end;

   //CASILLAS POR PRECIO TOTAL
   QDetalle.Next;
   if Not QDetalle.EOF then
   begin
      txtPorPesos.Text:=QDetalle.FieldByName('valor1').asstring;
      txtPrecioPuntos.Text:=QDetalle.FieldByname('puntos').asstring;
      txtPPrecio.Text:=QDetalle.FieldByName('porciento').asstring;
      if QDetalle.FieldByName('modo').asstring='1' then
         cboPrecioTotal.ItemIndex:=0
      else
         cboPrecioTotal.ItemIndex:=1;
   end;

   //CASILLAS POR FRECUENCIA
   QDetalle.Next;
   if Not QDetalle.EOF then
   begin
      txtPorDias.Text:=QDetalle.FieldByName('valor1').asstring;
      txtVeces.Text:=QDetalle.FieldByname('valor2').asstring;
      txtFrecuenciaPuntos.Text:=QDetalle.FieldByname('puntos').asstring;
      txtPFrecuencia.Text:=QDetalle.FieldByName('porciento').asstring;
   end;

   //FORMATEAR NUMEROS
   txtPorCantidadItemsExit(Sender);
   txtPorPesosExit(Sender);
   txtItemPuntosExit(Sender);
   txtPrecioPuntosExit(Sender);
   txtFrecuenciaPuntosExit(Sender);

end;
//***************************************************************************//
procedure TfrmPuntajes.GKeyPress(Sender: TObject; var Key: Char);
begin
  if ord(key)=13 then
    GDblClick(Sender);
end;
//***************************************************************************//
procedure TfrmPuntajes.txtPProductosExit(Sender: TObject);
begin
  SumaHastaCien;
end;
//***************************************************************************//
procedure TfrmPuntajes.txtPCantidadExit(Sender: TObject);
begin
  SumaHastaCien;
end;
//***************************************************************************//
procedure TfrmPuntajes.txtPPrecioExit(Sender: TObject);
begin
  SumaHastaCien;
end;
//***************************************************************************//
procedure TfrmPuntajes.txtPFrecuenciaExit(Sender: TObject);
begin
  SumaHastaCien;
end;
//***************************************************************************//
procedure TfrmPuntajes.txtPorCantidadItemsExit(Sender: TObject);
begin
  if txtPorCantidadItems.Text<>'' then
    txtPorCantidadItems.Text:=Trim(Format('%12m', [StrToFloat(txtPorCantidadItems.Text)]));
end;
//***************************************************************************//
procedure TfrmPuntajes.txtPorPesosExit(Sender: TObject);
begin
  if txtPorPesos.Text<>'' then
    txtPorPesos.Text:=Trim(Format('%12m', [StrToFloat(txtPorPesos.Text)]));
end;
//***************************************************************************//
procedure TfrmPuntajes.txtItemPuntosExit(Sender: TObject);
begin
  if txtItemPuntos.Text<>'' then
    txtItemPuntos.Text:=Trim(Format('%12m', [StrToFloat(txtItemPuntos.Text)]));
end;
//***************************************************************************//
procedure TfrmPuntajes.txtPrecioPuntosExit(Sender: TObject);
begin
  if txtPrecioPuntos.Text<>'' then
    txtPrecioPuntos.Text:=Trim(Format('%12m', [StrToFloat(txtPrecioPuntos.Text)]));
end;
//***************************************************************************//
procedure TfrmPuntajes.txtFrecuenciaPuntosExit(Sender: TObject);
begin
  if txtFrecuenciaPuntos.Text<>'' then
    txtFrecuenciaPuntos.Text:=Trim(Format('%12m', [StrToFloat(txtFrecuenciaPuntos.Text)]));
end;
//***************************************************************************//
procedure TfrmPuntajes.txtPorCantidadItemsEnter(Sender: TObject);
begin
  if txtPorCantidadItems.Text<>'' then
    txtPorCantidadItems.Text:=EliminaComas(txtPorCantidadItems.Text);
end;
//***************************************************************************//
procedure TfrmPuntajes.txtPorPesosEnter(Sender: TObject);
begin
  if txtPorPesos.Text<>'' then
    txtPorPesos.Text:=EliminaComas(txtPorPesos.Text);
end;
//***************************************************************************//
procedure TfrmPuntajes.txtItemPuntosEnter(Sender: TObject);
begin
   if txtItemPuntos.Text<>'' then
     txtItemPuntos.Text:=EliminaComas(txtItemPuntos.Text);
end;
//***************************************************************************//
procedure TfrmPuntajes.txtPrecioPuntosEnter(Sender: TObject);
begin
   if txtPrecioPuntos.Text<>'' then
     txtPrecioPuntos.Text:=EliminaComas(txtPrecioPuntos.Text);
end;
//***************************************************************************//
procedure TfrmPuntajes.txtFrecuenciaPuntosEnter(Sender: TObject);
begin
   if txtFrecuenciaPuntos.Text<>'' then
    txtFrecuenciaPuntos.Text:=EliminaComas(txtFrecuenciaPuntos.Text);
end;
//***************************************************************************//
function TfrmPuntajes.EliminaComas(cadena:string):string;
var
  i:integer;
  cade:string;
begin
  cade:='';
  for i:=1 to Length(Trim(cadena)) do
    if copy(Trim(cadena),i,1)<>',' then
      cade:=Trim(cade)+copy(Trim(cadena),i,1);
  Result:=Trim(cade);
end;
//***************************************************************************//
procedure TfrmPuntajes.SumaHastaCien;
var
  suma:integer;
  cantVacia:integer;
  a,b,c,d:integer;
begin
  suma:=0;
  cantVacia:=0;
  if (txtPProductos.Text  <>'')  then suma:=suma+StrToInt(txtPProductos.Text)  else cantVacia:=cantVacia+1;
  if (txtPCantidad.Text   <>'')  then suma:=suma+StrToInt(txtPCantidad.Text)   else cantVacia:=cantVacia+1;
  if (txtPPrecio.Text     <>'')  then suma:=suma+StrToInt(txtPPrecio.Text)     else cantVacia:=cantVacia+1;
  if (txtPFrecuencia.Text  <>'')  then suma:=suma+StrToInt(txtPFrecuencia.Text) else cantVacia:=cantVacia+1;

  if cantVacia<>1 then Exit;

  if txtPProductos.Text='' then txtPProductos.Text:=IntToStr(100-suma);
  if txtPCantidad.Text='' then txtPCantidad.Text:=IntToStr(100-suma);
  if txtPPrecio.Text='' then txtPPrecio.Text:=IntToStr(100-suma);
  if txtPFrecuencia.Text='' then txtPFrecuencia.Text:=IntToStr(100-suma);
end;
//***************************************************************************//
procedure TfrmPuntajes.txtBuscarChange(Sender: TObject);
begin
  TProductos.Filtered:=true;
  TProductos.Filter:='Descripcion='+#39+txtBuscar.Text+'*'+#39;
end;
//***************************************************************************//
procedure TfrmPuntajes.txtBuscarExit(Sender: TObject);
begin
   if txtBuscar.Text <> '' then
  begin
    TProductos.Filtered:=true;
    TProductos.Filter:='Descripcion='+#39+txtBuscar.Text+'*'+#39;
  end
  else
    TProductos.Filtered:=False;
end;
//***************************************************************************//
procedure TfrmPuntajes.txtBuscarKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
    GProductos.SetFocus;
end;
//***************************************************************************//
procedure TfrmPuntajes.GProductosExit(Sender: TObject);
begin
  if (TProductos.State=dsEdit) or (TProductos.State=dsInsert) then
  begin
    TProductos.Post;
    Application.ProcessMessages;
  end;
end;
//***************************************************************************//
procedure TfrmPuntajes.txtBuscarEnter(Sender: TObject);
begin
  chkFamilia.Checked:=False;
end;
//***************************************************************************//
end.
