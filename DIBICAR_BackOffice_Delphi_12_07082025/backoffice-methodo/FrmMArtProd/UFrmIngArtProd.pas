unit  ;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, jpeg, ExtCtrls, DBCtrls, StdCtrls, ComCtrls,
  Buttons, shared;

type
  TFrmIngArtProd = class(TForm)
    Volver: TBitBtn;
    Aceptar: TBitBtn;
    Button2: TButton;
    cbActivo: TCheckBox;
    TabControl1: TTabControl;
    Panel1: TPanel;
    GroupBox3: TGroupBox;
    Nombre: TLabel;
    Grupo: TLabel;
    Bodega: TLabel;
    Descripcion: TLabel;
    ENombre: TEdit;
    Edescripcion: TEdit;
    cbx_grupo: TDBLookupComboBox;
    cbx_bodega: TDBLookupComboBox;
    GroupBox2: TGroupBox;
    UCompra: TLabel;
    UInventario: TLabel;
    Label1: TLabel;
    LblPrecio: TLabel;
    Precio: TEdit;
    cbx_compra: TDBLookupComboBox;
    cbx_inventario: TDBLookupComboBox;
    GroupBox8: TGroupBox;
    Lbl_CodBarra1: TLabel;
    Lbl_CodBarra2: TLabel;
    Txt_UCompraCodBarra: TEdit;
    Txt_UInventarioCodBarra: TEdit;
    Chk_CodBarra: TCheckBox;
    GroupBox4: TGroupBox;
    Inicial: TLabel;
    Min: TLabel;
    Max: TLabel;
    lblstock: TLabel;
    sinicial: TEdit;
    smin: TEdit;
    sMax: TEdit;
    GroupBox6: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    impuesto1: TEdit;
    Impuesto2: TEdit;
    GroupBox10: TGroupBox;
    lbInvXCompra: TLabel;
    EInvXCompra: TEdit;
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    lbl_tipofamilia: TLabel;
    lbl_grupomayor: TLabel;
    lbl_producto: TLabel;
    Lbl_Familia: TLabel;
    Image3: TImage;
    Txt_tipofamilia: TEdit;
    Txt_grupomayor: TEdit;
    Txt_Producto: TEdit;
    cbx_familia: TDBLookupComboBox;
    GroupBox5: TGroupBox;
    lbl_precio1: TLabel;
    lbl_claseprod: TLabel;
    lbl_precio2: TLabel;
    lbl_pventa: TLabel;
    Txt_Precio2: TEdit;
    Txt_Precio1: TEdit;
    cbx_claseproducto: TDBLookupComboBox;
    cbx_pventa: TDBLookupComboBox;
    GroupBox9: TGroupBox;
    lbl_codbarra3: TLabel;
    Image2: TImage;
    Txt_CodBarraVenta: TEdit;
    chk_CodBarraProd: TCheckBox;
    GroupBox7: TGroupBox;
    lbl_sinicial: TLabel;
    lbl_sfinal: TLabel;
    Txt_SinicialStock: TEdit;
    Txt_SFinalStock: TEdit;
    chk_LineaStock: TCheckBox;
    DS_Grupo: TDataSource;
    DS_Bodega: TDataSource;
    DSInventario: TDataSource;
    DSCompra: TDataSource;
    ds_fam: TDataSource;
    ds_clasecfg: TDataSource;
    ds_pventa: TDataSource;
    GroupBox11: TGroupBox;
    Label6: TLabel;
    Flete_art: TEdit;
    P_Venta: TComboBox;
    Scritico: TEdit;
    Label7: TLabel;
    Label8: TLabel;
    txt_venc: TEdit;
    procedure VolverClick(Sender: TObject);
    procedure TabControl1Change(Sender: TObject);
    procedure ENombreExit(Sender: TObject);
    function Text2BD(S:String):String;
    procedure EdescripcionExit(Sender: TObject);
    procedure PrecioKeyPress(Sender: TObject; var Key: Char);
    procedure sinicialKeyPress(Sender: TObject; var Key: Char);
    procedure sminKeyPress(Sender: TObject; var Key: Char);
    procedure sMaxKeyPress(Sender: TObject; var Key: Char);
    procedure impuesto1Exit(Sender: TObject);
    procedure Impuesto2Exit(Sender: TObject);
    procedure sinicialExit(Sender: TObject);
    procedure sMaxExit(Sender: TObject);
    procedure Chk_CodBarraClick(Sender: TObject);
    procedure Txt_Precio1KeyPress(Sender: TObject; var Key: Char);
    procedure Txt_Precio2KeyPress(Sender: TObject; var Key: Char);
    procedure Txt_SinicialStockKeyPress(Sender: TObject; var Key: Char);
    procedure Txt_SFinalStockKeyPress(Sender: TObject; var Key: Char);
    procedure chk_LineaStockClick(Sender: TObject);
    procedure chk_CodBarraProdClick(Sender: TObject);
    procedure sminExit(Sender: TObject);
    procedure impuesto1KeyPress(Sender: TObject; var Key: Char);
    procedure Impuesto2KeyPress(Sender: TObject; var Key: Char);
    procedure cbx_inventarioExit(Sender: TObject);
    procedure cbx_familiaClick(Sender: TObject);
    procedure Txt_Precio1Exit(Sender: TObject);
    procedure Txt_Precio2Exit(Sender: TObject);
    procedure Txt_SinicialStockExit(Sender: TObject);
    procedure Txt_SFinalStockExit(Sender: TObject);
    procedure AceptarClick(Sender: TObject);
    procedure Flete_artKeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure ScriticoKeyPress(Sender: TObject; var Key: Char);
    procedure ScriticoExit(Sender: TObject);
    procedure txt_vencExit(Sender: TObject);
    procedure txt_vencKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmIngArtProd: TFrmIngArtProd;
  PrecioAnt:real;
  id_articulo,i,j,code,code1  :integer;
  id_periodo,w:string;

