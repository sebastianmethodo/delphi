unit UFrmMrecetas;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UFrmMtpl, Menus, Grids, StdCtrls, Buttons, ExtCtrls, Db,
  DBGrids, math,DecGral, shared, ufrmutilitarios, Gauges, ComCtrls,
  Vcl.Imaging.pngimage,
  Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, cxButtons;

type
  TFrmMRecetas = class(TFrmMtpl)

    DBList: TDBGrid;
    DataSource1: TDataSource;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    Ayuda1: TMenuItem;
    EstableceCostos: TBitBtn;
    PanelCostoRecetas: TPanel;
    GroupBox3: TGroupBox;
    StatusBar1: TStatusBar;
    barra: TGauge;
    Image1: TImage;
    qSS_Query1: TADOQuery;
    tSSRecetaT: TADOTable;
    qSS_Query1ID_RECETA: TIntegerField;
    qSS_Query1NOMBRE: TWideStringField;
    qSS_Query1DESCRIPCION: TWideStringField;
    qSS_Query1FCREACION: TDateField;
    qSS_Query1FMODIFICACION: TDateField;
    qSS_Query1porciones: TBCDField;
    qSS_Query1costoporcion: TBCDField;
    qSS_Query1DESC1: TWideStringField;
    qSS_Query1precio: TBCDField;
    qSS_Query1VARIACION_COSTO: TBCDField;
    qSS_Query1COSTO_INICIAL: TBCDField;
    qSS_Query1stock: TIntegerField;
    qSS_Query1PRODUCCION: TIntegerField;
    qSS_Query1subida_cloud: TIntegerField;
    qSS_Query1ELIMINADO: TIntegerField;
    tSSRecetaTID_RECETA: TIntegerField;
    tSSRecetaTNOMBRE: TWideStringField;
    tSSRecetaTDESCRIPCION: TWideStringField;
    tSSRecetaTFCREACION: TDateField;
    tSSRecetaTFMODIFICACION: TDateField;
    tSSRecetaTporciones: TBCDField;
    tSSRecetaTcostoporcion: TBCDField;
    tSSRecetaTDESC1: TWideStringField;
    tSSRecetaTprecio: TBCDField;
    tSSRecetaTVARIACION_COSTO: TBCDField;
    tSSRecetaTCOSTO_INICIAL: TBCDField;
    tSSRecetaTstock: TIntegerField;
    tSSRecetaTPRODUCCION: TIntegerField;
    tSSRecetaTsubida_cloud: TIntegerField;
    tSSRecetaTELIMINADO: TIntegerField;
    chkrancho: TCheckBox;
    chkproduccion: TCheckBox;
    procedure FormActivate(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure NuevoClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure DBListDblClick(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure EPatronChange(Sender: TObject);
    procedure EPatronExit(Sender: TObject);
    procedure DBListKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure EPatronKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Ayuda1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure EstableceCostosClick(Sender: TObject);
    procedure Image1Click(Sender: TObject);
    procedure chkranchoClick(Sender: TObject);
    procedure chkproduccionClick(Sender: TObject);

  private
    procedure AplicarFiltros;
  public
    { Public declarations }
  end;

var

  FrmMRecetas: TFrmMRecetas;
  Habilita: Boolean;

implementation

uses DmBD, UFrmERecetas, UReceta, UFrmMArticulos, Main, UFrmConsumodirecto;

{$R *.DFM}

Procedure ValidaConexion;
var
  s: String;
Begin
  s := 'select conex_cloud from conf_sistema';
  ModuloBD.qSS_Q3.Close;
  ModuloBD.qSS_Q3.SQL.Clear;
  ModuloBD.qSS_Q3.SQL.Add(s);
  ModuloBD.qSS_Q3.Open;

  if ModuloBD.qSS_Q3.FieldByName('conex_cloud').AsInteger = 1 then
  begin
    Application.Title := 'Aviso';
    ShowMessage('Conexión cloud reestablecida' + chr(13) +
      'Debe crear las RECETAS desde la Web.');
    Habilita := False;
  end;
End;

procedure TFrmMRecetas.FormActivate(Sender: TObject);
var
  s: string;
begin
  /// VALIDO CONEXION A LA WEB
  qSS_Query1.active := False;
  qSS_Query1.active := true;
  qSS_Query1.Open;
  DBList.setfocus;

  // BY HSB
  if not tSSRecetaT.active then
    tSSRecetaT.active := true;

  s := 'select valor from parametro where codigo = 69';
  PQueryADO(ModuloBD.qSS_Q2, s, 'o', 'Buscando parametro 69');
  if ModuloBD.qSS_Q2.FieldByName('valor').AsInteger = 1 then
    EstableceCostos.Enabled := False
  else
    EstableceCostos.Enabled := true;

  s := 'update conversion_unid set invxutilizable=invxcompra, subida_cloud=0 where invxutilizable=0';
  PQueryADO(ModuloBD.qSS_Q2, s, 'e',
    'Igualar Unidad Inventario con utlilizable en 0 ');

end;

procedure TFrmMRecetas.EditarClick(Sender: TObject);
var

   receta: TstringList;

   i, Porciones, check, check_prod, chk_rancho : integer;

   CostoPromArt, TotalIng, CostoSubReceta, cantidad, TotalSubReceta, TotalReceta : real;

   Simbolo : char;

   s : string;

begin

   inherited;

   Habilita := true;
   ValidaConexion;

   if   Habilita = False
   then Exit;

   i := 1;

   Application.CreateForm(TFrmERecetas, FrmERecetas);

   if DBList.fields[0].AsString = '' then begin

      ShowMessage('No hay recetas para editar');
      Exit;

   end;

   if TienePrivilegio(Operador, 198) then begin

      FrmERecetas.SgIngredientes.Enabled        := true;
      FrmERecetas.Id_receta.Enabled             := true;
      FrmERecetas.Enombre.Enabled               := true;
      FrmERecetas.EPorciones.Enabled            := true;
      FrmERecetas.Eprecio.Enabled               := true;
      FrmERecetas.edescripcion.Enabled          := true;
      FrmERecetas.Txt_PorcenVariacion.Enabled   := true;
      FrmERecetas.txtRendimiento.Enabled        := true;
      FrmERecetas.chk_stock.Enabled             := true;
      FrmERecetas.Chk_produccion.Enabled        := true;
      FrmERecetas.chkActivarCodigoBarra.Enabled := true;
      FrmERecetas.BtnAgregar.Enabled            := true;
      FrmERecetas.Button2.Enabled               := true;

   end
   else begin

      Showmessage('Usted NO tiene privilegios para '+chr(13)
                 +'Editar RECETAS!!!');
      exit;

   end;

   TotalReceta := 0;

   with ModuloBD.qSS_QueryRec do begin

      Close;
      SQL.Clear;
      SQL.Add('Select * From Receta Where Id_Receta=' + DBList.fields[0].AsString);
      Open;

      FrmERecetas.EPorciones.text          := FieldByName('porciones').AsString;
      FrmERecetas.Eprecio.text             := FieldByName('precio').AsString;
      FrmERecetas.edescripcion.text        := FieldByName('descripcion').AsString;
      check                                := FieldByName('stock').AsInteger;
      check_prod                           := FieldByName('produccion').AsInteger;
      FrmERecetas.Txt_PorcenVariacion.text := FloatToStr(FieldByName('variacion_costo').AsFloat * 100);
      chk_rancho                           := FieldByName('receta_rancho').AsInteger;

      Close;

   end;

   with ModuloBD.qSS_QueryRec do begin

      SQL.Clear;
      SQL.Add('select a.precio as PCompra, i.id_subreceta id_subreceta, i.id_articulo as id_articulo, a.nombre as anombre,'
             +'r.nombre as rnombre, r.descripcion as rdescripcion, r.id_receta, r.precio as precio, r.porciones as porciones,'
             +'i.cantidad, i.costo,i.unidad, u.abrev as unid_abrev '
             +'from unidad u, receta_ingrediente i, articulo a, receta r where i.Id_receta='+DBList.fields[0].AsString
             +' and i.Id_receta=r.Id_receta and i.estado=1 and i.id_articulo=a.id_articulo and u.abrev=i.unidad'
             );

      Open;

      FrmERecetas.Id_receta.text := DBList.fields[0].AsString;

      while not eof do begin

         FrmERecetas.EPorciones.text   := FieldByName('porciones').AsString;
         FrmERecetas.Eprecio.text      := FieldByName('precio').AsString;
         FrmERecetas.edescripcion.text := FieldByName('rdescripcion').AsString;
         CostoPromArt                  := FnCostoPromArtRec(FieldByName('id_articulo').AsInteger);
         TotalIng                      := roundto(CostoPromArt * FieldByName('cantidad').AsFloat,-2);
         TotalReceta                   := TotalReceta + TotalIng;

         if   (FieldByName('id_articulo').AsString <> '')
         then Simbolo := 'I'
         else Simbolo := 'R';

         receta := TstringList.Create;

         with receta do begin

            Add(Simbolo);
            Add(FieldByName('id_articulo').AsString);
            Add(FieldByName('anombre').AsString);
            Add(FieldByName('cantidad').AsString);
            Add(FieldByName('unidad').AsString);
            Add(Format('%12.0f', [TotalIng]));

         end;

         FrmERecetas.SgIngredientes.Rows[i]  := receta;
         FrmERecetas.SgIngredientes.RowCount := FrmERecetas.SgIngredientes.RowCount + 1;
         FrmERecetas.SgIngredientes.row      := FrmERecetas.SgIngredientes.row + 1;
         FrmERecetas.CostoTotal.caption      := Format('%12.0f', [TotalReceta]);

         receta.free;

         i := i + 1;

         Next;

      end;

      SQL.Clear;
      SQL.Add('select i.id_subreceta id_subreceta, s.nombre as snombre, r.nombre as rnombre,'
             +'r.descripcion as rdescripcion, r.id_receta, r.precio as precio,s.CostoPorcion,'
             +'s.porciones as porciones,i.cantidad, i.costo,i.unidad, u.abrev as unid_abrev '
             +'from unidad u, receta_ingrediente i, subreceta s, receta r '
             +'where i.Id_receta='+DBList.fields[0].AsString
             +' and i.Id_receta=r.Id_receta and i.id_subreceta=s.id_subreceta and u.abrev=i.unidad '
             );

      Open;

      while not eof do begin

         Simbolo := 'R';

         CostoSubReceta := FnCostoSubSubReceta(FieldByName('id_subreceta').AsInteger);
         cantidad       := FieldByName('Cantidad').AsFloat;
         Porciones      := FieldByName('porciones').AsInteger;
         TotalSubReceta := cantidad * CostoSubReceta;
         TotalReceta    := TotalReceta + TotalSubReceta;

         receta := TstringList.Create;

         with receta do begin

            Add(Simbolo);
            Add(FieldByName('id_subreceta').AsString);
            Add(FieldByName('snombre').AsString);
            Add(FieldByName('cantidad').AsString);
            Add(FieldByName('unidad').AsString);
            Add(Format('%12.2f', [TotalSubReceta]));

         end;

         FrmERecetas.SgIngredientes.Rows[i]  := receta;
         FrmERecetas.SgIngredientes.RowCount := FrmERecetas.SgIngredientes.RowCount + 1;
         FrmERecetas.CostoTotal.caption      := Format('12.3f', [TotalReceta]);

         receta.free;
         i := i + 1;

         if   FrmERecetas.SgIngredientes.RowCount > 2
         then FrmERecetas.SgIngredientes.row := FrmERecetas.SgIngredientes.row + 1;

         Next;

      end;

      Close;

      if   check = 1
      then FrmERecetas.chk_stock.Checked := true
      else FrmERecetas.chk_stock.Checked := False;

      if   check_prod = 1
      then FrmERecetas.Chk_produccion.Checked := true
      else FrmERecetas.Chk_produccion.Checked := False;

      if   chk_rancho = 1
      then FrmEREcetas.chk_receta_rancho.Checked := True
      else FrmEREcetas.chk_receta_rancho.Checked := False;

      FrmERecetas.Enombre.text := DBList.fields[1].AsString;

      FrmERecetas.showmodal;

   end;

   FrmERecetas.destroy;

end;

procedure TFrmMRecetas.NuevoClick(Sender: TObject);
var
  s: String;
begin

   Habilita := true;

   ValidaConexion;

   if   Habilita = False
   then Exit;

   FrmMRecetas.Hide;

   Application.CreateForm(TFrmRecetas, FrmRecetas);

   FrmRecetas.showmodal;
   FrmRecetas.destroy;

   FrmMRecetas.show;

end;

procedure TFrmMRecetas.BorrarClick(Sender: TObject);
var
  s: String;
begin

   inherited;

   Habilita := true;
   ValidaConexion;

   if   Habilita = False
   then Exit;

   s := 'Select count(id_producto) from producto where id_receta='+FrmMRecetas.DBList.fields[0].AsString;
   ModuloBD.qSS_Q3.Close;
   ModuloBD.qSS_Q3.SQL.Clear;
   ModuloBD.qSS_Q3.SQL.Add(s);
   ModuloBD.qSS_Q3.Open;

   if ModuloBD.qSS_Q3.RecordCount > 0 then begin

      if MessageDlg('Se desasociara la receta ' + chr(13)
                   + FrmMRecetas.DBList.fields[1].AsString + chr(13) + 'de los productos.'
                   + chr(13)
                   + '¿Desea Continuar?', mtWarning, [mbYes, mbNo], 0) = mrYes then

        with ModuloBD.qSS do begin

           SQL.Clear;
           SQL.Add('update producto set id_receta=NULL where id_receta=''' + FrmMRecetas.DBList.fields[0].AsString + '''');
           execsql;

           Close;

        end;

   end;

   FrmMRecetas.FormActivate(Sender);

end;

procedure TFrmMRecetas.DBListDblClick(Sender: TObject);
begin
  inherited;
  Habilita := true;
  ValidaConexion;

  if Habilita = False then
    Exit;

  if (_FrmConsumodirecto) then
  begin
    modalresult := 1;
    ModuloBD.qSS_Q3.Close;
    ModuloBD.qSS_Q3.SQL.Clear;
    ModuloBD.qSS_Q3.SQL.Add('Select * From Receta Where Id_Receta=' +
      DBList.fields[0].AsString);
    ModuloBD.qSS_Q3.Open;
    FrmConsumodirecto.SgIngredientes.Cells
      [4, FrmConsumodirecto.SgIngredientes.row] := 'Unidad';
    FrmConsumodirecto.SgIngredientes.Cells
      [1, FrmConsumodirecto.SgIngredientes.row] :=
      ModuloBD.qSS_Q3.FieldByName('id_receta').AsString;;
    FrmConsumodirecto.SgIngredientes.Cells
      [2, FrmConsumodirecto.SgIngredientes.row] :=
      ModuloBD.qSS_Q3.FieldByName('Nombre').AsString;
    if FrmConsumodirecto.SgIngredientes.RowCount -
      1 = FrmConsumodirecto.SgIngredientes.row then
      FrmConsumodirecto.SgIngredientes.RowCount :=
        FrmConsumodirecto.SgIngredientes.RowCount + 1;
    FrmConsumodirecto.SgIngredientes.col := 2;
  end
  else
  begin
    FrmMRecetas.EditarClick(Sender);
  end;
end;

procedure TFrmMRecetas.BtnSalirClick(Sender: TObject);
begin
  // inherited;
  // inherited;
  FrmMRecetas.Close;

end;





procedure TFrmMRecetas.RadioButton2Click(Sender: TObject);
begin
  inherited;
  qSS_Query1.SQL.Clear;
  qSS_Query1.SQL.Add('select * from receta order by nombre');
  qSS_Query1.Open
end;

procedure TFrmMRecetas.RadioButton1Click(Sender: TObject);
begin
  inherited;
  qSS_Query1.SQL.Clear;
  qSS_Query1.SQL.Add('select * from receta order by id_receta');
  qSS_Query1.Open
end;

procedure TFrmMRecetas.EPatronChange(Sender: TObject);
var
  s: string;
begin
  inherited;
  s := 'select * from receta where nombre like ''%' + EPatron.text +
    '%'' order by nombre';
  qSS_Query1.SQL.Clear;
  qSS_Query1.SQL.Add(s);
  qSS_Query1.Open;
  DBList.Refresh;

end;


procedure TFrmMRecetas.AplicarFiltros;
var
  sql: string;
  condiciones: string;
begin
  sql := 'SELECT * FROM receta';
  condiciones := '';

  // Si ambos checkboxes están marcados: OR (cualquiera de los dos campos activo)
  if chkProduccion.Checked and chkRancho.Checked then
  begin
    condiciones := ' WHERE (PRODUCCION <> 0 OR RECETA_RANCHO <> 0)';
  end
  else
  begin
    // Si solo uno está marcado
    if chkProduccion.Checked then
      condiciones := ' WHERE PRODUCCION <> 0';
    if chkRancho.Checked then
      condiciones := ' WHERE RECETA_RANCHO <> 0';
  end;

  sql := sql + condiciones;

  qSS_Query1.Close;
  qSS_Query1.SQL.Text := sql;
  qSS_Query1.Open;
end;

procedure TFrmMRecetas.chkProduccionClick(Sender: TObject);
begin
  AplicarFiltros;
end;

procedure TFrmMRecetas.chkRanchoClick(Sender: TObject);
begin
  AplicarFiltros;
end;


procedure TFrmMRecetas.EPatronExit(Sender: TObject);
begin
  inherited;
  if EPatron.text = '' then
    qSS_Query1.Filter := '';
end;

procedure TFrmMRecetas.DBListKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
    FrmMRecetas.DBListDblClick(Sender);
end;

procedure TFrmMRecetas.EPatronKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
    DBList.setfocus;
end;

procedure TFrmMRecetas.Ayuda1Click(Sender: TObject);
begin
  Application.HelpJump('ejemplo');
end;

procedure TFrmMRecetas.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  // inherited;

end;

procedure TFrmMRecetas.Image1Click(Sender: TObject);
var
  s: String;
begin
  inherited;
  if MessageDlg('¿DESEA SINCRONIZAR LAS RECETAS?', mtCustom, [mbYes, mbNo], 0) = mrNo
  then
  begin
    Exit;
  end;
  s := 'Update receta set subida_cloud=0';
  ModuloBD.qSS_QAct.Close;
  ModuloBD.qSS_QAct.SQL.Clear;
  ModuloBD.qSS_QAct.SQL.Add(s);
  ModuloBD.qSS_QAct.execsql;

  Application.Title := 'Aviso';
  ShowMessage('Actualización finalizada');
end;

procedure TFrmMRecetas.EstableceCostosClick(Sender: TObject);
Var
  Avance, id_turno: integer;
  s, id_operador: string;
begin
  inherited;

  if DBList.fields[0].AsString = '' then
  begin
    ShowMessage('No hay recetas para actualizar Costos!!!');
    Exit;
  end;

  if MessageDlg('¿Seguro desea actualizar los costos de las recetas?',
    mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    PanelCostoRecetas.Visible := true;
    PanelCostoRecetas.BringToFront;
    // Limpiando TABLA: variacion_receta
    s := 'delete from variacion_receta';
    PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'Limpiando tabla VARIACION_RECETA');

    barra.MaxValue := qSS_Query1.RecordCount;
    barra.MinValue := 1;
    Avance := 1;
    qSS_Query1.First;
    while not qSS_Query1.eof do
    begin
      StatusBar1.SimpleText := 'Actualizando costos: ' +
        UpperCase(qSS_Query1.FieldByName('nombre').AsString);
      ActualizarCostoReceta(qSS_Query1.FieldByName('id_receta').AsString);
      s := 'update receta set costo_inicial = costoporcion, subida_cloud=0 where id_receta = '
        + qSS_Query1.FieldByName('id_receta').AsString;
      PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'Actualizando COSTO-RECETA');

      // Avanzo la barra de progreso
      barra.Progress := Avance;

      // Actualizando los ingredientes
      s := 'select id_articulo,costo from receta_ingrediente ' +
        ' where id_receta = ' + qSS_Query1.FieldByName('id_receta').AsString +
        ' and id_articulo is not null';
      PQueryADO(ModuloBD.qSS_Q2, s, 'o', 'Respaldando COSTO-RECETA:Articulos');
      while not ModuloBD.qSS_Q2.eof do
      begin
        s := 'insert into variacion_receta (id_receta, id_articulo, costo_articulo) '
          + ' values (' + qSS_Query1.FieldByName('id_receta').AsString + ',' +
          ModuloBD.qSS_Q2.FieldByName('id_articulo').AsString + ',' +
          ModuloBD.qSS_Q2.FieldByName('costo').AsString + ')';
        PQueryADO(ModuloBD.qSS_Q3, s, 'e', 'Insertando COSTO-RECETA:Articulos');

        ModuloBD.qSS_Q2.Next;
      end;

      Avance := Avance + 1;
      barra.Repaint;
      qSS_Query1.Next;
    end;
    sleep(1000);
    PanelCostoRecetas.Visible := False;

    PQueryADO(ModuloBD.qSS_Q2, 'select * from operador where login = ''' +
      mainform.login + '''', 'o', 'Consultado IdOperador');
    id_operador := ModuloBD.qSS_Q2.FieldByName('id_operador').AsString;
    id_turno := FnSelectTurno;
    if GetIP(Host, IP, Err) then
      IP := IP
    ELSE
      IP := '';

    s := 'insert into operador_transaccion' +
      '(id_operador,login,id_tipo_registro,N_registro,fecha,observacion,hora,turno,NUMERO_IP)'
      + ' values(' + id_operador + ',' + '''' + mainform.login + ''',' +
      IntToStr(48) + ',' + IntToStr(48) + ',' + '''' + FechaBD(date) + ''',' +
      '''Actualización masiva de costo de recetas'',' + '''' + TimeToStr(time) +
      ''',' + IntToStr(id_turno) + ',' + '''' + IP + ''')';
    PQueryADO(ModuloBD.qSS_Q2, s, 'e',
      'OperadorTransaccion: Actualizando COSTO-RECETA');

    s := 'update parametro set valor = 1 where codigo = 69';
    PQueryADO(ModuloBD.qSS_Q2, s, 'e', 'Actualizando parametro 69');

    EstableceCostos.Enabled := False;
  end;
end;

end.

