unit UFormIngresarFamilia;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGrids, Db, Mask, Menus, Buttons, shared,
  DBCtrls, Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, cxButtons;

type
  TFormIngresarFamilia = class(TForm)
    GBoxDaPers: TGroupBox;
    LaNom: TLabel;
    LaRut: TLabel;
    LaTelCa: TLabel;
    LaTelOf: TLabel;
    Label3: TLabel;
    Descripcion: TEdit;
    Codigo: TEdit;
    LDesc: TLabel;
    Clase: TComboBox;
    Base: TComboBox;
    Mayor: TComboBox;
    Requerida: TComboBox;
    Label1: TLabel;
    ClaseProd: TComboBox;
    ProdFam: TComboBox;
    Aceptar: TcxButton;
    Cancelar: TcxButton;
    Marca: TEdit;
    BorrarProducto: TcxButton;
    Receta_ex: TComboBox;
    BorrarTodo: TcxButton;
    MenuBorra: TPopupMenu;
    Borrar1: TMenuItem;
    Button2: TcxButton;
    GroupBox1: TGroupBox;
    SGproductos: TStringGrid;
    BtnAgregar: TcxButton;
    BitBtnElimina: TcxButton;
    txt_maxDesc: TEdit;
    Label2: TLabel;
    DataSource1: TDataSource;
    receta: TDBLookupComboBox;
    Label4: TLabel;
    MaxReq: TEdit;
    MaxReqOculto: TEdit;
    Txt_Elimine: TEdit;
    Txt_MaxProdFamReq: TEdit;
    cbx_pv: TComboBox;
    chkHappy: TCheckBox;
    Grp_VC: TGroupBox;
    chk_extras: TCheckBox;
    chk_principal: TCheckBox;
    Label5: TLabel;
    DataSource2: TDataSource;
    cbx_cocinero: TDBLookupComboBox;
    Grp_Delivery: TGroupBox;
    chk_FamDespacho: TCheckBox;
    chk_accesorio_dely: TCheckBox;
    chk_printprecuenta: TCheckBox;
    chk_propina_compania: TCheckBox;
    chk_escover: TCheckBox;
    LblCentroCosto: TLabel;
    Txt_CentroCosto: TEdit;
    tablet: TGroupBox;
    chk_tablet: TCheckBox;
    txt_prioridad: TEdit;
    Label6: TLabel;
    Act_familia: TCheckBox;
    qSS_Query2: TADOQuery;
    qSS_Qreceta: TADOQuery;
    qSS_QCargada: TADOQuery;
    qSS_QVentaHist: TADOQuery;
    qSS_QPedido: TADOQuery;
    btninactivaproductos: TcxButton;
    procedure FormActivate(Sender: TObject);
    procedure SGProductosSelectCell(Sender: TObject; Col, Row: Integer;
      var CanSelect: Boolean);
    procedure SGProductosKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Receta_exChange(Sender: TObject);
    procedure ProdFamChange(Sender: TObject);
    procedure ClaseProdChange(Sender: TObject);
    procedure SGProductosClick(Sender: TObject);
    procedure CancelarClick(Sender: TObject);
    procedure AceptarClick(Sender: TObject);
    procedure Receta_exExit(Sender: TObject);
    procedure BorrarProductoClick(Sender: TObject);
    procedure BorrarTodoClick(Sender: TObject);
    procedure Receta_exKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ProdFamKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ClaseProdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ClaseKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure BaseKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure RequeridaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure MayorKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DescripcionKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BaseClick(Sender: TObject);
    procedure RequeridaClick(Sender: TObject);
    procedure MenuBorraPopup(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure BtnAgregarClick(Sender: TObject);
    procedure BitBtnEliminaClick(Sender: TObject);
    { procedure cbx_pvKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState); }
    procedure txt_maxDescKeyPress(Sender: TObject; var Key: Char);
    procedure txt_maxDescExit(Sender: TObject);
    procedure recetaExit(Sender: TObject);
    procedure recetaKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure SGproductosDblClick(Sender: TObject);
    procedure ClaseClick(Sender: TObject);
    procedure RequeridaExit(Sender: TObject);
    procedure MaxReqExit(Sender: TObject);
    procedure cbx_pvKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cbx_pvExit(Sender: TObject);
    function Text2BD(S: String): String;
    procedure DescripcionExit(Sender: TObject);
    procedure SGproductosKeyPress(Sender: TObject; var Key: Char);
    procedure RevisarFamiliasRequeridas(id_familia: string);
    procedure FormCreate(Sender: TObject);
    procedure chk_tabletClick(Sender: TObject);
    procedure txt_prioridadKeyPress(Sender: TObject; var Key: Char);
    procedure BaseExit(Sender: TObject);
    procedure recetaKeyPress(Sender: TObject; var Key: Char);
    procedure btninactivaproductosClick(Sender: TObject);
    // procedure LlenarCombo(Combo:TComboBox;table,campo:string);
  private
    { Private declarations }
  public
    { Public declarations }
    marca1: string;
  end;

var
  FormIngresarFamilia: TFormIngresarFamilia;
  primeraVez: Boolean;

implementation

uses DmBD, UFormMFamilia, UFormFamiliaProducto, UFrmEspera, UFrmAyuda;

{$R *.DFM}

procedure LlenarCombo(Combo: TComboBox; table, campo: string; id: string;
  id_familia: string);
var
  S: string;
begin

  with ModuloBd.qSS do
  begin
    FrmEspera.Barra.StepIt;
    sql.clear;
    FrmEspera.Barra.StepIt;
    S := 'select * from ' + table + ' where  ' + id_familia + '<> ' + id +
      ' order by ' + campo;
    PQueryADO(ModuloBd.qSS, S, 'o', 'ImprimeDocto:seleccionando Neto parcial');

    open;
    FrmEspera.Barra.StepIt;
    Combo.items.add('');
    FrmEspera.Barra.StepIt;
    while not eof do
    begin
      FrmEspera.Barra.StepIt;
      Combo.items.add(Fieldbyname(campo).Asstring);
      Next;
    end;
    FrmEspera.Barra.StepIt;
    close
  end;
end;

procedure LlenarCombo1(Combo: TComboBox; table, campo: string);
begin

  with ModuloBd.qSS do
  begin
    sql.clear;
    FrmEspera.Barra.StepIt;
    sql.add('select * from ' + table + ' order by ' + campo);
    open;
    FrmEspera.Barra.StepIt;
    while not eof do
    begin
      FrmEspera.Barra.StepIt;
      Combo.items.add(Fieldbyname(campo).Asstring);
      Next;
    end;
    close;
    FrmEspera.Barra.StepIt;
  end;
end;

procedure TFormIngresarFamilia.RevisarFamiliasRequeridas(id_familia: string);
var
  S: string;
  Cadena, Cadena2, Cadena3, CadenaOriginal: array [0 .. 20] of Integer;
  i, j, Maximo, Aux: Integer;
  SigoBuscando, Distinto: Boolean;
  IdNextFam, IdAntFam: string;
  NewIdFamilia: Integer;
begin
  for i := 0 to 20 do
  begin
    Cadena[i] := 0;
    Cadena2[i] := 0;
    Cadena3[i] := 0;
    CadenaOriginal[i] := 0;
  end;

  S := 'select id_familia, famreq from familia where id_familia=' + id_familia;
  PQueryADO(ModuloBd.qSS, S, 'o', '');
  i := 1;
  IdNextFam := id_familia;
  if ModuloBd.qSS.Fieldbyname('famreq').Asstring <> '' then
  begin // Familia Requerida
    SigoBuscando := True;
    Cadena[0] := StrToInt(id_familia);
    While SigoBuscando do
    begin
      S := 'select famreq from familia where id_familia=' + IdNextFam;
      PQueryADO(ModuloBd.qSS, S, 'o', '');
      if ModuloBd.qSS.Fieldbyname('famreq').Asstring <> '' then
      begin
        Cadena[i] := StrToInt(ModuloBd.qSS.Fieldbyname('famreq').Asstring);
        SigoBuscando := True;
        i := i + 1;
        IdNextFam := ModuloBd.qSS.Fieldbyname('famreq').Asstring;
      end
      else
        SigoBuscando := False;
    end;
  end;

  S := 'select id_familia from familia where famreq=' + id_familia;
  PQueryADO(ModuloBd.qSS, S, 'o', '');
  i := 1;
  IdAntFam := id_familia;
  if ModuloBd.qSS.Fieldbyname('id_familia').Asstring <> '' then
  begin
    SigoBuscando := True;
    // Cadena2[0]:=StrToInt(id_familia);
    While SigoBuscando do
    begin
      S := 'select id_familia from familia where famreq=' + IdAntFam;
      PQueryADO(ModuloBd.qSS, S, 'o', '');
      if ModuloBd.qSS.Fieldbyname('id_familia').Asstring <> '' then
      begin
        Cadena2[i] := StrToInt(ModuloBd.qSS.Fieldbyname('id_familia').Asstring);
        SigoBuscando := True;
        i := i + 1;
        IdAntFam := ModuloBd.qSS.Fieldbyname('id_familia').Asstring;
      end
      else
        SigoBuscando := False;
    end;
  end;

  i := 0;
  for j := 20 downto 0 do
    if Cadena2[j] <> 0 then
    begin
      Cadena3[i] := Cadena2[j];
      CadenaOriginal[i] := Cadena3[i];
      i := i + 1;
    end;

  for j := 0 to 20 do
    if Cadena[j] <> 0 then
    begin
      Cadena3[i] := Cadena[j];
      CadenaOriginal[i] := Cadena3[i];
      i := i + 1;
    end;
  Maximo := i - 1;

  for i := 0 to Maximo do
    for j := 0 to (Maximo - i) - 1 do
      if Cadena3[j] > Cadena3[j + 1] then
      begin
        Aux := Cadena3[j];
        Cadena3[j] := Cadena3[j + 1];
        Cadena3[j + 1] := Aux;
      end;

  Distinto := False;
  for i := 0 to Maximo do
    if CadenaOriginal[i] <> Cadena3[i] then
    begin
      Distinto := True;
      Break;
    end;

  if (Distinto) then
  begin
    j := 0;
    for i := 0 to Maximo do
    begin
      S := 'select upper(descripcion) as descrip from familia where id_familia='
        + IntToStr(CadenaOriginal[i]);
      PQueryADO(ModuloBd.qSS, S, 'o', '');
      if ModuloBd.qSS.Fieldbyname('descrip').Asstring <> 'FIN PEDIDO' then
      begin
        S := 'select max(id_familia) as maximo from familia';
        PQueryADO(ModuloBd.qSS, S, 'o', '');
        NewIdFamilia := ModuloBd.qSS.Fieldbyname('maximo').AsInteger + 100;
        Cadena3[j] := NewIdFamilia;

        S := 'UPDATE familia set nombre=''Familia' + IntToStr(NewIdFamilia) +
          ''',' + 'id_familia=' + IntToStr(NewIdFamilia) + ' WHERE id_familia='
          + IntToStr(CadenaOriginal[i]);
        PQueryADO(ModuloBd.qSS, S, 'e', '');

        S := 'UPDATE familia set famreq=' + IntToStr(NewIdFamilia) +
          ' WHERE id_familia=' + IntToStr(CadenaOriginal[i]);
        PQueryADO(ModuloBd.qSS, S, 'e', '');

        S := 'UPDATE producto SET id_familia=' + IntToStr(NewIdFamilia) +
          ' WHERE id_familia=' + IntToStr(CadenaOriginal[i]);
        PQueryADO(ModuloBd.qSS, S, 'e', '');

        S := 'UPDATE ventahist SET id_familia=' + IntToStr(NewIdFamilia) +
          ' WHERE id_familia=' + IntToStr(CadenaOriginal[i]);
        PQueryADO(ModuloBd.qSS, S, 'e', '');

        S := 'UPDATE detalle_pantalla SET valor=' + IntToStr(NewIdFamilia) +
          ' WHERE valor=' + IntToStr(CadenaOriginal[i]);
        PQueryADO(ModuloBd.qSS, S, 'e', '');

        j := j + 1;
      end
      else
      begin
        Cadena3[j] := CadenaOriginal[i];
        j := j + 1;
      end;
    end;

    for i := 0 to Maximo do
    begin
      S := 'UPDATE familia SET famreq=' + IntToStr(Cadena3[i + 1]) +
        ' WHERE id_familia=' + IntToStr(Cadena3[i]);
      PQueryADO(ModuloBd.qSS, S, 'e', '');
    end;

    for i := 0 to Maximo do
    begin
      S := 'UPDATE familia SET famreq=' + IntToStr(Cadena3[i]) +
        ' WHERE famreq=' + IntToStr(CadenaOriginal[i]);
      PQueryADO(ModuloBd.qSS, S, 'e', '');
    end;
  end;

  S := 'update familia  set famreq=NULL where upper(descripcion) = ''FIN PEDIDO''';
  PQueryADO(ModuloBd.qSS, S, 'e', '');
  // ShowMessage('ordenado');

end;

procedure TFormIngresarFamilia.FormActivate(Sender: TObject);
var
  sg: TStringList;
  i, j: Integer;
  receta1: string;
  sql: string;
  id_prod_tmp: Integer;
  S: string;
  ya_existe_codigo: Boolean;