implementation

uses DmBD, UFrmMArtProd;

{$R *.dfm}


function TFrmIngArtProd.Text2BD(S:String):String;
var
  I,Largo:Integer;
  M:Char;
  Palabra:String;
begin
   Palabra:='';
   I:=1;
   Largo:=Length(S);
   while (I <= Largo) do
    begin
      M:=S[I];
      if ((((Ord(M)>=33) and (Ord(M)<=45)) or
        ((Ord(M)>=58) and (Ord(M)<=64))) or
        (((Ord(M)>=91) and (Ord(M)<=96)) or
        ((M='¿') or (M='¡'))) or
       (((Ord(M)>=123) and (Ord(M)<=163)) or
       ((Ord(M)>=166) and (Ord(M)<=208)))) or
       ((((Ord(M)>=210) and (Ord(M)<=240)) or
       ((Ord(M)>=242) and (Ord(M)<=254))) or
       (M='/')) then
        begin
           Palabra:=M+Palabra;
           Delete(S,I,1); //Borra del String S, la Posicion I un caracter
           Dec(Largo);  //Disminuye el Tamaño(Cifra) del String S
        end
       else
        Inc(I);
    end;

    Text2BD:=S;
end;

procedure TFrmIngArtProd.VolverClick(Sender: TObject);
begin
    Close;
end;

procedure TFrmIngArtProd.TabControl1Change(Sender: TObject);
var
    s:string;
begin
  case TabControl1.TabIndex of
  0: begin
        Panel1.Visible:=true;
        Panel2.Visible:=false;
        
     end;
  1: begin
        if cbx_grupo.Text <> '' then begin
            s:='select id_grupomayor from grupo_articulos where id_grupo = '+IntToStr(cbx_grupo.KeyValue);
            PQueryADO(ModuloBD.qSS_Q1,s,'o','');
            if ModuloBD.qSS_Q1.FieldByName('id_grupomayor').AsString = '' then begin
                 ShowMessage('Falta El GRUPO MAYOR en la tabla Grupo_Articulos');
                 Exit;
            end
            else begin
                  s:='select id_familia, descripcion from familia where id_grupomayor = '
                        +ModuloBD.qSS_Q1.FieldByName('id_grupomayor').AsString;
                  ModuloBD.qSS_QFamilia.Active:=True;
                  ModuloBD.qSS_QFamilia.Close;
                  ModuloBD.qSS_QFamilia.SQL.Clear;
                  ModuloBD.qSS_QFamilia.SQL.Add(s);
                  ModuloBD.qSS_QFamilia.Open;
            end;
        end;
        Panel1.Visible:=false;
        Panel2.Visible:=true;

     end;
  end;
end;

procedure TFrmIngArtProd.ENombreExit(Sender: TObject);
var
    s:string;