begin
  primeraVez := True;
  FrmEspera.Show;
  FrmEspera.Update;
  FrmEspera.Barra.Max := 7700;
  if marca1 = '2' then
    exit;
  FrmEspera.Barra.StepIt;
  // BorrarProducto.Visible:=true;
  FrmEspera.Barra.StepIt;
  BitBtnElimina.Visible := False;
  FrmEspera.Barra.StepIt;
  SGproductos.Col := 0;
  FrmEspera.Barra.StepIt;
  Clase.clear;
  FrmEspera.Barra.StepIt;
  Base.clear;
  FrmEspera.Barra.StepIt;
  Requerida.clear;
  FrmEspera.Barra.StepIt;
  ProdFam.clear;
  FrmEspera.Barra.StepIt;
  Mayor.clear;
  FrmEspera.Barra.StepIt;
  ClaseProd.clear;
  FrmEspera.Barra.StepIt;
  /// ///receta.Clear;
  // Agrego Clases
  Clase.items.add('Familia Maestra');
  FrmEspera.Barra.StepIt;
  Clase.items.add('Sub Familia');
  FrmEspera.Barra.StepIt;

  LlenarCombo(Base, 'Familia', 'Descripcion', Codigo.Text + ' and id_Familia<>'
    + Codigo.Text + ' and activo=1 ', 'id_familia');
  /// //   VAlido que las familia sean maestras....
  FrmEspera.Barra.StepIt;
  LlenarCombo(Requerida, 'Familia', 'descripcion', Codigo.Text,
    ' activo=1 and clase=1 and id_familia');
  FrmEspera.Barra.StepIt;
  LlenarCombo(ProdFam, 'Familia', 'descripcion', Codigo.Text, 'id_familia');
  FrmEspera.Barra.StepIt;
  LlenarCombo1(Mayor, 'GrupoMayor', 'Nombre');
  FrmEspera.Barra.StepIt;
  LlenarCombo1(ClaseProd, 'clase_producto', 'nombre');
  FrmEspera.Barra.StepIt;
  /// ///LlenarCombo1(Receta,'Receta','Nombre');
  FrmEspera.Barra.StepIt;
  LlenarCombo1(cbx_pv, 'periodo_venta', 'Nombre');

  Txt_Elimine.Text := 'NO'; // Flag para detectar si se elimino algun producto

  for i := 1 to SGproductos.RowCount do
  begin
    SGproductos.Rows[i].clear;
    FrmEspera.Barra.StepIt;
  end;
  SGproductos.RowCount := 2;
  FrmEspera.Barra.StepIt;
  Descripcion.clear;
  FrmEspera.Barra.StepIt;
  Clase.Text := '';
  FrmEspera.Barra.StepIt;
  Base.Text := '';
  FrmEspera.Barra.StepIt;
  Requerida.Text := '';
  FrmEspera.Barra.StepIt;
  Mayor.Text := '';
  FrmEspera.Barra.StepIt;
  sg := TStringList.Create;
  with sg do
  begin
    add('Código'); // 0
    add('Descripción'); // 1
    add('Precio1'); // 2
    add('Precio2'); // 3
    add('Precio3'); // 4
    add('Receta'); // 5
    add('Prd.Fm.Req'); // 6
    add('Clase'); // 7
    add('P. Venta'); // 8
    add('Activo'); // 9
    add('Lín.Stock'); // 10
    add(''); // 11
    add('Tmpo.Prep.'); // 12
    add('Rec Softland'); // 13
    add('Color'); // 14
    add('Tablet'); // 15
    add('Prioridad'); // 16
    add('Costo'); // 17
    add('% Desc'); // 18
    add('Hipocalorico'); // 19
    add('Normal'); // 20
    add('Apoyo'); // 21

    FrmEspera.Barra.StepIt;
  end;
  // REAJUSTAR ANCHO COLUMNAS PARA QUE QUEPA LINEA STOCK
  // BY HSB
  S := 'select codigo,valor,activo from parametro where codigo=246';
  ModuloBd.qSS_Query1.close;
  ModuloBd.qSS_Query1.sql.clear;
  ModuloBd.qSS_Query1.sql.add(S);
  ModuloBd.qSS_Query1.open;

  if ModuloBd.qSS_Query1.Fieldbyname('valor').AsInteger = 1 then
  begin
    SGproductos.ColWidths[19] := 45;
    SGproductos.ColWidths[20] := 45;
    SGproductos.ColWidths[21] := 45;

  end
  else
  begin
    SGproductos.ColWidths[19] := -1;
    SGproductos.ColWidths[20] := -1;
    SGproductos.ColWidths[21] := -1;

  end;

  SGproductos.ColWidths[1] := 160;

  if Edita_precio = True then
  Begin
    SGproductos.ColWidths[2] := 45;
    SGproductos.ColWidths[3] := 45;
    SGproductos.ColWidths[4] := 45;
    SGproductos.ColWidths[5] := 90;
    SGproductos.ColWidths[6] := 80;
  End
  Else
  begin
    ClaseProd.Left := 170;
    cbx_pv.Width := -1;
    SGproductos.ColWidths[2] := -1;
    SGproductos.ColWidths[3] := -1;
    SGproductos.ColWidths[4] := -1;
    SGproductos.ColWidths[5] := -1;
    SGproductos.ColWidths[6] := -1;
  end;

  SGproductos.ColWidths[7] := 50;
  SGproductos.ColWidths[8] := 50;
  SGproductos.ColWidths[9] := 40;
  SGproductos.ColWidths[10] := 50;
  SGproductos.ColWidths[11] := -1;
  SGproductos.ColWidths[12] := -1;
  SGproductos.ColWidths[13] := -1;
  SGproductos.ColWidths[14] := -1;

  if USA_TABLET then
  begin
    SGproductos.ColWidths[15] := 50;
    SGproductos.ColWidths[16] := 50;
  end
  else
  begin
    SGproductos.ColWidths[15] := -1;
    SGproductos.ColWidths[16] := -1;
  end;

  if HABILITA_INVENTARIO = False then
  begin
    SGproductos.ColWidths[5] := -1;
    receta.Visible := False;
    ClaseProd.Top := 153;
    ClaseProd.Left := 406;
    cbx_pv.Top := 153;
    cbx_pv.Left := 460;
  end;

  if USA_MONITOR_COCINA then
    SGproductos.ColWidths[12] := 105
  else
    SGproductos.ColWidths[12] := -1;

  if USA_CENTRO_COSTO_FAMILIA then
  begin
    SGproductos.ColWidths[4] := -1; // Precio3
    SGproductos.ColWidths[13] := 85;
  end;

  if USA_COSTO_PRODUCTO then
    SGproductos.ColWidths[17] := 50
  else
    SGproductos.ColWidths[17] := -1;

  if USA_DESCTO then
    SGproductos.ColWidths[18] := 50
  else
    SGproductos.ColWidths[18] := -1;

  FrmEspera.Barra.StepIt;
  SGproductos.Rows[0] := sg;
  FrmEspera.Barra.StepIt;
  sg.free;
  // marca.Text:='3';
  if Marca.Text = '1' then
  begin
    FrmEspera.Barra.StepIt;
    BitBtnElimina.Visible := False;
    FrmEspera.Barra.StepIt;
    // BorrarProducto.Visible:=true;
    FrmEspera.Barra.StepIt;
    qSS_QCargada.close;
    FrmEspera.Barra.StepIt;
    qSS_QCargada.Parameters[0].Value :=
      FormMFamilia.qSS_QFamiliaId_Familia.AsInteger;
    FrmEspera.Barra.StepIt;
    qSS_QCargada.open;
    FrmEspera.Barra.StepIt;
    Codigo.Text := FormMFamilia.qSS_QFamiliaId_Familia.Asstring;
    FrmEspera.Barra.StepIt;

    if Codigo.Text = '0' then
      SGproductos.Enabled := False
    else
      SGproductos.Enabled := True;
    Codigo.Enabled := False;
    FrmEspera.Barra.StepIt;
    Base.clear;
    FrmEspera.Barra.StepIt;
    Requerida.clear;
    FrmEspera.Barra.StepIt;
    ProdFam.clear;
    FrmEspera.Barra.StepIt;
    LlenarCombo(Base, 'Familia', 'descripcion', Codigo.Text + ' and activo=1 ',
      'id_familia');
    /// //   VAlido que las familia sean maestras....
    FrmEspera.Barra.StepIt;
    LlenarCombo(Requerida, 'Familia', 'descripcion', Codigo.Text,
      ' activo=1 and clase=1 and id_familia');
    FrmEspera.Barra.StepIt;
    LlenarCombo(ProdFam, 'Familia', 'descripcion',
      Codigo.Text + ' and activo=1 ', 'id_familia');
    FrmEspera.Barra.StepIt;
    Descripcion.Text := FormMFamilia.qSS_QFamiliaDescripcion.Asstring;
    FrmEspera.Barra.StepIt;
    ModuloBd.qSS_QProducto.sql.clear;
    FrmEspera.Barra.StepIt;
    ModuloBd.qSS_QProducto.sql.add
      ('select * from grupomayor where id_grupomayor =' +
      FormMFamilia.qSS_QFamiliaid_grupomayor.Asstring);
    FrmEspera.Barra.StepIt;
    ModuloBd.qSS_QProducto.open;
    FrmEspera.Barra.StepIt;
    FrmEspera.Barra.StepIt;
    Mayor.ItemIndex := Mayor.items.indexof
      (ModuloBd.qSS_QProducto.Fieldbyname('nombre').Asstring);
    // ACTUALIZO CLASE
    Case FormMFamilia.qSS_QFamiliaClase.AsInteger of
      1:
        Clase.ItemIndex := 0;
      2:
        Clase.ItemIndex := 1;
    end;
    if FormMFamilia.qSS_QFamiliaFamBase.Asstring > '' then
    Begin
      FrmEspera.Barra.StepIt;
      ModuloBd.qSS_QProducto.sql.clear;
      ModuloBd.qSS_QProducto.sql.add
        ('select descripcion from familia where id_familia=' +
        FormMFamilia.qSS_QFamiliaFamBase.Asstring);
      ModuloBd.qSS_QProducto.open;
      Base.ItemIndex := Base.items.indexof
        (ModuloBd.qSS_QProducto.Fieldbyname('descripcion').Asstring);
    end;
    if FormMFamilia.qSS_QFamiliaFamReq.Asstring > '' then
    Begin
      FrmEspera.Barra.StepIt;
      ModuloBd.qSS_QProducto.sql.clear;
      ModuloBd.qSS_QProducto.sql.add
        ('select descripcion from familia where id_familia=' +
        FormMFamilia.qSS_QFamiliaFamReq.Asstring);
      ModuloBd.qSS_QProducto.open;
      Requerida.ItemIndex := Requerida.items.indexof
        (ModuloBd.qSS_QProducto.Fieldbyname('descripcion').Asstring);
    end;

    Txt_CentroCosto.Text := FormMFamilia.qSS_QFamiliaCentro_Costo.Asstring;

    if USA_VISUALIZADOR_COMANDAS then
    begin
      if FormMFamilia.qSS_QFamiliaExtra.AsInteger = 1 then
        chk_extras.Checked := True
      else
        chk_extras.Checked := False;

      if FormMFamilia.qSS_QFamiliaFamilia_Principal_VC.AsInteger = 1 then
        chk_principal.Checked := True
      else
        chk_principal.Checked := False;

      cbx_cocinero.KeyValue := FormMFamilia.qSS_QFamiliaId_Cocinero.AsInteger;
    end;

    if USA_ACCESORIOS_DELY then
    begin
      if FormMFamilia.qSS_QFamiliaAccesorios_Dely.AsInteger = 1 then
        chk_accesorio_dely.Checked := True
      else
        chk_accesorio_dely.Checked := False;

      if FormMFamilia.qSS_QFamiliaDespacho_Dely.AsInteger = 1 then
        chk_FamDespacho.Checked := True
      else
        chk_FamDespacho.Checked := False;
    end;

    if FormMFamilia.qSS_QFamiliaIMPRIME_HORA_PRECUENTA.AsInteger = 1 then
      chk_printprecuenta.Checked := True
    else
      chk_printprecuenta.Checked := False;

    if FormMFamilia.qSS_QFamiliaPROPINA_COMPANIA.AsInteger = 1 then
      chk_propina_compania.Checked := True
    else
      chk_propina_compania.Checked := False;

    if FormMFamilia.qSS_QFamiliaFAMILIA_COVER.AsInteger = 1 then
      chk_escover.Checked := True
    else
      chk_escover.Checked := False;

    FrmEspera.Barra.StepIt;
    ModuloBd.qSS_QProducto.sql.clear;
    ModuloBd.qSS_QProducto.sql.add('select * from producto where id_familia=' +
      FormMFamilia.qSS_QFamiliaId_Familia.Asstring + ' order by id_producto');
    ModuloBd.qSS_QProducto.open;
    FrmEspera.Barra.StepIt;
    ModuloBd.qSS_QProducto.first;
    j := 1;
    for i := 1 to ModuloBd.qSS_QProducto.RecordCount do
    begin
      FrmEspera.Barra.StepIt;
      sg := TStringList.Create;
      with sg do
      begin
        FrmEspera.Barra.StepIt;
        add(ModuloBd.qSS_QProducto.Fieldbyname('id_producto').Asstring);
        add(QuitarAcentos(ModuloBd.qSS_QProducto.Fieldbyname('descripcion')
          .Asstring));
        add(ModuloBd.qSS_QProducto.Fieldbyname('precio1').Asstring);
        add(ModuloBd.qSS_QProducto.Fieldbyname('precio2').Asstring);
        add(ModuloBd.qSS_QProducto.Fieldbyname('precio3').Asstring);
        if ModuloBd.qSS_QProducto.Fieldbyname('id_receta').Asstring = '' then
          receta1 := ''
        else
        begin
          ModuloBd.qSS_Qlee.sql.clear;
          ModuloBd.qSS_Qlee.sql.add('select * from receta where id_receta =' +
            ModuloBd.qSS_QProducto.Fieldbyname('id_receta').Asstring);
          ModuloBd.qSS_Qlee.open;
          receta1 := ModuloBd.qSS_Qlee.Fieldbyname('nombre').Asstring;
        end;
        add(receta1);
        FrmEspera.Barra.StepIt;
        if ModuloBd.qSS_QProducto.Fieldbyname('prodfamreq').Asstring = '' then
          add('')
        else
        begin
          ModuloBd.qSS_Qlee.sql.clear;
          ModuloBd.qSS_Qlee.sql.add
            ('select descripcion from familia where id_familia=' +
            ModuloBd.qSS_QProducto.Fieldbyname('prodfamreq').Asstring);
          ModuloBd.qSS_Qlee.open;
          add(ModuloBd.qSS_Qlee.Fieldbyname('descripcion').Asstring);
        end;
        FrmEspera.Barra.StepIt;
        if ModuloBd.qSS_QProducto.Fieldbyname('claseproducto').Asstring = ''
        then
          add('')
        else
        begin
          FrmEspera.Barra.StepIt;
          ModuloBd.qSS_Qlee.sql.clear;
          ModuloBd.qSS_Qlee.sql.add
            ('select nombre from clase_producto where id_claseproducto =' +
            ModuloBd.qSS_QProducto.Fieldbyname('claseproducto').Asstring);
          ModuloBd.qSS_Qlee.open;
          add(ModuloBd.qSS_Qlee.Fieldbyname('nombre').Asstring);
        end;

        FrmEspera.Barra.StepIt;
        if ModuloBd.qSS_QProducto.Fieldbyname('id_pv').Asstring = '' then
          add('')
        else
        begin
          FrmEspera.Barra.StepIt;
          ModuloBd.qSS_Qlee.sql.clear;
          ModuloBd.qSS_Qlee.sql.add
            ('select nombre from periodo_venta where id_pv=' +
            ModuloBd.qSS_QProducto.Fieldbyname('id_pv').Asstring);
          ModuloBd.qSS_Qlee.open;
          add(ModuloBd.qSS_Qlee.Fieldbyname('nombre').Asstring);
        end;

        FrmEspera.Barra.StepIt;
        if ModuloBd.qSS_QProducto.Fieldbyname('activo').Asstring = '1' then
          add('SI')
        else
          add('NO');

        add(''); // Linea Stock
        add(''); // Columna especial para validar;

        if ModuloBd.qSS_QProducto.Fieldbyname('tiempo_preparacion').Asstring = ''
        then
          add('')
        else
          add(ModuloBd.qSS_QProducto.Fieldbyname('tiempo_preparacion')
            .Asstring);

        if ModuloBd.qSS_QProducto.Fieldbyname('receta_softland').Asstring = ''
        then
          add('')
        else
          add(ModuloBd.qSS_QProducto.Fieldbyname('receta_softland').Asstring);

        if ModuloBd.qSS_QProducto.Fieldbyname('color').Asstring = '' then
          add('')
        else
          add(ModuloBd.qSS_QProducto.Fieldbyname('color').Asstring);

        if (ModuloBd.qSS_QProducto.Fieldbyname('tablet').Asstring = '') or
          (ModuloBd.qSS_QProducto.Fieldbyname('tablet').Asstring = '0') then
          add('NO')
        else
          add('SI');

        if (ModuloBd.qSS_QProducto.Fieldbyname('prioridad').Asstring = '') then
          add('')
        else
          add(ModuloBd.qSS_QProducto.Fieldbyname('prioridad').Asstring);
        if (ModuloBd.qSS_QProducto.Fieldbyname('costo').Asstring = '') then
          add('0.00')
        else
          add(ModuloBd.qSS_QProducto.Fieldbyname('costo').Asstring);

        if (ModuloBd.qSS_QProducto.Fieldbyname('PORCENT_DESCTO').Asstring = '')
        then
          add('0.00')
        else
          add(ModuloBd.qSS_QProducto.Fieldbyname('PORCENT_DESCTO').Asstring);

        if ModuloBd.qSS_QProducto.Fieldbyname('RANCHO_HIPOCALORICO').Asstring = '1'
        then
          add('SI')
        else
          add('NO');

        if ModuloBd.qSS_QProducto.Fieldbyname('RANCHO_NORMAL').Asstring = '1'
        then
          add('SI')
        else
          add('NO');

        if ModuloBd.qSS_QProducto.Fieldbyname('RANCHO_APOYO').Asstring = '1'
        then
          add('SI')
        else
          add('NO');
      end; // With Sg
      SGproductos.Rows[j] := sg;
      FrmEspera.Barra.StepIt;
      j := j + 1;
      SGproductos.RowCount := j;
      sg.free;
      ModuloBd.qSS_QProducto.Next;
    end; // for
    FrmEspera.Barra.StepIt;
    if ModuloBd.qSS_QProducto.RecordCount > 0 then
      SGproductos.RowCount := SGproductos.RowCount + 1;
    if Codigo.Text <> '0' then
      SGproductos.SetFocus;
    SGproductos.Row := SGproductos.RowCount - 1;
    SGproductos.Col := 1;
    FrmEspera.Barra.StepIt;

    SGproductos.Rows[SGproductos.RowCount - 1].Strings[0] :=
      IntToStr(StrToInt(Codigo.Text) + 1);
    ModuloBd.qSS_QProducto.sql.clear;
    ModuloBd.qSS_QProducto.sql.add
      ('select max(id_producto)+1 as proximo from producto where id_familia = '
      + Codigo.Text); // by alex 12/11/2007
    ModuloBd.qSS_QProducto.open;
    id_prod_tmp := ModuloBd.qSS_QProducto.Fieldbyname('proximo').AsInteger;
    S := 'SELECT id_producto FROM producto WHERE id_producto = ' +
      IntToStr(id_prod_tmp);
    PQueryADO(ModuloBd.qSS_q5, S, 'o',
      'Preguntando si el cod. de producto ya existe');
    ya_existe_codigo := True;
    while ya_existe_codigo do
    begin
      if ModuloBd.qSS_q5.eof then
        ya_existe_codigo := False
      else
      begin
        id_prod_tmp := id_prod_tmp + 1;
        S := 'SELECT id_producto FROM producto WHERE id_producto = ' +
          IntToStr(id_prod_tmp);
        PQueryADO(ModuloBd.qSS_q5, S, 'o',
          'Preguntando si el cod. de producto ya existe');
      end;
    end;

    if not ModuloBd.qSS_QProducto.eof then
      If trim(ModuloBd.qSS_QProducto.Fieldbyname('proximo').Asstring) <> '' then
        SGproductos.Rows[SGproductos.RowCount - 1].Strings[0] :=
          IntToStr(id_prod_tmp);

  end
  else
  begin
    FrmEspera.Barra.StepIt;
    Descripcion.SetFocus;
    ModuloBd.qSS_QProducto.sql.clear;
    FrmEspera.Barra.StepIt;
    ModuloBd.qSS_QProducto.sql.add
      ('select max(id_familia) as id_familia from familia');
    ModuloBd.qSS_QProducto.open;
    FrmEspera.Barra.StepIt;
    Codigo.clear;
    FrmEspera.Barra.StepIt;
    Act_familia.Checked := True;
    Codigo.Text := IntToStr(100 + ModuloBd.qSS_QProducto.Fieldbyname
      ('id_familia').AsInteger);
    FrmEspera.Barra.StepIt;
    Codigo.Enabled := False;
    j := 1;
    while 1 = 1 do
    begin
      FrmEspera.Barra.StepIt;
      ModuloBd.qSS_QProducto.sql.clear;
      FrmEspera.Barra.StepIt;
      ModuloBd.qSS_QProducto.sql.add
        ('select * from producto where id_producto =' +
        IntToStr(StrToInt(Codigo.Text) + j));
      ModuloBd.qSS_QProducto.open;
      if ModuloBd.qSS_QProducto.RecordCount = 0 then
      begin
        FrmEspera.Barra.StepIt;

        SGproductos.Rows[SGproductos.RowCount - 1].Strings[0] :=
          IntToStr(StrToInt(Codigo.Text) + 1);
        ModuloBd.qSS_QProducto.sql.clear;
        ModuloBd.qSS_QProducto.sql.add
          ('select max(id_producto)+1 as proximo from producto where id_familia = '
          + Codigo.Text); // by alex 12/11/2007
        ModuloBd.qSS_QProducto.open;
        if not ModuloBd.qSS_QProducto.eof then
          If trim(ModuloBd.qSS_QProducto.Fieldbyname('proximo').Asstring) <> ''
          then
            SGproductos.Rows[SGproductos.RowCount - 1].Strings[0] :=
              ModuloBd.qSS_QProducto.Fieldbyname('proximo').Asstring;
        Break;
      end;
      j := j + 1;
      FrmEspera.Barra.StepIt;
    end;
    case SGproductos.Col of
      1:
        SGproductos.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      2:
        SGproductos.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      3:
        SGproductos.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
    else
      SGproductos.options := [goVertLine, goHorzLine, goFixedHorzLine,
        goFixedVertLine, goTabs];
    end; // Case
  end; // else

  // CARGAMOS SI/NO EN EL CAMPO LINEA STOCK (LEEMOS)
  for i := 1 to SGproductos.RowCount - 2 do
  // NO TOMAMOS LA ULTIMA FILA PORQUE ESTA VACIA
  begin
    SGproductos.Col := 10; // LINEA STOCK
    sql := 'SELECT id_producto FROM producto_stock WHERE ' + 'id_producto=''' +
      SGproductos.Cells[0, i] + '''';
    PQueryADO(ModuloBd.Qss_QLineaStock, sql, 'o',
      'Tratando de consultar linea stock');
    if ModuloBd.Qss_QLineaStock.RecordCount = 1 then
      SGproductos.Cells[SGproductos.Col, i] := 'SI'
    else
      SGproductos.Cells[SGproductos.Col, i] := 'NO';
  end;
  // DAR EL FOCO A LA ULTIMA FILA, PRIMERA COLUMNA
  SGproductos.Row := SGproductos.RowCount - 1;
  SGproductos.Col := 1;

  // SI ES TIPO FAMILIA MAESTRA DESACTIVAMOS COMBO FAMILIA MAESTRA
  if trim(Clase.Text) = 'Familia Maestra' then
  begin
    Base.clear;
    Base.Enabled := False;
    LaTelCa.Enabled := False;
  end
  else
  begin
    LlenarCombo(Base, 'Familia', 'Descripcion', Codigo.Text, 'id_familia');
    Base.Enabled := True;
    LaTelCa.Enabled := True;
  end;

  qSS_Qreceta.close;
  qSS_Qreceta.open;

  FrmEspera.close;

end;

procedure TFormIngresarFamilia.SGProductosSelectCell(Sender: TObject;
  Col, Row: Integer; var CanSelect: Boolean);
begin
  if Edita_precio = True then
  begin
    case Col of
      1:
        SGproductos.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      2:
        SGproductos.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      3:
        SGproductos.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      4:
        SGproductos.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      5:
        SGproductos.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      6:
        SGproductos.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      7:
        SGproductos.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      8:
        SGproductos.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      9:
        SGproductos.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      10:
        SGproductos.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      12:
        SGproductos.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      13:
        SGproductos.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      15:
        SGproductos.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      16:
        SGproductos.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      17:
        if trim(SGproductos.Cells[5, SGproductos.Row]) <> '' then
          SGproductos.options := [goVertLine, goHorzLine, goFixedHorzLine,
            goFixedVertLine, goTabs]
        Else
          SGproductos.options := [goEditing, goVertLine, goHorzLine,
            goFixedHorzLine, goFixedVertLine, goTabs];

      18:
        SGproductos.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
    else
      SGproductos.options := [goVertLine, goHorzLine, goFixedHorzLine,
        goFixedVertLine, goTabs];
    end;
  end
  else
  begin
    case Col of
      1:
        SGproductos.options := [goVertLine, goHorzLine, goFixedHorzLine,
          goFixedVertLine, goTabs];
      2:
        SGproductos.options := [goVertLine, goHorzLine, goFixedHorzLine,
          goFixedVertLine, goTabs];
      3:
        SGproductos.options := [goVertLine, goHorzLine, goFixedHorzLine,
          goFixedVertLine, goTabs];
      4:
        SGproductos.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      5:
        SGproductos.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      6:
        SGproductos.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      7:
        SGproductos.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      8:
        SGproductos.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      9:
        SGproductos.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      10:
        SGproductos.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      12:
        SGproductos.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      13:
        SGproductos.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      15:
        SGproductos.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      16:
        SGproductos.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
      17:
        if SGproductos.Cells[5, SGproductos.Row] <> '' then
          SGproductos.options := [goVertLine, goHorzLine, goFixedHorzLine,
            goFixedVertLine, goTabs]
        Else
          SGproductos.options := [goEditing, goVertLine, goHorzLine,
            goFixedHorzLine, goFixedVertLine, goTabs];
      18:
        SGproductos.options := [goEditing, goVertLine, goHorzLine,
          goFixedHorzLine, goFixedVertLine, goTabs];
    else
      SGproductos.options := [goVertLine, goHorzLine, goFixedHorzLine,
        goFixedVertLine, goTabs];
    end;
  end;
end;

procedure TFormIngresarFamilia.chk_tabletClick(Sender: TObject);
begin
  if chk_tablet.Checked = True then
  begin
    txt_prioridad.Visible := True;
    Label6.Visible := True;
  end
  else
  begin
    Label6.Visible := False;
    txt_prioridad.Visible := False;
  end;

end;

procedure TFormIngresarFamilia.SGProductosKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
  i, Code: Integer;
  unidad, coma: string;
  fl: extended;
begin
  coma := Char(39);
  if (Key in [VK_TAB]) then
  begin
    if (SGproductos.Col = 0) or (SGproductos.Col = 1) or (SGproductos.Col = 2)
      or (SGproductos.Col = 3) then
    begin
      ClaseProd.Visible := False;
      ProdFam.Visible := False;
      receta.Visible := False;
      cbx_pv.Visible := False;
    end;
    if SGproductos.Col = 1 then
      if SGproductos.Rows[SGproductos.Row].Strings[1] = '' then
      begin
        SGproductos.Col := SGproductos.Col - 1;
        ShowMessage('Escriba descripcion del producto');
      end;
    if SGproductos.Col = 2 then
      if (SGproductos.Rows[SGproductos.Row].Strings[2] <> '') then
      begin
        // aqui validar para que acepte decimales
        if USAR_DECIMALES then
          Val(SGproductos.Rows[SGproductos.Row].Strings[2], fl, Code)
        else
          Val(SGproductos.Rows[SGproductos.Row].Strings[2], i, Code);

        if (Code <> 0) then
        begin
          SGproductos.Col := SGproductos.Col - 1;
          ShowMessage('Escriba solo caracteres NUMERICOS');
          SGproductos.Rows[SGproductos.Row].Strings[2] := '';
        end
      end
      else
        SGproductos.Col := 2;
    if SGproductos.Col = 3 then
      if SGproductos.Rows[SGproductos.Row].Strings[3] <> '' then
      begin
        // aqui validar para que acepte decimales
        if USAR_DECIMALES then
          Val(SGproductos.Rows[SGproductos.Row].Strings[3], fl, Code)
        else
          Val(SGproductos.Rows[SGproductos.Row].Strings[3], i, Code);

        if (Code <> 0) then
        begin
          SGproductos.Col := SGproductos.Col - 1;
          ShowMessage('Escriba solo caracteres NUMERICOS');
          SGproductos.Rows[SGproductos.Row].Strings[3] := '';
        end
      end
      else
        SGproductos.Col := 3;
    if SGproductos.Col = 4 then
      if SGproductos.Rows[SGproductos.Row].Strings[4] <> '' then
      begin
        // aqui validar para que acepte decimales
        if USAR_DECIMALES then
          Val(SGproductos.Rows[SGproductos.Row].Strings[4], fl, Code)
        else
          Val(SGproductos.Rows[SGproductos.Row].Strings[4], i, Code);

        if (Code <> 0) then
        begin
          SGproductos.Col := SGproductos.Col - 1;
          ShowMessage('Escriba solo caracteres NUMERICOS');
          SGproductos.Rows[SGproductos.Row].Strings[4] := '';
        end
      end
      else
        SGproductos.Col := 4;
    unidad := SGproductos.Rows[SGproductos.Row].Strings[0];
    if SGproductos.Col = 6 then
      if SGproductos.Rows[SGproductos.Row].Strings[6] <> '' then
      begin
        marca1 := 'ProdFam';
        Application.CreateForm(TFormFamiliaProducto, FormFamiliaProducto);
        FormFamiliaProducto.EBus.Text := SGproductos.Rows[SGproductos.Row]
          .Strings[6];
        FormFamiliaProducto.Txt_NomProducto.Text := SGproductos.Rows
          [SGproductos.Row].Strings[1];
        FormFamiliaProducto.RBNombre.Checked := True;
        FormFamiliaProducto.ShowModal;
        FormFamiliaProducto.Destroy;
        // Application.CreateForm(TFormFamiliaProducto, FormFamiliaProducto);
      end

  end; // if (Key in [VK_tab])
  if (SGproductos.Col = 0) or (SGproductos.Col = 1) or (SGproductos.Col = 2) or
    (SGproductos.Col = 3) then
  begin
    ClaseProd.Visible := False;
    ProdFam.Visible := False;
    receta.Visible := False;
    cbx_pv.Visible := False;
  end;

  // if
end;

procedure TFormIngresarFamilia.Receta_exChange(Sender: TObject);
begin
  // SGProductos.rows[SGProductos.row].Strings[5]:=Receta.Text;
end;

procedure TFormIngresarFamilia.ProdFamChange(Sender: TObject);
begin
  SGproductos.Rows[SGproductos.Row].Strings[6] := ProdFam.Text;
end;

procedure TFormIngresarFamilia.ClaseProdChange(Sender: TObject);
begin
  // SGProductos.rows[SGProductos.row].Strings[7]:=ClaseProd.Text;
  // ClaseProd.Text:='';
end;

procedure TFormIngresarFamilia.SGProductosClick(Sender: TObject);
var
  S: String;
begin
  if SGproductos.Col = 5 then
  begin
    if HABILITA_INVENTARIO then
    begin
      receta.Visible := True;
      receta.SetFocus;
    end
    else
    begin
      receta.Visible := False;
    end;

    ClaseProd.Visible := False;
    ProdFam.Visible := False;
    cbx_pv.Visible := False;
  end;
  if SGproductos.Col = 7 then
  begin
    ClaseProd.Visible := True;
    ClaseProd.ItemIndex := -1;
    ClaseProd.SetFocus;
    ProdFam.Visible := False;
    receta.Visible := False;
    cbx_pv.Visible := False;
  end;
  if (SGproductos.Col = 0) or (SGproductos.Col = 1) or (SGproductos.Col = 2) or
    (SGproductos.Col = 3) or (SGproductos.Col = 4) or (SGproductos.Col = 6) then
  begin
    ClaseProd.Visible := False;
    ProdFam.Visible := False;
    receta.Visible := False;
    cbx_pv.Visible := False;
  end;

  if (SGproductos.Col = 6) then
    SGproductos.Hint := SGproductos.Rows[SGproductos.Row].Strings[6];

  if (SGproductos.Col = 8) then
  begin
    ClaseProd.Visible := False;
    ProdFam.Visible := False;
    receta.Visible := False;
    cbx_pv.Visible := True;
    If cbx_pv.items.Count > 0 then
      cbx_pv.ItemIndex := -1;
    cbx_pv.SetFocus;
  end;

  if (SGproductos.Col = 9) then
  begin
    ClaseProd.Visible := False;
    ProdFam.Visible := False;
    receta.Visible := False;
    cbx_pv.Visible := False;
  end;

  if (SGproductos.Col = 10) then
  begin
    ClaseProd.Visible := False;
    ProdFam.Visible := False;
    receta.Visible := False;
    cbx_pv.Visible := False;
  end;

  if (SGproductos.Col = 12) then
  begin
    ClaseProd.Visible := False;
    ProdFam.Visible := False;
    receta.Visible := False;
    cbx_pv.Visible := False;
  end;

end;

procedure TFormIngresarFamilia.CancelarClick(Sender: TObject);
var
  i: Integer;
  clase1, prodfamreq, precio1, precio2, receta1: string;
begin

  // Se anula movimientos de ingreso o eliminación
  { if Txt_Elimine.text = 'SI' then begin
    ModuloBD.qSS_Query1.Close;
    ModuloBD.qSS_Query1.SQL.Clear;
    ModuloBD.qSS_Query1.SQL.Add('ROLLBACK');
    ModuloBD.qSS_Query1.ExecSQL;
    end; }
  close;
  FormMFamilia.qSS_QFamilia.close;
  FormMFamilia.qSS_QFamilia.open;

end;

procedure TFormIngresarFamilia.AceptarClick(Sender: TObject);
var

   i, j, Code, EsExtra, EsPrincipal, EsAccesorioDely, EsDespachoDely, ImprimePrcta,
   EsFamiliaCompania, EsFamiliaCover, tablet_familia, prioridad_familia, prioridad,
   tablet, familia_act : integer;

   squery, clase1, mayor1, receta1, precio1, precio2, precio3, prodfamreq, id_pv,
   S, activo, ranchohipo, ranchoapoyo, ranchonormal, HappyHour, NewProdFamReq,
   tiempo_preparacion, CodRecetaSoftland, NombreLog, IdCocinero : string;

   Error: boolean;

   Cantidad, costo, Desc_prod: real;

   json: TextFile;

begin

   squery := 'select conex_cloud from conf_sistema';
   ModuloBd.qSS_QProducto.close;
   ModuloBd.qSS_QProducto.sql.clear;
   ModuloBd.qSS_QProducto.sql.add(squery);
   ModuloBd.qSS_QProducto.open;

   if ModuloBd.qSS_QProducto.Fieldbyname('conex_cloud').AsInteger = 1 then
   begin
     Application.Title := 'Aviso';
     ShowMessage('Conexión cloud reestablecida' + chr(13) +
       'Debe crear los FAMILIAS Y PRODUCTOS en la Web.');
     exit;
   end;

   if Act_familia.Checked = False then
   begin
     if MessageDlg('La familia al estar desactivada ' + chr(13) +
       'El total de los productos serán desactivados ' + chr(13) + chr(13) +
       '¿Desea continuar ?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
     begin
       exit;
     end;
   end;

   if (Base.Text = Requerida.Text) and (Base.Text <> '') then
   begin
     Application.Title := 'Aviso';
     Requerida.ItemIndex := -1;
     ShowMessage('No puede ser requerida de si misma');
     exit;
   end;

   if Requerida.Text <> '' then
   begin
     ModuloBd.qSS_QProducto.sql.clear;
     ModuloBd.qSS_QProducto.sql.add('select * from  familia where descripcion=' +
       Char(39) + Requerida.Text + Char(39));
     ModuloBd.qSS_QProducto.open;
     prodfamreq := ModuloBd.qSS_QProducto.Fieldbyname('id_familia').Asstring;

     squery := 'Select * from familia where fambase=' + prodfamreq;
     ModuloBd.qSS_QProducto.sql.clear;
     ModuloBd.qSS_QProducto.sql.clear;
     ModuloBd.qSS_QProducto.sql.add(squery);
     ModuloBd.qSS_QProducto.open;

     if not ModuloBd.qSS_QProducto.eof then
     begin
       Application.Title := 'Aviso';
       Requerida.ItemIndex := -1;
       MaxReq.Text := '0';
       ShowMessage('La familia requerida posee sub familias');
       exit;
     end;
   end;

   if Act_familia.Checked = True then
     familia_act := 1
   else
     familia_act := 0;

   if chk_tablet.Checked = True then
   begin
     tablet_familia := 1;
   end
   else
   begin
     tablet_familia := 0;
   end;

   if txt_prioridad.Text = '' then
   begin
     prioridad_familia := 0;
   end
   else
   begin
     prioridad_familia := StrToInt(txt_prioridad.Text);
   end;

   if Codigo.Text = '0' then
     exit;

   Error := False;
   for i := 1 to SGproductos.RowCount - 1 do
   begin
     if (SGproductos.Rows[i].Strings[2] <> '') then
     begin
       Val(SGproductos.Rows[i].Strings[2], Cantidad, Code);
       if (Code <> 0) or (Cantidad < 0) then
         Error := True;
     end;
     if (SGproductos.Rows[i].Strings[3] <> '') then
     begin
       Val(SGproductos.Rows[i].Strings[3], Cantidad, Code);
       if (Code <> 0) or (Cantidad < 0) then
         Error := True;
     end;

     if (SGproductos.Rows[i].Strings[4] <> '') then
     begin
       Val(SGproductos.Rows[i].Strings[4], Cantidad, Code);
       if (Code <> 0) or (Cantidad < 0) then
         Error := True;
     end;
   end;

   if Error then
   begin
     ShowMessage('Existe un error en Precio' + chr(VK_RETURN) +
       'Debe Ingresar Sólo Números y Mayor que Cero');
     exit;
   end;

   FormMFamilia.EBus.Text := '';
   FormMFamilia.qSS_QFamilia.Filter := '';
   if trim(Descripcion.Text) = '' then
   begin
     ShowMessage('FALTA EL NOMBRE DE LA FAMILIA.');
     Descripcion.SetFocus;
     exit;
   end;

   if Clase.Text = '' then
   begin
     ShowMessage('FALTA LA CLASE DE LA FAMILIA.');
     Clase.SetFocus;
     exit;
   end;
   if Mayor.Text = '' then
   begin
     ShowMessage('FALTA EL GRUPO MAYOR DE LA FAMILIA.');
     Mayor.SetFocus;
     exit;
   end;

   for j := 1 to SGproductos.RowCount - 1 do
   begin
     If (SGproductos.Rows[j].Strings[1] <> '') then
     begin
       If (SGproductos.Rows[j].Strings[2] = '') then
       begin
         ShowMessage('FALTA EL "PRECIO 1" DE ALGUN PRODUCTO.');
         exit;
       end;

       If (SGproductos.Rows[j].Strings[7] = '') then
       begin
         ShowMessage('FALTA LA CLASE DE ALGUN PRODUCTO.');
         exit;
       end;
     end;

     If (trim(SGproductos.Rows[j].Strings[1]) = '') and
       (SGproductos.Rows[j].Strings[2] <> '') then
     begin
       ShowMessage('FALTA NOMBRE PRODUCTO.');
       exit;
     end;
   end;

   if (trim(Clase.Text) = 'Sub Familia') and (trim(Base.Text) = '') then
   begin
     Application.MessageBox('¡Seleccione Familia Maestra!', 'Mensaje',
       +MB_OK + MB_ICONERROR);
     Base.SetFocus;
     exit;
   end;

   if Txt_Elimine.Text = 'SI' then
   begin
     ModuloBd.qSS_Query1.close;
     ModuloBd.qSS_Query1.sql.clear;
     ModuloBd.qSS_Query1.sql.add('COMMIT');
     ModuloBd.qSS_Query1.ExecSQL;
   end;

   try

     squery := 'SELECT id_producto,nombre,descripcion,id_familia,precio1,precio2,precio3,id_receta,prodfamreq,claseproducto,id_pv FROM producto WHERE id_producto=99999';
     ModuloBd.qSS_QProducto.sql.clear;
     ModuloBd.qSS_QProducto.sql.add(squery);
     ModuloBd.qSS_QProducto.open;

     squery := 'SELECT ID_FAMILIA, NOMBRE, DESCRIPCION, CLASE, FAMBASE, FAMREQ, ID_GRUPOMAYOR, ID_GRUPOREPORTE, MAX_DESCUENTO FROM familia WHERE id_familia=99999';
     ModuloBd.qSS_QProducto.sql.clear;
     ModuloBd.qSS_QProducto.sql.add(squery);
     ModuloBd.qSS_QProducto.open;

   except

     ShowMessage('HAY UN PROBLEMA CON LA TABLA PRODUCTO o FAMILIA (falta algun campo), COMUNIQUESE CON SOPORTE.');
     exit;

   end;

   if cbx_cocinero.Text = '' then
     IdCocinero := '0'
   else
     IdCocinero := IntToStr(cbx_cocinero.KeyValue);

   ranchonormal := '0';
   ranchohipo := '0';
   ranchoapoyo := '0';

   S := 'select codigo,valor,activo from parametro where codigo=246';
   ModuloBd.qSS_Query5.close;
   ModuloBd.qSS_Query5.sql.clear;
   ModuloBd.qSS_Query5.sql.add(S);
   ModuloBd.qSS_Query5.open;

   for i := 1 to SGproductos.RowCount - 1 do
   begin
     ModuloBd.qSS_QProducto.sql.clear;
     ModuloBd.qSS_QProducto.sql.add('select * from  clase_producto where Nombre='
       + Char(39) + SGproductos.Rows[i].Strings[7] + Char(39));
     ModuloBd.qSS_QProducto.open;
     clase1 := ModuloBd.qSS_QProducto.Fieldbyname('id_claseproducto').Asstring;

     if (HABILITA_INVENTARIO = True) and (USA_COSTO_PRODUCTO = False) then
     begin
       if trim(SGproductos.Rows[i].Strings[5]) = '' then
       begin
         receta1 := 'NULL';
         costo := 0;
       end
       else
       begin
         ModuloBd.qSS_QProducto.sql.clear;
         ModuloBd.qSS_QProducto.sql.add('select * from Receta where Nombre=' +
           '''' + SGproductos.Rows[i].Strings[5] + '''');
         ModuloBd.qSS_QProducto.open;
         receta1 := ModuloBd.qSS_QProducto.Fieldbyname('id_receta').Asstring;
         costo := ModuloBd.qSS_QProducto.Fieldbyname('costoporcion').AsFloat;
         if (receta1 = '') then
           receta1 := 'NULL';
       end;
     end;

     if (HABILITA_INVENTARIO = False) and (USA_COSTO_PRODUCTO = True) then
     begin
       if trim(SGproductos.Rows[i].Strings[17]) = '' then
         costo := 0.00
       else
         costo := StrToFloat(SGproductos.Rows[i].Strings[17]);

       receta1 := 'NULL';
     end;

     if (HABILITA_INVENTARIO = True) and (USA_COSTO_PRODUCTO = True) then
     begin
       if (trim(SGproductos.Rows[i].Strings[5]) = '') and
         (trim(SGproductos.Rows[i].Strings[17]) = '') then
       begin
         costo := 0.00;
         receta1 := 'NULL';
       end;

       if (trim(SGproductos.Rows[i].Strings[5]) <> '') then
       begin
         ModuloBd.qSS_QProducto.sql.clear;
         ModuloBd.qSS_QProducto.sql.add('select * from Receta where Nombre=' +
           '''' + SGproductos.Rows[i].Strings[5] + '''');
         ModuloBd.qSS_QProducto.open;
         receta1 := ModuloBd.qSS_QProducto.Fieldbyname('id_receta').Asstring;
         costo := ModuloBd.qSS_QProducto.Fieldbyname('costoporcion').AsFloat;
         if (receta1 = '') then
         begin
           receta1 := 'NULL';
           costo := StrToFloat(SGproductos.Rows[i].Strings[17]);
         end;
       end
       Else
       begin
         try
           costo := StrToFloat(SGproductos.Rows[i].Strings[17]);
         Except
           costo := 0.00;
         end;
         receta1 := 'NULL';
       end;
     end;

     if (HABILITA_INVENTARIO = False) and (USA_COSTO_PRODUCTO = False) then
     begin
       receta1 := 'NULL';
       costo := 0.00;
     end;

     if trim(SGproductos.Rows[i].Strings[6]) = '' then
     begin
       prodfamreq := 'NULL';
       Txt_MaxProdFamReq.Text := '0';
     end
     else
     begin
       ModuloBd.qSS_QProducto.sql.clear;
       ModuloBd.qSS_QProducto.sql.add('select * from familia  where descripcion='
         + Char(39) + SGproductos.Rows[i].Strings[6] + Char(39));
       ModuloBd.qSS_QProducto.open;

       if ModuloBd.qSS_QProducto.eof then
       begin
         prodfamreq := 'NULL';
         Txt_MaxProdFamReq.Text := '0';
       end;

       if Uppercase(SGproductos.Rows[i].Strings[6]) = Uppercase(Base.Text) then
       begin
         ShowMessage('La familia requerida no puede ser la igual a la maestra');
         SGproductos.Rows[i].Strings[6] := '';
         exit;
       end;

       prodfamreq := ModuloBd.qSS_QProducto.Fieldbyname('id_familia').Asstring;
       // VALIDACION, EN CASO DE QUE EXISTA YA EN LOS REGISTROS.
       S := 'select prodfamreq, maxfamreq from producto where ' +
         ' id_producto = ' + SGproductos.Rows[i].Strings[0];
       PQueryADO(ModuloBd.qSS, S, 'o', 'revisando famreq');
       NewProdFamReq := ModuloBd.qSS.Fieldbyname('prodfamreq').Asstring;
       if NewProdFamReq = '' then
         Txt_MaxProdFamReq.Text := trim(SGproductos.Rows[i].Strings[11])
       else if (prodfamreq = NewProdFamReq) and
         (trim(SGproductos.Rows[i].Strings[11]) = '') then
         Txt_MaxProdFamReq.Text := ModuloBd.qSS.Fieldbyname('maxfamreq').Asstring
       else
         Txt_MaxProdFamReq.Text := trim(SGproductos.Rows[i].Strings[11]);
     end;

     if prodfamreq = '' then
     begin
       prodfamreq := 'NULL';
       Txt_MaxProdFamReq.Text := '0';
     end;
     if trim(SGproductos.Rows[i].Strings[2]) = '' then
       precio1 := '0.00'
     else
       precio1 := SGproductos.Rows[i].Strings[2];

     if trim(SGproductos.Rows[i].Strings[3]) = '' then
       precio2 := '0.00'
     else
       precio2 := SGproductos.Rows[i].Strings[3];

     if trim(SGproductos.Rows[i].Strings[4]) = '' then
       precio3 := '0.00'
     else
       precio3 := SGproductos.Rows[i].Strings[4];

     if trim(SGproductos.Rows[i].Strings[18]) = '' then
       Desc_prod := 100.00
     else
       Desc_prod := StrToFloat(SGproductos.Rows[i].Strings[18]);

     if Desc_prod > 100 then
     begin
       ShowMessage('El Descuento para ' + SGproductos.Rows[i].Strings[1] +
         chr(13) + 'No puede ser mayor a 100%');
       SGproductos.Rows[i].Strings[18] := '100';
       exit;
     end;

     ModuloBd.qSS_QProducto.sql.clear;

     if trim(SGproductos.Rows[i].Strings[8]) = '' then
     begin
       id_pv := 'NULL'
     end
     else
     begin
       S := 'SELECT id_pv FROM periodo_venta WHERE nombre=''' + SGproductos.Rows
         [i].Strings[8] + '''';
       PQueryADO(ModuloBd.qSS, S, 'o', 'guardando familia producto, pv');
       id_pv := ModuloBd.qSS.Fieldbyname('id_pv').Asstring;
     end;

     // ACTIVO
     if Uppercase(trim(SGproductos.Rows[i].Strings[9])) = 'SI' then
       activo := '1'
     else
       activo := '0';

     if ModuloBd.qSS_Query5.Fieldbyname('valor').AsInteger = 1 then
     begin
       if Uppercase(trim(SGproductos.Rows[i].Strings[19])) = 'SI' then
         ranchohipo := '1'
       else
         ranchohipo := '0';

       if Uppercase(trim(SGproductos.Rows[i].Strings[20])) = 'SI' then
         ranchonormal := '1'
       else
         ranchonormal := '0';

       if Uppercase(trim(SGproductos.Rows[i].Strings[21])) = 'SI' then
         ranchoapoyo := '1'
       else
         ranchoapoyo := '0';

     end;

     if Act_familia.Checked = False then
       activo := '0';

     // LINEA DE STOCK -------------------------------------

     if Uppercase(trim(SGproductos.Rows[i].Strings[10])) = 'SI' then
     begin

       S := 'select id_producto_in from producto_stock_embudo where id_producto_in = '''
         + SGproductos.Rows[i].Strings[0] +
         ''' and (id_producto_in <> id_producto_out)';
       PQueryADO(ModuloBd.Qss_QLineaStock, S, 'o', 'buscando');

       if ModuloBd.Qss_QLineaStock.eof then
       begin // si no tiene asociaciones
         // GRABAR
         S := 'INSERT INTO producto_stock(id_producto,stockini,stockactual,stockmin) '
           + 'VALUES ' + '(''' + SGproductos.Cells[0, i] + ''',0,0,0)';
         PQueryADO(ModuloBd.Qss_QLineaStock, S, 'e',
           'Tratando de grabar producto');

         S := 'INSERT INTO producto_stock_embudo(id_producto_in, id_producto_out) '
           + 'VALUES ' + '(''' + SGproductos.Cells[0, i] + ''',''' +
           SGproductos.Cells[0, i] + ''')';
         PQueryADO(ModuloBd.Qss_QLineaStock, S, 'e',
           'Tratando de grabar producto');
       end
       else
       begin
         ShowMessage('El producto: ''' + SGproductos.Cells[1, i] +
           ''' no puede llevar stock ' + chr(13) +
           'pues está Liado al stock de otro producto.');
         exit;
       end;

     end
     else
     begin
       S := 'delete from producto_stock where id_producto = ''' +
         SGproductos.Cells[0, i] + '''';
       PQueryADO(ModuloBd.Qss_QLineaStock, S, 'e',
         'Tratando de grabar producto');

       S := 'delete from producto_stock_embudo where id_producto_out = ''' +
         SGproductos.Cells[0, i] + '''';
       PQueryADO(ModuloBd.Qss_QLineaStock, S, 'e',
         'Tratando de grabar producto');
     end;

     if trim(SGproductos.Rows[i].Strings[12]) = '' then
       tiempo_preparacion := 'NULL'
     else
       tiempo_preparacion := trim(SGproductos.Rows[i].Strings[12]);

     if (trim(SGproductos.Rows[i].Strings[15]) = '') or
       (trim(SGproductos.Rows[i].Strings[15]) = 'NO') then
       tablet := 0
     else
       tablet := 1;

     if trim(SGproductos.Rows[i].Strings[16]) = '' then
       prioridad := 0
     else
       prioridad := StrToInt(trim(SGproductos.Rows[i].Strings[16]));

     if SGproductos.Rows[i].Strings[0] <> '' then
     begin
       ModuloBd.qSS_Qlee.sql.clear;
       ModuloBd.qSS_Qlee.sql.add('delete from producto where id_producto=' +
         SGproductos.Rows[i].Strings[0]);
       ModuloBd.qSS_Qlee.ExecSQL;
     end;

     if activo = '0' then
       tablet := 0;

     // Receta softland
     CodRecetaSoftland := trim(SGproductos.Rows[i].Strings[13]);

     ModuloBd.qSS_Qlee.sql.clear;
     ModuloBd.qSS_Qlee.sql.add('delete from producto where id_producto=' +
       SGproductos.Rows[i].Strings[0]);
     ModuloBd.qSS_Qlee.ExecSQL;

     SGproductos.Rows[i].Strings[1] :=
       QuitarAcentos(SGproductos.Rows[i].Strings[1]);

     squery := 'insert into producto (id_producto, nombre, descripcion, id_familia, precio1, precio2, precio3,'
              +'id_receta, prodfamreq, claseproducto, id_pv, activo, RANCHO_HIPOCALORICO, RANCHO_NORMAL,'
              +'RANCHO_APOYO, maxfamreq, tiempo_preparacion, receta_softland, costo, PORCENT_DESCTO, cocinero,'
              +'tablet, subida_cloud, prioridad, color, id_comision, centralizado) values('
              + SGproductos.Rows[i].Strings[0] + ','
              + '''' + 'F' + Codigo.Text + 'P' + SGproductos.Rows[i].Strings[0] + ''','
              + '''' + Text2BD(SGproductos.Rows[i].Strings[1]) + ''','
              + Codigo.Text + ','
              + precio1 + ','
              + precio2 + ','
              + precio3 + ','
              + receta1 + ','
              + prodfamreq + ','
              + clase1 + ','
              + id_pv + ','
              + activo + ','
              + ranchohipo + ','
              + ranchonormal + ','
              + ranchoapoyo + ','
              + Txt_MaxProdFamReq.Text + ','
              + tiempo_preparacion + ','
              + '''' + CodRecetaSoftland + ''','
              + '''' + FloatToStr(costo) + ''','
              + '''' + FloatToStr(Desc_prod) + ''','
              + '''' + IdCocinero + ''','
              + '''' + IntToStr(tablet) + ''','
              + '0,'
              + '''' + IntToStr(prioridad) + ''','
              + '''' + SGproductos.Rows[i].Strings[14] + ''','
              + '''' + ID_COMISION_CENTRALIZADO + ''','
              + '1)';

     if (trim(SGproductos.Rows[i].Strings[0]) <> '') and (trim(SGproductos.Rows[i].Strings[1]) <> '') and
        (trim(SGproductos.Rows[i].Strings[7]) <> '') then begin

        PQueryADO(ModuloBd.qSS_QProducto, squery, 'e', '');

        if (precio1 <> 'NULL') and (receta1 <> 'NULL') then begin

          squery := 'update Receta set precio=' + precio1 + ', subida_cloud=0 where id_receta=' + receta1;
          PQueryADO(ModuloBd.qSS_QProducto, squery, 'e', '');

        end;

     end;;

     if activo = '0' then begin

       NombreLog := ExtractFilePath(ParamStr(0)) + 'CorreccionFamilias.txt';
       AssignFile(json, NombreLog);
         {$I-}
       append(json);
         {$I+}

       if IOResult <> 0 then
         Rewrite(json);

       S := 'select pro.id_producto as id,pro.descripcion as producto,dp.ETIQUETA as etiqueta,'
         + 'p.NOMBRE as pantalla,p.id_pantalla as id_p from producto pro, detalle_pantalla dp, pantalla p'
         + ' where dp.FUNCION=27 and dp.VALOR=pro.id_producto and p.ID_PANTALLA=dp.ID_PANTALLA '
         + 'and pro.id_producto=' + SGproductos.Rows[i].Strings[0] +
         ' and pro.activo=0';
       PQueryADO(ModuloBd.qSS, S, 'o', 'Valido las familia Inactiva');

       while not ModuloBd.qSS.eof do  begin

         Writeln(json, DateToSTr(Date()) + ' ' + TimeToStr(Time()) +
           ' Se desactiva el producto ' + ModuloBd.qSS.Fieldbyname('producto')
           .Asstring + ' de la pantalla ' + ModuloBd.qSS.Fieldbyname('pantalla')
           .Asstring + ' etiqueta ' + ModuloBd.qSS.Fieldbyname('etiqueta')
           .Asstring);

         S := 'update detalle_pantalla set valor='''' ' +
           'where funcion=27 and id_pantalla=' + ModuloBd.qSS.Fieldbyname('id_p')
           .Asstring + ' and valor=' + ModuloBd.qSS.Fieldbyname('id').Asstring;
         PQueryADO(ModuloBd.qSS_QProducto, S, 'e', '');

         ModuloBd.qSS.Next;

       end;

       CloseFile(json);

       S := 'update detalle_pantalla set valor='''' where funcion=27 and  valor='
         + SGproductos.Rows[i].Strings[0];

       PQueryADO(ModuloBd.qSS_QProducto, S, 'e', '');

     end;

     if Act_familia.Checked = False then begin

       S := 'update detalle_pantalla set valor='''' where funcion=27 and  valor='
         + SGproductos.Rows[i].Strings[0];
       PQueryADO(ModuloBd.qSS_QProducto, S, 'e', '');

     end;

   end;

   ModuloBd.qSS_QProducto.sql.clear;
   ModuloBd.qSS_QProducto.sql.add('select * from  GrupoMayor where Nombre='''+Mayor.Text+'''');
   ModuloBd.qSS_QProducto.open;

   mayor1 := ModuloBd.qSS_QProducto.Fieldbyname('id_grupomayor').Asstring;

   if   trim(Base.Text) = ''
   then receta1 := 'Null'
   else begin

     ModuloBd.qSS_QProducto.sql.clear;
     ModuloBd.qSS_QProducto.sql.add('select * from  familia where descripcion='''+Base.Text+'''');
     ModuloBd.qSS_QProducto.open;

     receta1 := ModuloBd.qSS_QProducto.Fieldbyname('id_familia').Asstring;

   end;

   if   trim(Requerida.Text) = ''
   then prodfamreq := 'Null'
   else begin

     ModuloBd.qSS_QProducto.sql.clear;
     ModuloBd.qSS_QProducto.sql.add('select * from  familia where descripcion='''+Requerida.Text+'''');
     ModuloBd.qSS_QProducto.open;

     prodfamreq := ModuloBd.qSS_QProducto.Fieldbyname('id_familia').Asstring;

   end;

   if   Clase.Text = 'Familia Maestra'
   then clase1 := '1'
   else
   if   Clase.Text = 'Sub Familia'
   then clase1 := '2';

   if   clase1 = '2'
   then tablet_familia := 0;

   if   chkHappy.Checked = True
   then HappyHour := '1'
   else HappyHour := '0';

   if   trim(MaxReq.Text) = ''
   then MaxReq.Text := '0';

   if USA_VISUALIZADOR_COMANDAS then begin

     if   chk_extras.Checked
     then EsExtra := 1
     else EsExtra := 0;

     if   chk_principal.Checked
     then EsPrincipal := 1
     else EsPrincipal := 0;

   end
   else
   begin

     EsExtra := 0;
     EsPrincipal := 0;

   end;

   if USA_ACCESORIOS_DELY then begin

     if   chk_accesorio_dely.Checked
     then EsAccesorioDely := 1
     else EsAccesorioDely := 0;

     if   chk_FamDespacho.Checked
     then EsDespachoDely := 1
     else EsDespachoDely := 0;

   end
   else
   begin

     EsAccesorioDely := 0;
     EsDespachoDely := 0;

   end;

   if   chk_printprecuenta.Checked
   then ImprimePrcta := 1
   else ImprimePrcta := 0;

   if   chk_propina_compania.Checked
   then EsFamiliaCompania := 1
   else EsFamiliaCompania := 0;

   if   chk_escover.Checked
   then EsFamiliaCover := 1
   else EsFamiliaCover := 0;

   if Marca.Text <> '1' then begin

     S := 'insert into familia (id_familia, nombre, descripcion, clase, Fambase, famreq,'
         +'id_grupomayor, max_descuento, happyhour, maxreq, centro_costo, extra, familia_principal_vc,'
         +'id_cocinero, accesorios_dely, despacho_dely, imprime_hora_precuenta, propina_compania,'
         +'tablet, prioridad, subida_cloud, activo, familia_cover, id_comision, centralizado) values('
         +Codigo.Text + ','
         + '''Familia' + Codigo.Text + ''','
         + '''' + Descripcion.Text + ''','
         + clase1 + ','
         + receta1 + ','
         + prodfamreq + ','
         + mayor1 + ','
         + txt_maxDesc.Text + ','
         + HappyHour + ','
         + MaxReq.Text + ','
         + '''' + Txt_CentroCosto.Text + ''','
         + IntToStr(EsExtra) + ','
         + IntToStr(EsPrincipal) + ','
         + IdCocinero + ','
         + IntToStr(EsAccesorioDely) + ','
         + IntToStr(EsDespachoDely) + ','
         + IntToStr(ImprimePrcta) + ','
         + IntToStr(EsFamiliaCompania) + ','
         + IntToStr(tablet_familia) + ','
         + IntToStr(prioridad_familia) + ','
         + '0,'
         + IntToStr(familia_act) + ','
         + IntToStr(EsFamiliaCover) + ','
         + '''' + ID_COMISION_CENTRALIZADO + ''','
         + '1)';

     PQueryADO(ModuloBd.qSS_QProducto, S, 'e', '');

   end
   else
   begin

     S := 'update familia set '
        + 'nombre=''Familia' + Codigo.Text + ''','
        + 'descripcion=''' + Descripcion.Text + ''','
        + 'clase=' + clase1 + ','
        + 'Fambase=' + receta1 + ','
        + 'famreq=' + prodfamreq + ','
        + 'id_grupomayor=' + mayor1 + ','
        + 'happyhour=' + HappyHour + ','
        + 'max_descuento=' + txt_maxDesc.Text + ','
        + 'MaxReq=' + MaxReq.Text + ','
        + 'Centro_Costo=''' + Txt_CentroCosto.Text + ''','
        + 'extra=' + IntToStr(EsExtra) + ','
        + 'familia_principal_vc=' + IntToStr(EsPrincipal) + ','
        + 'id_cocinero=' + IdCocinero + ','
        + 'accesorios_dely=' + IntToStr(EsAccesorioDely) + ','
        + 'despacho_dely=' + IntToStr(EsDespachoDely) + ','
        + 'imprime_hora_precuenta=' + IntToStr(ImprimePrcta) + ','
        + 'propina_compania=' + IntToStr(EsFamiliaCompania) + ','
        + 'tablet=' + IntToStr(tablet_familia) + ','
        + 'prioridad=' + IntToStr(prioridad_familia) + ','
        + 'Subida_cloud=0,'
        + 'activo=' + IntToStr(familia_act) + ','
        + 'familia_cover=' + IntToStr(EsFamiliaCover) +','
        + 'id_comision=''' + ID_COMISION_CENTRALIZADO +''','
        + 'centralizado=2 '
        + ' where id_familia =' + Codigo.Text;

     PQueryADO(ModuloBd.qSS_QProducto, S, 'e', '');

   end;

   if Act_familia.Checked = False then begin

     NombreLog := ExtractFilePath(ParamStr(0)) + 'CorreccionFamilias.txt';

     AssignFile(json, NombreLog);
       {$I-}
     append(json);
       {$I+}

     if IOResult <> 0 then
       Rewrite(json);

     S := 'select fa.id_familia as id,fa.descripcion as familia,dp.ETIQUETA as etiqueta,p.NOMBRE as pantalla,p.id_pantalla as id_p '
       + 'from familia fa, detalle_pantalla dp, pantalla p where dp.FUNCION=8 and dp.VALOR=fa.id_familia '
       + 'and dp.valor<>'''' and p.ID_PANTALLA=dp.ID_PANTALLA and fa.id_Familia='
       + Codigo.Text + ' and fa.activo=0';
     PQueryADO(ModuloBd.qSS, S, 'o', 'Valido las familia Inactiva');

     while not ModuloBd.qSS.eof do begin

       Writeln(json, DateToSTr(Date()) + ' ' + TimeToStr(Time()) +
         ' Se desactiva la familia ' + ModuloBd.qSS.Fieldbyname('familia')
         .Asstring + ' de la pantalla ' + ModuloBd.qSS.Fieldbyname('pantalla')
         .Asstring + ' etiqueta ' + ModuloBd.qSS.Fieldbyname('etiqueta')
         .Asstring);

       S := 'update detalle_pantalla set valor='''' ' +
         'where funcion=8 and id_pantalla=' + ModuloBd.qSS.Fieldbyname('id_p')
         .Asstring + ' and valor=' + Codigo.Text;
       PQueryADO(ModuloBd.qSS_QProducto, S, 'e', '');

       ModuloBd.qSS.Next;

     end;

     S := 'select fa.id_familia as id_m,fa.descripcion desc_m,fa1.ID_FAMILIA as id_r,fa1.DESCRIPCION as desc_r '
       + 'from familia fa,familia fa1 ' +
       'where fa.ID_FAMILIA=fa1.FAMREQ and fa1.famreq=' + Codigo.Text;
     PQueryADO(ModuloBd.qSS, S, 'o', 'Valido las familia Inactiva');

     while not ModuloBd.qSS.eof do
     begin
       S := 'Update familia set famreq=NULL,maxreq=0 where id_familia=' +
         ModuloBd.qSS.Fieldbyname('id_r').Asstring;
       PQueryADO(ModuloBd.qSS_QProducto, S, 'e', '');

       Writeln(json, DateToSTr(Date()) + ' ' + TimeToStr(Time()) +
         ' Se desasocia ' + ModuloBd.qSS.Fieldbyname('id_m').Asstring + ' ' +
         ModuloBd.qSS.Fieldbyname('desc_m').Asstring +
         ' como requerida de la familia ' + ModuloBd.qSS.Fieldbyname('id_r')
         .Asstring + ' ' + ModuloBd.qSS.Fieldbyname('desc_r').Asstring);

       ModuloBd.qSS.Next;
     end;

     S := 'select fa.id_familia as id_m,fa.descripcion desc_m,fa1.id_producto as id_r,fa1.DESCRIPCION as desc_r '
       + 'from familia fa,producto fa1 ' +
       'where fa.ID_FAMILIA=fa1.PRODFAMREQ and fa1.PRODfamreq=' + Codigo.Text;
     PQueryADO(ModuloBd.qSS, S, 'o', 'Valido las familia Inactiva');

     while not ModuloBd.qSS.eof do
     begin
       S := 'Update producto set prodfamreq=NULL,maxfamreq=0 where id_producto='
         + ModuloBd.qSS.Fieldbyname('id_r').Asstring;
       PQueryADO(ModuloBd.qSS_QProducto, S, 'e', '');

       Writeln(json, DateToSTr(Date()) + ' ' + TimeToStr(Time()) +
         ' Se desasocia la familia ' + ModuloBd.qSS.Fieldbyname('id_m').Asstring
         + ' ' + ModuloBd.qSS.Fieldbyname('desc_m').Asstring +
         ' como requerida del producto ' + ModuloBd.qSS.Fieldbyname('id_r')
         .Asstring + ' ' + ModuloBd.qSS.Fieldbyname('desc_r').Asstring +
         ' fue desactivada');

       ModuloBd.qSS.Next;
     end;

     CloseFile(json);

   end;

   FormMFamilia.qSS_QFamilia.close;
   FormMFamilia.qSS_QFamilia.open;
   Marca.Text := '';
   ModuloBd.qSS_QProducto.close;
   ModuloBd.qSS_Qlee.close;
   qSS_QCargada.close;
   marca1 := '0';

   close;

end;

procedure TFormIngresarFamilia.Receta_exExit(Sender: TObject);
begin
  SGproductos.SetFocus;
end;

procedure TFormIngresarFamilia.BorrarProductoClick(Sender: TObject);
var
  i: Integer;
  id_producto: string;
begin

  if (SGproductos.Rows[SGproductos.Row].Strings[0] = '') or
    (SGproductos.RowCount = 1) then
    exit;

  // NO SE ELIMINA, HASTA QUE SE CONFIRME EN EL BOTON "ACEPTAR"
  ModuloBd.qSS_Query1.close;
  ModuloBd.qSS_Query1.sql.clear;
  ModuloBd.qSS_Query1.sql.add('BEGIN');
  ModuloBd.qSS_Query1.ExecSQL;

  id_producto := SGproductos.Rows[SGproductos.Row].Strings[0];
  ModuloBd.qSS_QProducto.sql.clear;
  ModuloBd.qSS_QProducto.sql.add
    ('Select id_producto from pedido where id_producto = ' + id_producto);
  ModuloBd.qSS_QProducto.open;
  if ModuloBd.qSS_QProducto.eof then
  begin
    Txt_Elimine.Text := 'SI';
    // ---------------------------------------------------------------------------
    // se borra el producto de la tabla productos
    ModuloBd.qSS_QProducto.sql.clear;
    ModuloBd.qSS_QProducto.sql.add('delete from producto where id_producto = ' +
      id_producto);
    // QProductos.sql.Add('update producto set activo=0 where id_producto = '+id_producto);
    ModuloBd.qSS_QProducto.ExecSQL;
    // borro productos asociados si es que existen
    ModuloBd.qSS_QProducto.sql.clear;
    ModuloBd.qSS_QProducto.sql.add
      ('delete from producto_asociado where id_producto = ' + id_producto);
    ModuloBd.qSS_QProducto.ExecSQL;
    // ---------------------------------------------------------------------------
    if (SGproductos.Cells[0, SGproductos.Row] <> '') and
      (SGproductos.Cells[1, SGproductos.Row] <> '') and
      (SGproductos.RowCount > 2) then
      SGproductos.RowCount := SGproductos.RowCount - 1;
    for i := SGproductos.Row to SGproductos.RowCount - 1 do
      if (SGproductos.Cells[0, i] <> '') and (SGproductos.Cells[1, i] <> '')
      then
        SGproductos.Rows[i] := SGproductos.Rows[i + 1];

  end
  else
    MessageDlg('El producto seleccionado no se puede eliminar' + chr(VK_RETURN)
      + ' Se encuentra presente en Venta Diaria', mtInformation, [mbOk], 0);
end;

procedure TFormIngresarFamilia.BorrarTodoClick(Sender: TObject);
var
  i, j: Integer;
  S: string;
begin
  if MessageDlg('Borrando lista de productos. Está seguro?', mtConfirmation,
    [mbYes, mbNo], 0) = mrYes then
  begin
    // NO SE ELIMINA, HASTA QUE SE CONFIRME EN EL BOTON "ACEPTAR"
    { ModuloBD.qSS_Query1.Close;
      ModuloBD.qSS_Query1.SQL.Clear;
      ModuloBD.qSS_Query1.SQL.Add('BEGIN');
      ModuloBD.qSS_Query1.ExecSQL; }

    if Marca.Text = '1' then
      for i := 1 to SGproductos.RowCount do
      begin
        qSS_QPedido.close;
        qSS_QPedido.Parameters[0].Value :=
          StrToInt(SGproductos.Rows[SGproductos.Row].Strings[0]);
        qSS_QPedido.open;
        qSS_QVentaHist.close;
        qSS_QVentaHist.Parameters[0].Value :=
          StrToInt(SGproductos.Rows[SGproductos.Row].Strings[0]);
        qSS_QVentaHist.open;
        if ((qSS_QPedido.RecordCount = 0) or (qSS_QPedido.RecordCount < 0)) and
          ((qSS_QVentaHist.RecordCount = 0) or (qSS_QVentaHist.RecordCount < 0))
        then
        begin
          if SGproductos.RowCount > 2 then
          begin
            for j := SGproductos.Row to SGproductos.RowCount do
              SGproductos.Rows[j] := SGproductos.Rows[j + 1];

            SGproductos.RowCount := SGproductos.RowCount - 1;

            Txt_Elimine.Text := 'SI';
          end
          else
            SGproductos.Rows[SGproductos.Row].clear;
        end;

        if SGproductos.Rows[1].Strings[0] = '' then
        begin
          SGproductos.Rows[SGproductos.RowCount - 1].Strings[0] :=
            IntToStr(StrToInt(Codigo.Text) + 1);
          SGproductos.Col := 1;
          SGproductos.SetFocus;
        end;
      end // for
    else
    begin
      for i := 1 to SGproductos.RowCount do
        SGproductos.Rows[i].clear;

      SGproductos.RowCount := 2;
      SGproductos.Rows[SGproductos.RowCount - 1].Strings[0] :=
        IntToStr(StrToInt(Codigo.Text) + 1);
      SGproductos.Col := 1;
      SGproductos.SetFocus;
    end;
    SGproductos.SetFocus;
    qSS_QPedido.close;
    if SGproductos.Rows[1].Strings[1] <> '' then
    begin
      MessageDlg('Existe(n) producto(s) que no se puede(n) eliminar' +
        chr(VK_RETURN) +
        'Se encuentra(n) presente(s) en Venta Histórica o en pedidos',
        mtInformation, [mbOk], 0);
    end
    else
    begin
      S := 'delete from producto where id_familia = ' + Codigo.Text;
      PQueryADO(ModuloBd.qSS_q5, S, 'e', '');
    end;
    Aceptar.Enabled := True;
  end;
end;

procedure TFormIngresarFamilia.Receta_exKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  // if (Key = VK_RETURN) then
  if (Key = VK_TAB) then
  begin
    SGproductos.Col := SGproductos.Col + 1;
    SGproductos.SetFocus;
    receta.Visible := False;

    // ProdFam.SetFocus;
  end;
  // FormIngresarFamilia.RecetaChange(sender);

  If Key = 13 then
  begin
    SGproductos.Rows[SGproductos.Row].Strings[5] := receta.Text;
    ModuloBd.qSS_QProducto.sql.clear;
    ModuloBd.qSS_QProducto.sql.add('select * from receta where id_receta =' +
      IntToStr(receta.KeyValue));
    ModuloBd.qSS_QProducto.open;
    SGproductos.Rows[SGproductos.Row].Strings[17] :=
      ModuloBd.qSS_QProducto.Fieldbyname('costoporcion').Asstring;
    SGproductos.Col := SGproductos.Col + 1;
  end;
end;

procedure TFormIngresarFamilia.ProdFamKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  // if (Key = VK_RETURN) then
  if (Key = VK_TAB) then
  begin
    SGproductos.Col := SGproductos.Col + 1;
    ClaseProd.SetFocus;
    // SGproductos.SetFocus;
  end;
  // FormIngresarFamilia.ProdFamChange(sender);
end;

procedure TFormIngresarFamilia.ClaseProdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  codigo1, j: Integer;
begin
  if Key = 13 then
  begin
    SGproductos.Rows[SGproductos.Row].Strings[7] := ClaseProd.Text;
    SGproductos.Col := SGproductos.Col + 1;
    SGproductos.SetFocus;
    ClaseProd.Visible := False;
    exit;
  end;

  if (Key = VK_TAB) then
  begin
    SGproductos.Col := SGproductos.Col + 2;
    SGproductos.SetFocus;
    ClaseProd.Visible := False;
    exit;
  end;

  if (Key = VK_RETURN) then
  begin
    if SGproductos.Col < 7 then
      SGproductos.Col := SGproductos.Col + 1;
    if (SGproductos.Rows[SGproductos.Row].Strings[7] <> '') and
      (SGproductos.Rows[SGproductos.Row].Strings[1] <> '') and
      (SGproductos.Rows[SGproductos.Row].Strings[0] <> '') then
    begin
      SGproductos.Col := 1;
      if SGproductos.Row + 1 = SGproductos.RowCount then
      begin
        codigo1 := StrToInt(Codigo.Text) + 1;
        SGproductos.RowCount := SGproductos.RowCount + 1;
        if codigo1 <= StrToInt(SGproductos.Rows[SGproductos.RowCount - 2]
          .Strings[0]) then
        begin
          j := 1;
          while 1 = 1 do
          begin
            ModuloBd.qSS_QProducto.sql.clear;
            ModuloBd.qSS_QProducto.sql.add
              ('select * from producto where id_producto =' +
              IntToStr(StrToInt(SGproductos.Rows[SGproductos.RowCount - 2]
              .Strings[0]) + j));
            ModuloBd.qSS_QProducto.open;
            if ModuloBd.qSS_QProducto.RecordCount = 0 then
            begin
              SGproductos.Rows[SGproductos.RowCount - 1].Strings[0] :=
                IntToStr(StrToInt(SGproductos.Rows[SGproductos.RowCount - 2]
                .Strings[0]) + j);
              Break;
            end;
            j := j + 1;
          end; // while
        end; // if
      end;
      SGproductos.SetFocus;
      // SGProductos.Row:=SGProductos.Row+1 ;
      exit;
    end
    else
    begin
      ShowMessage('Falta descripcion del producto');
      SGproductos.Col := 1;
    end;
    SGproductos.SetFocus;
  end; // Primer if
  // FormIngresarFamilia.ClaseProdChange(sender);

end;

procedure TFormIngresarFamilia.ClaseKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  // if (Key = VK_RETURN) then
  if (Key = VK_TAB) then
  begin
    Base.SetFocus;
    // Marca1:='2';
    marca1 := 'Base';
    { FormMFamilia.Marca.Text:='Base';
      FormMFamilia.Show; }
    Application.CreateForm(TFormFamiliaProducto, FormFamiliaProducto);
    FormFamiliaProducto.ShowModal;
    FormFamiliaProducto.Destroy;
    // Application.CreateForm(TFormFamiliaProducto, FormFamiliaProducto);
    Base.SetFocus;
  end;
end;

procedure TFormIngresarFamilia.BaseKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  // if (Key = VK_RETURN) then
  if (Key = VK_TAB) then
  begin
    // Marca1:='2';
    marca1 := 'Requerida';
    Requerida.SetFocus;
    // FormMFamilia.marca.Text:='Requerida';
    // FormMFamilia.show;
    Application.CreateForm(TFormFamiliaProducto, FormFamiliaProducto);
    FormFamiliaProducto.ShowModal;
    FormFamiliaProducto.Destroy;
    // Application.CreateForm(TFormFamiliaProducto, FormFamiliaProducto);
  end;
end;

procedure TFormIngresarFamilia.RequeridaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  // if (Key = VK_RETURN) then
  if (Key = VK_TAB) then
  begin
    MaxReq.SetFocus;
  end;
end;

procedure TFormIngresarFamilia.MayorKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  // if (Key = VK_RETURN) then
  if (Key = VK_TAB) then
  begin
    SGproductos.Col := 1;
    SGproductos.SetFocus;
  end;

end;

procedure TFormIngresarFamilia.DescripcionKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  // if (Key = VK_RETURN) then
  if (Key = VK_TAB) then
    Clase.SetFocus;
end;

procedure TFormIngresarFamilia.BaseClick(Sender: TObject);
begin
  marca1 := 'Base';
  Base.Repaint;
end;

procedure TFormIngresarFamilia.BaseExit(Sender: TObject);
var
  S: String;
begin
  S := 'select pro.id_producto,pro.descripcion,fa.id_familia from familia fa, producto pro '
    + 'where fa.clase=''1'' and fa.id_familia=pro.id_familia and fa.descripcion='''
    + Base.Text + '''' + ' order by fa.descripcion';
  PQueryADO(ModuloBd.qSS, S, 'o', 'ImprimeDocto:seleccionando Neto parcial');

  if not ModuloBd.qSS.eof then
  begin
    ShowMessage('¡La familia  ' + Base.Text + chr(13) +
      'posee productos asociados!');
    Base.ItemIndex := -1;
    Base.SetFocus;
    exit;
  end;

end;

procedure TFormIngresarFamilia.RequeridaClick(Sender: TObject);
var
  prodfamreq, squery: String;
begin

  if (Requerida.Text = Base.Text) and (Base.Text <> '') then
  begin
    Application.Title := 'Advertencia';
    ShowMessage('No puede ser requerida de si misma');
    Requerida.ItemIndex := -1;
    Requerida.SetFocus;
    exit;
  end;

  if Requerida.Text <> '' then
  begin
    ModuloBd.qSS_Query1.sql.clear;
    ModuloBd.qSS_Query1.sql.add('select * from  familia where descripcion=''' +
      Requerida.Text + '''');
    ModuloBd.qSS_Query1.open;
    prodfamreq := ModuloBd.qSS_Query1.Fieldbyname('id_familia').Asstring;

    squery := 'Select * from familia where fambase=' + prodfamreq;
    ModuloBd.qSS_Query1.sql.clear;
    ModuloBd.qSS_Query1.sql.add(squery);
    ModuloBd.qSS_Query1.open;

    if not ModuloBd.qSS_Query1.eof then
    begin
      Requerida.ItemIndex := -1;
      Application.Title := 'Aviso';
      ShowMessage('La familia requerida posee sub familias');
      exit;
    end;
  end;

  marca1 := 'Requerida';

  Requerida.Repaint;

end;

procedure TFormIngresarFamilia.MenuBorraPopup(Sender: TObject);
begin
  Borrar1.Caption := 'Borrar producto ' + SGproductos.Cells[0, SGproductos.Row];
end;

procedure TFormIngresarFamilia.Button2Click(Sender: TObject);
begin
  // Application.HelpJump('familias_productos');
  Application.CreateForm(TFrmAyuda, FrmAyuda);
  FrmAyuda.ShowModal;
  FrmAyuda.Destroy;

end;

procedure TFormIngresarFamilia.BtnAgregarClick(Sender: TObject);
var
  codigo1, j: Integer;
begin
  if trim(SGproductos.Rows[SGproductos.Row].Strings[7]) = '' then
  begin
    ShowMessage('Debe seleccionar la CLASE DE PRODUCTO');
    exit;
  end;

  if trim(SGproductos.Rows[SGproductos.Row].Strings[1]) = '' then
  begin
    ShowMessage('Debe indicar el NOMBRE AL PRODUCTO');
    exit;
  end;

  if (trim(SGproductos.Rows[SGproductos.Row].Strings[7]) <> '') and
    (trim(SGproductos.Rows[SGproductos.Row].Strings[1]) <> '') and
    (trim(SGproductos.Rows[SGproductos.Row].Strings[0]) <> '') then
  begin
    SGproductos.Col := 1;
    if SGproductos.Row + 1 = SGproductos.RowCount then
    begin
      codigo1 := StrToInt(Codigo.Text) + 1;
      SGproductos.RowCount := SGproductos.RowCount + 1;
      // if codigo1 <= strtoint(SGProductos.Rows[SGProductos.RowCount-2].Strings[0]) then
      // begin
      j := 1;
      while 1 = 1 do
      begin
        ModuloBd.qSS_QProducto.sql.clear;
        ModuloBd.qSS_QProducto.sql.add
          ('select * from producto where id_producto =' +
          IntToStr(StrToInt(SGproductos.Rows[SGproductos.RowCount - 2].Strings
          [0]) + j));
        ModuloBd.qSS_QProducto.open;
        if ModuloBd.qSS_QProducto.RecordCount = 0 then
        begin
          SGproductos.Rows[SGproductos.RowCount - 1].Strings[0] :=
            IntToStr(StrToInt(SGproductos.Rows[SGproductos.RowCount - 2]
            .Strings[0]) + j);
          Break;
        end;
        j := j + 1;
      end; // while
      // end;//if
    end;
    SGproductos.SetFocus;
    SGproductos.Row := SGproductos.Row + 1;
  end;

  SGproductos.SetFocus;
end;

procedure TFormIngresarFamilia.btninactivaproductosClick(Sender: TObject);
var
  i: Integer;
begin
  if MessageDlg('¿Desea Inactivar los Productos?', mtConfirmation, [mbYes, mbNo], 0) = mrYes
  then
  begin
    for i := 1 to SGproductos.RowCount - 2 do
    begin
      SGproductos.Col := 9;
      SGproductos.Cells[SGproductos.Col, i] := 'NO';
    end;

  end;
end;

procedure TFormIngresarFamilia.BitBtnEliminaClick(Sender: TObject);
var
  i: Integer;
begin
  if SGproductos.RowCount > 2 then
  begin
    for i := SGproductos.Row to SGproductos.RowCount - 2 do
      SGproductos.Rows[i] := SGproductos.Rows[i + 1];
    SGproductos.RowCount := SGproductos.RowCount - 1;
  end
  else
    SGproductos.Rows[SGproductos.Row].clear;
  if SGproductos.Rows[SGproductos.Row].Strings[0] <> '' then
    SGproductos.Col := 1
  else
    SGproductos.Col := 6;
  SGproductos.SetFocus;
end;

procedure TFormIngresarFamilia.txt_maxDescKeyPress(Sender: TObject;
  var Key: Char);
begin
  If not(ord(Key) in [48 .. 57, 8]) then
    Key := chr(0);
end;

procedure TFormIngresarFamilia.txt_prioridadKeyPress(Sender: TObject;
  var Key: Char);
begin
  IF NOT(Key in ['0' .. '9', #8]) THEN
    Key := #0;

end;

procedure TFormIngresarFamilia.txt_maxDescExit(Sender: TObject);
begin
  If trim(txt_maxDesc.Text) <> '' then
  begin
    If StrToInt(txt_maxDesc.Text) > 100 then
    begin
      ShowMessage('EL DESCUENTO NO PUEDE SER MAYOR DEL 100%');
      txt_maxDesc.Text := '100';
      txt_maxDesc.SetFocus;
    end;
  end;

  If trim(txt_maxDesc.Text) = '' then
  begin
    ShowMessage('INDIQUE CUAL SERA EL MAXIMO PORCENTAJE DE DESCUENTO ' + #13 +
      'PARA LOS PRODUCTOS DE ESTA FAMILIA.');
    txt_maxDesc.SetFocus;
  end;

end;

procedure TFormIngresarFamilia.recetaExit(Sender: TObject);
begin
  SGproductos.SetFocus;
end;

procedure TFormIngresarFamilia.recetaKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  // if (Key = VK_RETURN) then
  if (Key = VK_TAB) then
  begin
    SGproductos.Col := SGproductos.Col + 1;
    SGproductos.SetFocus;
    receta.Visible := False;

    // ProdFam.SetFocus;
  end;
  // FormIngresarFamilia.RecetaChange(sender);

  If Key = 13 then
  begin
    SGproductos.Rows[SGproductos.Row].Strings[5] := receta.Text;
    if trim(receta.Text) <> '' then
    Begin
      ModuloBd.qSS_QProducto.sql.clear;
      ModuloBd.qSS_QProducto.sql.add('select * from receta where id_receta =' +
        IntToStr(receta.KeyValue));
      ModuloBd.qSS_QProducto.open;
      SGproductos.Rows[SGproductos.Row].Strings[17] :=
        ModuloBd.qSS_QProducto.Fieldbyname('costoporcion').Asstring;
    End;
    SGproductos.Col := SGproductos.Col + 1;
  end;

  if Key = 0 then
  Begin
    receta.KeyValue := -1;
  End;

end;

procedure TFormIngresarFamilia.recetaKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = chr(8) then
    receta.KeyValue := -1;
end;

procedure TFormIngresarFamilia.SGproductosDblClick(Sender: TObject);
var
  S: string;
begin
  if (SGproductos.Col = 9) then
  begin
    If (SGproductos.Row >= 1) and (trim(SGproductos.Cells[1, SGproductos.Row])
      <> '') then
    begin
      // cbx_pv.Visible:=False;
      If trim(Uppercase(SGproductos.Cells[9, SGproductos.Row])) = 'SI' then
        SGproductos.Cells[9, SGproductos.Row] := 'NO'
      else If trim(Uppercase(SGproductos.Cells[9, SGproductos.Row])) = 'NO' then
      begin
        SGproductos.Cells[9, SGproductos.Row] := 'SI';
      end
      else
      begin
        SGproductos.Cells[9, SGproductos.Row] := 'SI';
      end;

    end;
  end;

  if (SGproductos.Col = 10) then
  begin
    If SGproductos.Row >= 1 then
    begin
      If trim(SGproductos.Cells[1, SGproductos.Row]) <> '' then
      begin
        If trim(Uppercase(SGproductos.Cells[10, SGproductos.Row])) = 'SI' then
          SGproductos.Cells[10, SGproductos.Row] := 'NO'
        else If trim(Uppercase(SGproductos.Cells[10, SGproductos.Row])) = 'NO'
        then
        begin
          S := 'select id_producto_in from producto_stock_embudo where id_producto_in = '''
            + SGproductos.Cells[0, SGproductos.Row] + '''';
          PQueryADO(ModuloBd.qSS, S, 'o', 'buscando');

          if ModuloBd.qSS.eof then
            SGproductos.Cells[10, SGproductos.Row] := 'SI'
          else
            ShowMessage
              ('No se puede llevar el stock de este producto pues está Liado a otro.');
        end
        else
        begin
          S := 'select id_producto_in from producto_stock_embudo where id_producto_in = '''
            + SGproductos.Cells[0, SGproductos.Row] + '''';
          PQueryADO(ModuloBd.qSS, S, 'o', 'buscando');

          if ModuloBd.qSS.eof then
            SGproductos.Cells[10, SGproductos.Row] := 'SI'
          else
            ShowMessage
              ('No se puede llevar el stock de este producto pues está Liado a otro.');
        end;
      end;
    end;
  end;

  if (SGproductos.Col = 15) then
  begin
    If SGproductos.Row >= 1 then
    begin
      If (trim(Uppercase(SGproductos.Cells[15, SGproductos.Row])) = '') and
        (trim(Uppercase(SGproductos.Cells[1, SGproductos.Row])) <> '') then
        SGproductos.Cells[15, SGproductos.Row] := 'SI';

      If trim(SGproductos.Cells[1, SGproductos.Row]) <> '' then
      begin
        // cbx_pv.Visible:=False;
        If trim(Uppercase(SGproductos.Cells[15, SGproductos.Row])) = 'SI' then
          SGproductos.Cells[15, SGproductos.Row] := 'NO'
        else If trim(Uppercase(SGproductos.Cells[15, SGproductos.Row])) = 'NO'
        then
        begin
          SGproductos.Cells[15, SGproductos.Row] := 'SI';
        end
        else
        begin
          SGproductos.Cells[15, SGproductos.Row] := 'SI';
        end;
      end;
    end;
  end;

  if (SGproductos.Col = 18) then
  begin
    If SGproductos.Row >= 1 then
    begin
      If (trim(SGproductos.Cells[18, SGproductos.Row]) = '') and
        (trim(SGproductos.Cells[1, SGproductos.Row]) <> '') then
        SGproductos.Cells[18, SGproductos.Row] := '100'
    end;
  end;

  if (SGproductos.Col = 19) then
  begin
    If SGproductos.Row >= 1 then
    begin
      If (trim(Uppercase(SGproductos.Cells[19, SGproductos.Row])) = '') and
        (trim(Uppercase(SGproductos.Cells[1, SGproductos.Row])) <> '') then
        SGproductos.Cells[19, SGproductos.Row] := 'SI';

      If trim(SGproductos.Cells[1, SGproductos.Row]) <> '' then
      begin
        // cbx_pv.Visible:=False;
        If trim(Uppercase(SGproductos.Cells[19, SGproductos.Row])) = 'SI' then
          SGproductos.Cells[19, SGproductos.Row] := 'NO'
        else If trim(Uppercase(SGproductos.Cells[19, SGproductos.Row])) = 'NO'
        then
        begin
          SGproductos.Cells[19, SGproductos.Row] := 'SI';
          SGproductos.Cells[20, SGproductos.Row] := 'NO';
          SGproductos.Cells[21, SGproductos.Row] := 'NO';
        end
        else
        begin
          SGproductos.Cells[19, SGproductos.Row] := 'SI';
          SGproductos.Cells[20, SGproductos.Row] := 'NO';
          SGproductos.Cells[21, SGproductos.Row] := 'NO';
        end;
      end;
    end;
  end;

  if (SGproductos.Col = 20) then
  begin
    If SGproductos.Row >= 1 then
    begin
      If (trim(Uppercase(SGproductos.Cells[20, SGproductos.Row])) = '') and
        (trim(Uppercase(SGproductos.Cells[1, SGproductos.Row])) <> '') then
        SGproductos.Cells[20, SGproductos.Row] := 'SI';

      If trim(SGproductos.Cells[1, SGproductos.Row]) <> '' then
      begin
        // cbx_pv.Visible:=False;
        If trim(Uppercase(SGproductos.Cells[20, SGproductos.Row])) = 'SI' then
          SGproductos.Cells[20, SGproductos.Row] := 'NO'
        else If trim(Uppercase(SGproductos.Cells[20, SGproductos.Row])) = 'NO'
        then
        begin
          SGproductos.Cells[19, SGproductos.Row] := 'NO';
          SGproductos.Cells[20, SGproductos.Row] := 'SI';
          SGproductos.Cells[21, SGproductos.Row] := 'NO';
        end
        else
        begin
          SGproductos.Cells[19, SGproductos.Row] := 'NO';
          SGproductos.Cells[20, SGproductos.Row] := 'SI';
          SGproductos.Cells[21, SGproductos.Row] := 'NO';
        end;
      end;
    end;

  end;

  if (SGproductos.Col = 21) then
  begin
    If SGproductos.Row >= 1 then
    begin
      If (trim(Uppercase(SGproductos.Cells[21, SGproductos.Row])) = '') and
        (trim(Uppercase(SGproductos.Cells[1, SGproductos.Row])) <> '') then
        SGproductos.Cells[21, SGproductos.Row] := 'SI';

      If trim(SGproductos.Cells[1, SGproductos.Row]) <> '' then
      begin
        // cbx_pv.Visible:=False;
        If trim(Uppercase(SGproductos.Cells[21, SGproductos.Row])) = 'SI' then
          SGproductos.Cells[21, SGproductos.Row] := 'NO'
        else If trim(Uppercase(SGproductos.Cells[21, SGproductos.Row])) = 'NO'
        then
        begin
          SGproductos.Cells[19, SGproductos.Row] := 'NO';
          SGproductos.Cells[21, SGproductos.Row] := 'SI';
          SGproductos.Cells[20, SGproductos.Row] := 'NO';
        end
        else
        begin
          SGproductos.Cells[19, SGproductos.Row] := 'NO';
          SGproductos.Cells[21, SGproductos.Row] := 'SI';
          SGproductos.Cells[20, SGproductos.Row] := 'NO';
        end;
      end;
    end;

  end;

end;

// **********************************************************************//
procedure TFormIngresarFamilia.ClaseClick(Sender: TObject);
var
  S: string;
begin
  if trim(Clase.Text) = 'Familia Maestra' then
  begin
    Base.clear;
    Base.Enabled := False;
    LaTelCa.Enabled := False;
  end
  else
  begin
    S := 'select * from familia where activo=1 and clase=''1'' and id_familia <> '''
      + trim(Codigo.Text) + '''' + ' order by descripcion';
    PQueryADO(ModuloBd.qSS, S, 'o', 'ImprimeDocto:seleccionando Neto parcial');

    while not ModuloBd.qSS.eof do
    begin
      Base.items.add(ModuloBd.qSS.Fieldbyname('descripcion').Asstring);
      ModuloBd.qSS.Next;
    end;

    Base.Enabled := True;
    LaTelCa.Enabled := True;
  end;
end;

// **********************************************************************//
procedure TFormIngresarFamilia.RequeridaExit(Sender: TObject);
var
  S, Id_FamReq: string;
begin
  if Requerida.Text <> '' then
  begin
    S := 'select id_familia from familia where descripcion = ''' +
      Requerida.Text + '''';
    PQueryADO(ModuloBd.qSS, S, 'o', 'Buscando IdFamilia para Prod.Reque');
    if ModuloBd.qSS.eof then
    begin
      ShowMessage('NO existen productos para esta Familia');
      MaxReq.Text := '0';
      MaxReq.Enabled := False;
    end
    else
    begin
      Id_FamReq := ModuloBd.qSS.Fieldbyname('id_familia').Asstring;
      S := 'select count(id_producto) as total from producto where id_familia = '
        + Id_FamReq;
      PQueryADO(ModuloBd.qSS, S, 'o', 'Buscando IdFamilia para Prod.Reque');
      MaxReq.Enabled := True;
      If not ModuloBd.qSS.eof then
        MaxReq.Text := ModuloBd.qSS.Fieldbyname('total').Asstring
      else
        MaxReq.Text := '0';

      MaxReqOculto.Text := MaxReq.Text;
    end;
  end;
  // showmessage('pase al siguiente');
end;

procedure TFormIngresarFamilia.MaxReqExit(Sender: TObject);
begin
  if Requerida.Text <> '' then
  begin
    if StrToInt(MaxReq.Text) > StrToInt(MaxReqOculto.Text) then
    begin
      ShowMessage('No puede ingresar una cifra mayor que ' + chr(13) +
        'el máximo permitido.');
      MaxReq.Text := MaxReqOculto.Text;
    end;
  end;
end;

procedure TFormIngresarFamilia.cbx_pvKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_TAB) then
  begin
    SGproductos.Col := SGproductos.Col + 1;
    SGproductos.SetFocus;
    cbx_pv.Visible := False;
  end;
  If Key = 13 then
  begin
    if cbx_pv.Text <> '' then
    begin
      SGproductos.Rows[SGproductos.Row].Strings[8] := cbx_pv.Text;
      SGproductos.Col := SGproductos.Col + 1;
      SGproductos.SetFocus;

    end;
  end;
end;

procedure TFormIngresarFamilia.cbx_pvExit(Sender: TObject);
begin
  SGproductos.SetFocus;
end;

function TFormIngresarFamilia.Text2BD(S: String): String;
var
  i, Largo: Integer;
  M: Char;
  Palabra: String;
begin
  Palabra := '';
  i := 1;
  Largo := Length(S);
  while (i <= Largo) do
  begin
    M := S[i];
    if ((((ord(M) >= 33) and (ord(M) <= 41) and (ord(M) <> 37)) or
      ((ord(M) >= 58) and (ord(M) <= 64))) or
      (((ord(M) >= 91) and (ord(M) <= 96)) or ((M = '¿') or (M = '¡'))) or
      (((ord(M) >= 123) and (ord(M) <= 163)) or ((ord(M) >= 166) and
      (ord(M) <= 208)))) or
      ((((ord(M) >= 210) and (ord(M) <= 240)) or ((ord(M) >= 242) and
      (ord(M) <= 254)))) then
    begin
      Palabra := M + Palabra;
      Delete(S, i, 1); // Borra del String S, la Posicion I un caracter
      Dec(Largo); // Disminuye el Tamaño(Cifra) del String S
    end
    else
      Inc(i);
  end;

  Text2BD := S;
end;

procedure TFormIngresarFamilia.DescripcionExit(Sender: TObject);
begin
  Descripcion.Text := StringReplace(Descripcion.Text, '´', '',
    [rfReplaceAll, rfIgnoreCase]);
  Descripcion.Text := QuitarAcentos(Descripcion.Text);
  Descripcion.Text := trim(Text2BD(Descripcion.Text));
end;

procedure TFormIngresarFamilia.SGproductosKeyPress(Sender: TObject;
  var Key: Char);
begin

  if SGproductos.Col = 12 then

  if   not(Key in ['0' .. '9', chr(8), chr(13)])
  then Key := chr(0);

  if SGproductos.Col = 16 then

  if   not(Key in ['0' .. '9', chr(8), chr(13)])
  then Key := chr(0);

  if SGproductos.Col = 17 then

  if   not(Key in ['0' .. '9', chr(8), chr(13), #8, '.'])
  then Key := chr(0);

  if SGproductos.Col = 18 then

  if   not(Key in ['0' .. '9', chr(8), chr(13), #8, '.'])
  then Key := chr(0);

  if   (SGproductos.Col = 5) and (Key = chr(8))
  then SGproductos.Cells[5, SGproductos.Row] := '';

end;

procedure TFormIngresarFamilia.FormCreate(Sender: TObject);
begin

   if not(Edita_precio) then begin

      BtnAgregar.Enabled     := False;
      BorrarProducto.Enabled := False;
      Descripcion.Enabled    := False;
      Clase.Enabled          := False;
      MaxReq.Visible         := False;
      Mayor.Enabled          := False;
      Base.Enabled           := False;
      Requerida.Enabled      := False;
      txt_maxDesc.Enabled    := False;
      BorrarTodo.Enabled     := False;

   end;

   if USA_CENTRO_COSTO_FAMILIA then begin

      LblCentroCosto.Visible  := True;
      Txt_CentroCosto.Visible := True;

   end
   else begin

      LblCentroCosto.Visible  := False;
      Txt_CentroCosto.Visible := False;

   end;

   FormIngresarFamilia.ClientHeight := 556;
   FormIngresarFamilia.ClientWidth  := 900;
   Grp_VC.Visible                   := False;
   Grp_Delivery.Visible             := False;
   Label1.Top                       := 133;
   Label1.Left                      := 2;
   SGproductos.Top                  := 152;
   SGproductos.Left                 := 2;
   receta.Top                       := 153;
   receta.Left                      := 232;
   ClaseProd.Top                    := 153;
   ClaseProd.Left                   := 506;
   cbx_pv.Top                       := 153;
   cbx_pv.Left                      := 560;
   BitBtnElimina.Top                := 126;
   BitBtnElimina.Left               := 715;
   BtnAgregar.Top                   := 126;
   BtnAgregar.Left                  := 797;
   Label2.Top                       := 124;
   Label2.Left                      := 483;
   txt_maxDesc.Top                  := 120;
   txt_maxDesc.Left                 := 595;
   chk_printprecuenta.Top           := 122;
   chk_printprecuenta.Left          := 258;

   if   USA_TABLET
   then tablet.Visible := True
   else tablet.Visible := False;

end;

end.