begin
  Enombre.Text:=Trim(Text2BD(Enombre.Text));
  s:='select nombre from articulo where upper(nombre) = '''+Enombre.Text+'''';
  PQueryADO(ModuloBD.qSS_Q1,s,'o','');
  if ModuloBD.qSS_Q1.FieldByName('nombre').AsString <> '' then begin
      //Application.Title:='BackOffice RETAIL';
      ShowMessage('Error. Este nombre existe en la base de datos');
      Enombre.SetFocus;
      Exit;
  end;
  Txt_Producto.Text:=Enombre.Text;
end;

procedure TFrmIngArtProd.Flete_artKeyPress(Sender: TObject; var Key: Char);
begin
If not (key in ['0'..'9','.',chr(8)]) then key:=chr(0);

end;

procedure TFrmIngArtProd.FormCreate(Sender: TObject);
var
s:String;
begin
P_Venta.Items.Add('');
s:='Select nombre from periodo_venta';
ModuloBD.qSS_Query1.Close;
ModuloBD.qSS_Query1.SQL.Clear;
ModuloBD.qSS_Query1.SQL.Add(s);
ModuloBD.qSS_Query1.Open;

while not ModuloBD.qSS_Query1.Eof do
begin
P_Venta.Items.Add(ModuloBD.qSS_Query1.FieldByName('nombre').AsString);
ModuloBD.qSS_Query1.next;
end;
end;

procedure TFrmIngArtProd.EdescripcionExit(Sender: TObject);
begin
    Edescripcion.Text:=Trim(Text2BD(Edescripcion.Text));
end;

procedure TFrmIngArtProd.PrecioKeyPress(Sender: TObject; var Key: Char);
begin
    If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
end;

procedure TFrmIngArtProd.ScriticoExit(Sender: TObject);
begin
if StrToFloat(scritico.Text)>=StrToFloat(Smax.Text) then
begin
  ShowMessage('El Stock Reposición no pude ser mayor al Máximo');
  Scritico.Text:=FloatToStr(StrToFloat(Smax.Text)-1);
  Exit;
end;
if StrToFloat(scritico.Text)<=StrToFloat(SMin.Text) then
begin
  ShowMessage('El Stock Reposición no pude ser menor al Mínimo');
  Scritico.Text:=FloatToStr(StrToFloat(Smax.Text)+1);
  Exit;
end;

end;

procedure TFrmIngArtProd.ScriticoKeyPress(Sender: TObject; var Key: Char);
begin
    If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
end;

procedure TFrmIngArtProd.sinicialKeyPress(Sender: TObject; var Key: Char);
begin
    If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
end;

procedure TFrmIngArtProd.sminKeyPress(Sender: TObject; var Key: Char);
begin
    If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
end;

procedure TFrmIngArtProd.sMaxKeyPress(Sender: TObject; var Key: Char);
begin
    If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
end;

procedure TFrmIngArtProd.impuesto1Exit(Sender: TObject);
var
  Code: Integer;
  I:real;
begin
  Val(impuesto1.Text, I, Code);
  if code <> 0 then begin
    Showmessage('Porcentaje incorrecto!');
    impuesto1.text:='0';
    impuesto1.setfocus;
  end
  else
      if StrToFloat(impuesto1.Text) < 0 then begin
          ShowMessage('El impuesto no puede ser menor que cero');
          impuesto1.Text:='';
          impuesto1.setfocus;
          Exit;
      end;

  impuesto1.Text:=Format('%2.2f',[StrToFloat(impuesto1.text)]);
end;

procedure TFrmIngArtProd.Impuesto2Exit(Sender: TObject);
var
  Code: Integer;
  I:real;
begin
  Val(impuesto2.Text, I, Code);
  if code <> 0 then begin
    Showmessage('Porcentaje incorrecto!');
    impuesto2.text:='0';
    impuesto2.setfocus;
  end
  else
      if StrToFloat(impuesto2.Text) < 0 then begin
          ShowMessage('El impuesto no puede ser menor que cero');
          impuesto2.Text:='';
          impuesto2.setfocus;
          Exit;
      end;

  impuesto2.Text:=Format('%2.2f',[StrToFloat(impuesto2.text)]);
end;

procedure TFrmIngArtProd.sinicialExit(Sender: TObject);
begin
     if Trim(sinicial.Text) = '' then
          sinicial.Text:='0';

     sinicial.Text:=Format('%12.2f',[StrToFloat(sinicial.text)]);
end;

procedure TFrmIngArtProd.sMaxExit(Sender: TObject);
begin

if StrToFloat(smax.Text)<=StrToFloat(Scritico.Text) then
begin
  ShowMessage('El Stock Máximo no pude ser menor al Reposición');
  Exit;
end;
if StrToFloat(smin.Text)>=StrToFloat(Smax.Text) then
begin
  ShowMessage('El Stock Máximo no pude ser menor al Mínimo');
  Exit;
end;

end;

procedure TFrmIngArtProd.Chk_CodBarraClick(Sender: TObject);
begin
  if chk_codbarra.Checked then begin
      lbl_codbarra1.Enabled:=True;
      lbl_codbarra2.Enabled:=True;
      Txt_UCompraCodBarra.Enabled:=True;
      Txt_UInventarioCodBarra.Enabled:=True;
      Txt_UCompraCodBarra.SetFocus;
  end
  else begin
      lbl_codbarra1.Enabled:=False;
      lbl_codbarra2.Enabled:=False;
      Txt_UCompraCodBarra.Enabled:=False;
      Txt_UInventarioCodBarra.Enabled:=False;
  end;
end;

procedure TFrmIngArtProd.Txt_Precio1KeyPress(Sender: TObject;
  var Key: Char);
begin
    If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
end;

procedure TFrmIngArtProd.Txt_Precio2KeyPress(Sender: TObject;
  var Key: Char);
begin
    If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
end;

procedure TFrmIngArtProd.Txt_SinicialStockKeyPress(Sender: TObject;
  var Key: Char);
begin
      If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
end;

procedure TFrmIngArtProd.txt_vencExit(Sender: TObject);
begin
   if txt_venc.text='' then
   txt_venc.Text:='0';
end;

procedure TFrmIngArtProd.txt_vencKeyPress(Sender: TObject; var Key: Char);
begin
    If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
end;

procedure TFrmIngArtProd.Txt_SFinalStockKeyPress(Sender: TObject;
  var Key: Char);
begin
    If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
end;

procedure TFrmIngArtProd.chk_LineaStockClick(Sender: TObject);
begin
  if chk_lineastock.Checked then begin
      lbl_sinicial.Enabled:=True;
      lbl_sfinal.Enabled:=True;
      Txt_SInicialStock.Enabled:=True;
      Txt_SFinalStock.Enabled:=True;
      Txt_SinicialStock.SetFocus;
  end
  else begin
      lbl_sinicial.Enabled:=False;
      lbl_sfinal.Enabled:=False;
      Txt_SInicialStock.Enabled:=False;
      Txt_SFinalStock.Enabled:=False;
  end;
end;

procedure TFrmIngArtProd.chk_CodBarraProdClick(Sender: TObject);
begin
  if chk_codbarraprod.Checked then begin
      lbl_codbarra3.Enabled:=True;
      Txt_CodBarraVenta.Enabled:=True;
      Txt_CodBarraVenta.SetFocus;
  end
  else begin
      lbl_codbarra3.Enabled:=False;
      Txt_CodBarraVenta.Enabled:=False;
  end;
end;

procedure TFrmIngArtProd.sminExit(Sender: TObject);
begin
if StrToFloat(smin.Text)>=StrToFloat(Scritico.Text) then
begin
  ShowMessage('El Stock Mínimo no pude ser mayor al Reposición');
  Exit;
end;
if StrToFloat(smin.Text)>=StrToFloat(Smax.Text) then
begin
  ShowMessage('El Stock Mínimo no pude ser mayor al Máximo');
  Exit;
end;

end;

procedure TFrmIngArtProd.impuesto1KeyPress(Sender: TObject; var Key: Char);
begin
    If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
end;

procedure TFrmIngArtProd.Impuesto2KeyPress(Sender: TObject; var Key: Char);
begin
    If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
end;

procedure TFrmIngArtProd.cbx_inventarioExit(Sender: TObject);
var
    code:integer;
    i:real;
begin
  EInvXCompra.Text:=InputBox('Conversión','¿Cuantos '+ cbx_inventario.text + ' por '+ cbx_compra.text+'?',EInvXCompra.Text);
  if EInvXCompra.Text = '' then begin
     showmessage('Favor complete la pregunta');
     cbx_inventario.SetFocus;
     exit;
  end
  else begin
     val(EInvXCompra.Text,i,code);
     if code<>0 then begin
        Showmessage('Debe ingresar sólo números');
        EInvXCompra.Text:='';
        cbx_inventario.SetFocus;
        exit;
     end;
  end;

  lbInvXCompra.caption:=Cbx_Inventario.text+' X '+ Cbx_Compra.text;
  lblstock.caption:=Cbx_Inventario.text;
  EInvXCompra.Text:=Format('%12.2f',[StrToFloat(EInvXCompra.text)]);

end;

procedure TFrmIngArtProd.cbx_familiaClick(Sender: TObject);
var
   s:string;
begin
  if cbx_familia.Text <> '' then begin
      s:='select f.clase, f.id_grupomayor, g.nombre from familia f, grupomayor g'
            +' where f.id_grupomayor = g.id_grupomayor and f.id_familia = '+IntToStr(cbx_familia.KeyValue);
      PQueryADO(ModuloBD.qSS,s,'o','');
      if ModuloBD.qSS.FieldByName('clase').AsInteger = 1 then
          Txt_TipoFamilia.Text:='FAMILIA MAESTRA'
      else if ModuloBD.qSS.FieldByName('clase').AsInteger = 2 then
               Txt_TipoFamilia.Text:='SUB FAMILIA'
           else begin
                 //Application.Title:='BACKOFFICE RETAIL';
                 ShowMessage('Existe un ERROR en la tabla FAMILIA');
                 Exit;
           end;
      Txt_GrupoMayor.Text:=ModuloBD.qSS.FieldByName('nombre').AsString;
      
  end;
end;

procedure TFrmIngArtProd.Txt_Precio1Exit(Sender: TObject);
begin
  if Trim(Txt_Precio1.Text) = '' then
      Txt_Precio1.Text:='0';

  Txt_Precio1.Text:=Format('%12.0f',[StrToFloat(Txt_Precio1.text)])
end;

procedure TFrmIngArtProd.Txt_Precio2Exit(Sender: TObject);
begin
  if Trim(Txt_Precio2.Text) = '' then
      Txt_Precio2.Text:='0';
      
  Txt_Precio2.Text:=Format('%12.0f',[StrToFloat(Txt_Precio2.text)]);
end;

procedure TFrmIngArtProd.Txt_SinicialStockExit(Sender: TObject);
begin
  if Trim(Txt_SinicialStock.Text) = '' then
      Txt_SinicialStock.Text:='0';

  Txt_SinicialStock.Text:=Format('%12.2f',[StrToFloat(Txt_SinicialStock.text)]);
end;

procedure TFrmIngArtProd.Txt_SFinalStockExit(Sender: TObject);
begin
  if Trim(Txt_SFinalStock.Text) = '' then
      Txt_SFinalStock.Text:='0';

  Txt_SFinalStock.Text:=Format('%12.2f',[StrToFloat(Txt_SFinalStock.text)]);
end;

procedure TFrmIngArtProd.AceptarClick(Sender: TObject);
var r:real;
    s, id_mov_cierre,PVenta:string;
    art_UltPrecio, art_Precio, art_CostoIni, art_stockini, art_stockbodega:real;
    PrecioDetMovArt:Real;
    id_unidad_tmp,nuevo_id_receta,ArtActivo,IdProducto,IdReceta:integer;
    Abrev_unidad,Abreviacion,BodegaCompra,AbrevUnidad,IdArticulo:string;
begin
/// Valido el flete no venga vacio
///
if Flete_art.Text='' then
   Flete_art.Text:='0';

    //Ajustando configuracion de FECHAS
    FormatSettings.ShortDateFormat:='YYYY-MM-DD';
     FormatSettings.DateSeparator := '-';
    //---------------------------------

    //Validaciones para el PANEL 0: Articulo
    if not(Panel1.Visible) then begin
        Panel1.Visible:=true;
        Panel2.Visible:=false;
    end;

    if (ENombre.Text='') then begin
        showmessage('Debe Ingresar nombre de Artículo');
        ENombre.setfocus;
        exit;
    end;
    if (cbx_grupo.text='') then begin
       showmessage('Debe seleccionar grupo');
       cbx_grupo.setfocus;
       exit;
    end;
    if (cbx_bodega.text='') then begin
       showmessage('Debe seleccionar bodega');
       cbx_bodega.setfocus;
       exit;
    end;

    if (cbx_compra.text='') then begin
       showmessage('Debe seleccionar Unidad de Compra');
       cbx_compra.setfocus;
       exit;
    end;
    if (cbx_inventario.text='') then begin
       showmessage('Debe seleccionar Unidad de Inventario');
       cbx_inventario.setfocus;
       exit;
    end;
    If (StrToFloat(smin.Text)>=StrToFloat(smax.Text)) then  begin
       showmessage('El stock Mínimo debe ser menor que stock Máximo');
       smin.SetFocus;
       EXIT;
    end;
    if chk_codbarra.Checked then begin
        if Trim(Txt_UCompraCodBarra.Text) = '' then begin
            ShowMessage('Debe establecer el código de barra de la Unidad de Compra');
            Txt_UCompraCodBarra.SetFocus;
            Exit;
        end;
        if Trim(Txt_UInventarioCodBarra.Text) = '' then begin
            ShowMessage('Debe establecer el código de barra de la Unidad de Inventario');
            Txt_UInventarioCodBarra.SetFocus;
            Exit;
        end;

        s:='select id_articulo from articulo where codigo_barra_ucompra = '''
             +Trim(Txt_UCompraCodBarra.Text)+'''';
        PQueryADO(ModuloBD.qSS,s,'o','');
        if ModuloBd.qSS.FieldByName('id_articulo').AsString <> '' then begin
             ShowMessage('Código de barra ya existe en la base de datos. (Unidad Compra)');
             Exit;
        end;

        s:='select id_articulo from articulo where codigo_barra_uinventario = '''
             +Trim(Txt_UInventarioCodBarra.Text)+'''';


        PQueryADO(ModuloBD.qSS,s,'o','');
        if ModuloBd.qSS.FieldByName('id_articulo').AsString <> '' then begin
             ShowMessage('Código de barra ya existe en la base de datos. (Unidad Inventario)');
             Exit;
        end;

    end;
    if StrToFloat(impuesto1.Text) <= 0 then begin
         ShowMessage('El impuesto 1, debe ser mayor que cero');
         impuesto1.SetFocus;
         Exit;
    end;

    //Validaciones para el PANEL 1: Producto
    if not(Panel2.Visible) then begin
        if cbx_grupo.Text <> '' then begin
            s:='select id_grupomayor from grupo_articulos where id_grupo = '+IntToStr(cbx_grupo.KeyValue);
            PQueryADO(ModuloBD.qSS_Query1,s,'o','');
            if ModuloBD.qSS_Query1.FieldByName('id_grupomayor').AsString = '' then begin
                ShowMessage('Falta El GRUPO MAYOR en la tabla Grupo_Articulos');
                Exit;
            end
            else begin
                 s:='select id_familia, descripcion from familia where id_grupomayor = '
                      +ModuloBD.qSS_Query1.FieldByName('id_grupomayor').AsString;
                 ModuloBD.qSS_QFamilia.Active:=True;
                 ModuloBD.qSS_QFamilia.Close;
                 ModuloBD.qSS_QFamilia.SQL.Clear;
                 ModuloBD.qSS_QFamilia.SQL.Add(s);
                 ModuloBD.qSS_QFamilia.Open;
            end;
        end;
        Panel1.Visible:=False;
        Panel2.Visible:=True;
    end;
    if cbx_familia.Text = '' then begin
       showmessage('Debe seleccionar la Familia');
       cbx_familia.setfocus;
       Exit;
    end;
    if Trim(Txt_Precio1.Text) = '' then begin
        ShowMessage('Debe establecer el Precio 1');
        Txt_Precio1.SetFocus;
        Exit;
    end;
    if Trim(Txt_Precio2.Text) = '' then
        Txt_Precio2.Text:='0';

    if cbx_claseproducto.Text = '' then begin
        ShowMessage('Debe establecer la Clase de Producto');
        cbx_claseproducto.SetFocus;
        Exit;
    end;

    if chk_lineastock.Checked then begin
        if Trim(Txt_SinicialStock.Text) = '' then
            Txt_SinicialStock.Text:='0';

        if Trim(Txt_SFinalStock.Text) = '' then
            Txt_SFinalStock.Text:='0';    
    end;

    if chk_codbarraprod.Checked then begin
        if Trim(Txt_CodBarraVenta.Text) = '' then begin
            ShowMessage('Debe establecer el código de barra del producto para la venta');
            Txt_CodBarraVenta.SetFocus;
            Exit;
        end;

        s:='select codigo from producto_asociado where codigo ='''
             +Trim(Txt_CodBarraVenta.Text)+'''';
        PQueryADO(ModuloBD.qSS,s,'o','');
        if ModuloBd.qSS.FieldByName('codigo').AsString <> '' then begin
             ShowMessage('Código de barra ya existe en la base de datos. (Producto Venta)');
             Exit;
        end;
    end;

    //Validaciones OK!!!, el panel 0 debe estar primero.
    Panel1.Visible:=True;
    Panel2.Visible:=False;
    //--------------------------

    s:='select max(id_periodo) as id_periodo from periodo';
    PQueryADO(ModuloBD.qSS_Q1,s,'o','');
    if ModuloBD.qSS_Q1.FieldByName('id_periodo').AsString = '' then begin
        ShowMessage('Falta en la tabla de PERIODO iniciar el Primer Registro.');
        Exit;
    end;
    id_periodo:=ModuloBD.qSS_Q1.Fieldbyname('id_periodo').AsString;

    s:='select abrev from unidad where id_unidad = '+IntToStr(cbx_inventario.KeyValue);
    PQueryADO(ModuloBD.qSS_Q1,s,'o','');
    if ModuloBD.qSS_Q1.FieldByName('abrev').AsString = '' then
        AbrevUnidad:='ND'
    else
        AbrevUnidad:=ModuloBD.qSS_Q1.FieldByName('abrev').AsString;

    if CbActivo.checked then
        ArtActivo:=1
    else
        ArtActivo:=0;

    if cbx_pventa.Text = '' then
        PVenta:='NULL'
    else
        PVenta:=IntToStr(cbx_pventa.KeyValue);

   if P_Venta.Text = '' then
        PVenta:='NULL'
    else
      begin
        s:='SELECT ID_PV FROM PERIODO_VENTA WHERE NOMBRE='''+P_Venta.Text+'''';
          PQueryADO(ModuloBD.qSS_Q1,s,'o','');
          PVenta:=ModuloBD.qSS_Q1.FieldByName('ID_PV').AsString;
         if PVenta='' then
            PVenta:='NULL';
      end;

    art_UltPrecio:=strtofloat(precio.text);
    art_Precio:=(strtofloat(precio.text)/StrToFloat(EinvxCompra.text)) * (((StrToFloat(impuesto2.text))/100)+1);
    PrecioDetMovArt:=strtofloat(precio.text)/StrToFloat(EinvxCompra.text);
    art_CostoIni:=(strtofloat(precio.text)/StrToFloat(EinvxCompra.text)) * (((StrToFloat(impuesto2.text))/100)+1);

    //Grabo en la tabla: ARTICULO
    s:='insert into articulo (nombre, precio, ultprecio, costoini, id_bodega, id_grupo, smin, smax,'
          +'sinicial, periodo, descripcion, impuesto1, impuesto2, activo, codigo_barra_ucompra,'
          +'codigo_barra_uinventario,flete,dias_vencimiento) VALUES ('
          +''''+Trim(Enombre.Text)+''','
          +Format('%12.2f',[art_Precio])+','
          +Format('%12.2f',[art_UltPrecio])+','
          +Format('%12.2f',[art_CostoIni])+','
          +IntToStr(cbx_bodega.KeyValue)+','
          +IntToStr(cbx_grupo.KeyValue)+','
          +smin.Text+','
          +smax.Text+','
          +sinicial.Text+','
          +id_periodo+','
          +''''+Trim(EDescripcion.Text)+''','
          +impuesto1.Text+','
          +impuesto2.Text+','
          +IntToStr(ArtActivo)+','
          +''''+Trim(Txt_UCompraCodBarra.Text)+''','
          +''''+Trim(Txt_UInventarioCodBarra.Text)+''','''+Flete_art.Text+''','+Trim(txt_venc.Text)+')';
     PQueryADO(ModuloBD.qSS_Q1,s,'e','');

     s:='select scope_identity() as ultimo';
     PQueryADO(ModuloBD.qSS,s,'o','');
     IdArticulo:=Modulobd.qSS.fieldbyname('ultimo').asstring;

     //Grabo en la tabla: STOCK_BODEGA
     s:='insert into stock_bodega (id_bodega, id_articulo, cantidad, unid, nombre,'
        +'smin,smax,squiebre,stockini,costoini) '
          +' VALUES ('
          +IntToStr(cbx_bodega.KeyValue)+','
          +IdArticulo+','
          +sinicial.Text+','
          +''''+AbrevUnidad+''','
          +''''+Trim(Enombre.Text)+''','
          +smin.Text+','
          +smax.Text+','
          +scritico.Text+','
          +sinicial.Text+','
          +Format('%12.2f',[art_CostoIni])+')';
     PQueryADO(ModuloBD.qSS_Q1,s,'e','');

     //Grabo en la tabla: CONVERSION_UNID
     s:='insert into conversion_unid (id_articulo, id_unid_compra, id_unid_inventario, id_unid_receta,'
          +'invxcompra, recetaxinv,invxutilizable,precio) VALUES ('
          +IdArticulo+','
          +IntToStr(cbx_compra.KeyValue)+','
          +IntToStr(cbx_inventario.KeyValue)+','
          +IntToStr(cbx_inventario.KeyValue)+','
          +EInvXCompra.Text+','
          +'1,1'
          +','''+Trim(Format('%12.2f',[art_Precio]))+''')';
     PQueryADO(ModuloBD.qSS_Q1,s,'e','');

     //Grabo en la tabla: RECETA y RECETA_INGREDIENTE
     s:='select max(id_receta) as maximo from receta';
     PQueryADO(ModuloBD.qSS_Q1,s,'o','');
     if ModuloBD.qSS_Q1.FieldByName('maximo').AsString = '' then
          IdReceta:=1
     else
          IdReceta:=ModuloBD.qSS_Q1.FieldByName('maximo').AsInteger + 1;
     formatsettings.ShortDateFormat:='YYYY-MM-DD';
     s:='insert into receta (id_receta,nombre,fcreacion,fmodificacion,'
          +'porciones,costoporcion,precio,variacion_costo) values ('
          +IntToStr(IdReceta)+','
          +''''+trim(ENombre.Text)+''','
          +''''+DatetoStr(date)+''','
          +''''+DatetoStr(date)+''',1,'
          +Format('%12.2f',[art_Precio])+','
          +Format('%12.2f',[art_Precio])+',0.10)';
     PQueryADO(ModuloBD.qSS,s,'e','');

     s:='insert into receta_ingrediente (id_receta,id_articulo,cantidad,unidad,costo) values ('
          +IntToStr(IdReceta)+','
          +IdArticulo+',1,'
          +''''+AbrevUnidad+''','
          +Format('%12.2f',[art_Precio])+')';
     PQueryADO(ModuloBD.qSS,s,'e','');

     //Grabo en CINGRESO_BODEGA
     s:='select id_centroingreso from centro_ingreso';
     PQueryADO(ModuloBD.qSS,s,'o','');
     while not ModuloBD.qSS.Eof do begin
          s:='insert into cingreso_bodega (id_articulo, id_centroingreso, id_bodega) VALUES ('
                +IdArticulo+','
                +ModuloBD.qSS.FieldByName('id_centroingreso').AsString+','
                +IntToStr(cbx_bodega.KeyValue)+')';
          PQueryADO(ModuloBD.qSS_Q1,s,'e','');

          ModuloBD.qSS.Next;
     end;

     //Grabo en tabla: DETMOVART
     s:='select max(id_mov) as ultimo from movart where tipo = 0';
     PQueryADO(ModuloBD.qSS,s,'o','');
     if not ModuloBd.qSS.eof then begin
          id_mov_cierre:=ModuloBd.qSS.fieldbyname('ultimo').asstring;

          if trim(id_mov_cierre) <> '' then begin
              s:='select id_bodega, nombre from bodega order by id_bodega';
              PQueryADO(ModuloBD.qSS,s,'o','buscando el ultimo cierre de periodo');

              art_stockbodega:=art_stockini;
              BodegaCompra:=IntToStr(cbx_bodega.KeyValue);
              While not ModuloBD.qSS.eof do begin
                    if BodegaCompra <> ModuloBD.qSS.fieldbyname('id_bodega').asstring then
                          art_stockbodega:=0
                    else
                          art_stockbodega:=art_stockini;

                    s:='insert into detMovArt (id_mov, id_tipo,nmov,'
                          +'id_articulo,PrecioUnit,cant,'
                          +'enstock,id_bodega,id_bodOrigen,'
                          +' id_bodDestino,mov,saldo,debe,haber,total,CostoUnitAnt,StockAnt,costoUnit,id_centroingreso,BOrigen,Bdestino)'
                          +' values ('
                          +intToStr(StrToInt(id_mov_cierre))+','
                          +intToStr(1)+','
                          +intToStr(StrToInt(id_mov_cierre))+','
                          + IntToStr(id_articulo)+','
                          + N2BD(PrecioDetMovArt)+','
                          + Format('%12.2f',[art_stockbodega])+','
                          + n2bd(art_stockini)+','      //enstock
                          + ModuloBd.qSS.fieldbyname('id_bodega').asstring+','
                          + ModuloBd.qSS.fieldbyname('id_bodega').asstring+','
                          + IntToStr(1)+','
                          + IntToStr(1)+','
                          +Format('%12.2f',[art_stockbodega])+','
                          +Format('%12.2f',[0.0])+','    //DEBE
                          +Format('%12.2f',[0.0])+',' //HABER
                          +Format('%12.2f',[art_stockbodega*art_Precio])+','
                          +Format('%12.2f',[art_Precio])+','
                          +Format('%12.2f',[art_stockini])+','
                          +Format('%12.2f',[art_Precio])+','    // costo unitario
                          + IntTostr(1)+','''
                          + upperCASE(ModuloBd.qSS.fieldbyname('nombre').asstring)+''','''
                          + 'CIERRE PERIODO'''
                          +')';
                    PQueryADO(ModuloBD.qSS3,s,'e','Transferencia: bodega Origen');

                    ModuloBd.qSS.next;
              end;
          end;
     end;

     //Grabo en tabla: PRODUCTO
     s:='select max(id_producto) as maximo from producto';
     PQueryADO(ModuloBD.qSS_Q1,s,'o','');
     if ModuloBD.qSS_Q1.FieldByName('maximo').AsString = '' then
          IdProducto:=1
     else
          IdProducto:=ModuloBD.qSS_Q1.FieldByName('maximo').AsInteger + 1;

     s:='insert into producto (id_producto,nombre,descripcion,id_familia,precio1,precio2,precio3,id_receta,'
           +'claseproducto,activo,id_pv) values('
           +IntToStr(IdProducto)+','
           +''''+'F'+IntToStr(cbx_familia.KeyValue)+'P'+IntToStr(IdProducto)+''','
           +''''+Trim(ENombre.Text)+''','
           +IntToStr(cbx_familia.KeyValue)+','
           +Txt_Precio1.Text+','
           +Txt_Precio2.Text+','
           +'0,' //Precio3 Siempre en cero
           +IntToStr(IdReceta)+','
           +IntToStr(cbx_claseproducto.KeyValue)+','
           +IntToStr(ArtActivo)+','
           +PVenta+')';
     PQueryADO(ModuloBD.qSS_Q1,s,'e','');

     if chk_LineaStock.Checked then begin
          s:='INSERT INTO producto_stock(id_producto,stockini,stockactual,stockmin) '
             +'VALUES '
             +'('''+IntToStr(IdProducto)+''','
             +Txt_SinicialStock.Text+','
             +Txt_SinicialStock.Text+','
             +Txt_SFinalStock.Text+')';
          PQueryADO(ModuloBD.qSS_Q1,s,'e','');

          s:='INSERT INTO producto_stock_embudo(id_producto_in, id_producto_out) '
             +'VALUES '
             +'('''+IntToStr(IdProducto)+''','''+IntToStr(IdProducto)+''')';
          PQueryADO(ModuloBD.qSS_Q1,s,'e','');
     end;

     if chk_codbarraprod.Checked then begin
          s:='insert into producto_asociado (id_producto, codigo) VALUES ('
                +IntToStr(IdProducto)+','
                +''''+Txt_CodBarraVenta.Text+''')';
          PQueryADO(ModuloBD.qSS_Q1,s,'e','');
     end;

     FrmMArtProd.show;
     FrmMArtProd.FormActivate(sender);
     ModuloBD.qSS_Qart.filtered:=false;
     FrmMArtProd.sgrid.setfocus;

     Modalresult:=1;

end;

end.
