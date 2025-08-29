unit UfrmConfigPantalla;

interface
//PARA AGREGAR FUNCION SE DEBE ESPECIFICAR FUNCIONES CARGAVALOR Y GRABAVALOR 
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, ExtDlgs, Mask, DBCtrls, Db,
  DBTables,  jpeg;

type
  TfrmConfigPantalla = class(TForm)
    BitBtn2: TBitBtn;
    Timer1: TTimer;
    Salir: TButton;
    Panel1: TPanel;
    Etiqueta: TEdit;
    posicion: TComboBox;
    Label3: TLabel;
    Label2: TLabel;
    Label1: TLabel;
    Ancho: TEdit;
    Alto: TEdit;
    BitBtn1: TBitBtn;
    Button2: TButton;
    FontDialog1: TFontDialog;
    OpenPictureDialog1: TOpenPictureDialog;
    UpDown1: TUpDown;
    UpDown2: TUpDown;
    Label4: TLabel;
    GroupBox1: TGroupBox;
    Button3: TButton;
    Label5: TLabel;
    Label6: TLabel;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    Label7: TLabel;
    Label8: TLabel;
    valor: TComboBox;
    Borrar: TImage;
    Button4: TButton;
    Query1: TQuery;
    funcion: TTable;
    Button5: TButton;
    Cfuncion: TComboBox;
    Nuevo: TImage;
    PantSig: TComboBox;
    Label9: TLabel;
    funcionID_FUNCION: TIntegerField;
    funcionID_CATEGORIA: TIntegerField;
    funcionNOMBRE: TStringField;
    funcionDESCRIPCION: TStringField;
    procedure BitBtn2MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure BitBtn2MouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure FormActivate(Sender: TObject);
    procedure BitBtn2MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure Button1Click(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure UpDown1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure UpDown2MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure Button2Click(Sender: TObject);
    procedure SalirClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure posicionChange(Sender: TObject);
    procedure EtiquetaChange(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure valorExit(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure CfuncionChange(Sender: TObject);
    procedure CfuncionExit(Sender: TObject);
    procedure CargarBotones;
    procedure Button4Click(Sender: TObject);
    procedure CargaStyle(boton:Tbitbtn;style:string);
    procedure CargaLayout(boton:Tbitbtn;Layout:string);
    function grabaStyle(boton:Tbitbtn):string;
    function grabaLayout(boton:Tbitbtn):string;
    function grabavalor(boton:Tbitbtn):string;
    function cargavalor():string;
    procedure llenavalor;
procedure LlenarCombo(Combo:TComboBox;table,campo:string);
    procedure PantSigExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  accion:string;

  end;
  type
  func = record
    funcion: string;
    valor:string;
    pantsig:string;
  end;
var
  frmConfigPantalla: TfrmConfigPantalla;
  xori,yori,NroObj:integer;
  arrastrar,carac,cancelar:boolean;
  boton:TBitBtn;
  seleccion:tobject;
  funciones: array of func;


implementation
uses ufrmmconfigpantalla;
{$R *.DFM}
{##############################################################
funciones sin valor ---> nada....
funciones con valor ---> agregar en:
                                    - CargaValor.
                                    - GrabarValor.
                                    - Valor.onExit.
                                    - Cfuncion.onExit.
REVISAR.
###############################################################}
procedure Tfrmconfigpantalla.llenavalor;
begin
        case funcionId_Funcion.Value of
          2,28,36,41:  LlenarCombo(valor,'tipo_pago where factor<>5 and factor<>6','descripcion');
          3:  LlenarCombo(valor,'tipo_pago where factor=5 and factor<>6','descripcion');
          43:  LlenarCombo(valor,'tipo_pago where factor=5 and factor<>6 and valor1 is not null','descripcion');
          7:  LlenarCombo(valor,'tipo_docto','documento');
          8,42:  LlenarCombo(valor,'familia','descripcion');
          9:  LlenarCombo(valor,'pantalla','nombre');
          11: begin
                        valor.Clear;
                        valor.Items.Add('Mantener Sesión');
                        valor.Items.Add('Cerrar Sesión');
              end;
          19: LlenarCombo(valor,'tipo_docto','documento');
          21: LlenarCombo(valor,'tipo_pago where factor=4','descripcion');
          27: LlenarCombo(valor,'producto','descripcion');
          35: LlenarCombo(valor,'tipo_pago where factor<>5 and factor<>6','descripcion');

        else
          valor.Clear;
        end;
end;

function Tfrmconfigpantalla.grabavalor(boton:Tbitbtn):string;
var
valor:string;
begin
   valor:='';
   if (funcionId_Funcion.Value=2) or (funcionId_Funcion.Value=28) or (funcionId_Funcion.Value=35) or (funcionId_Funcion.Value=36) then
   begin
        Query1.sql.Clear;
        Query1.sql.Add('select id_tipopago from tipo_pago where descripcion='''+funciones[boton.ComponentIndex-nroOBJ].valor+'''');
        query1.open;
        valor:=query1.fieldbyname('id_tipopago').asstring;
   end;
   if (funcionId_Funcion.Value=3) or (funcionId_Funcion.Value=41) or (funcionId_Funcion.Value=43) then
   begin
        Query1.sql.Clear;
        Query1.sql.Add('select id_tipopago from tipo_pago where descripcion='''+funciones[boton.ComponentIndex-nroOBJ].valor+'''');
        query1.open;
        valor:=query1.fieldbyname('id_tipopago').asstring;
   end;
   if (funcionId_Funcion.Value=7) then
   begin
        Query1.sql.Clear;
        Query1.sql.Add('select id_tipodocto from tipo_docto where documento='''+funciones[boton.ComponentIndex-nroOBJ].valor+'''');
        query1.open;
        valor:=query1.fieldbyname('id_tipodocto').asstring;
   end;
   if (funcionId_Funcion.Value=8) or (funcionId_Funcion.Value=42) then
   begin
        Query1.sql.Clear;
        Query1.sql.Add('select id_familia from familia where descripcion='''+funciones[boton.ComponentIndex-nroOBJ].valor+'''');
        query1.open;
        valor:=query1.fieldbyname('id_familia').asstring;
   end;
   if (funcionId_Funcion.Value=9) then
   begin
        Query1.sql.Clear;
        Query1.sql.Add('select id_pantalla from pantalla where nombre='''+funciones[boton.ComponentIndex-nroOBJ].valor+'''');
        query1.open;
        valor:=query1.fieldbyname('id_pantalla').asstring;
   end;
   if (funcionId_Funcion.Value=11) then
   begin
       if funciones[boton.ComponentIndex-nroOBJ].valor='Cerrar Sesión' then
          valor:='1'
       else
          valor:='0';
   end;
   if (funcionId_Funcion.Value=19) then
   begin
        Query1.sql.Clear;
        Query1.sql.Add('select id_tipodocto from tipo_docto where documento='''+funciones[boton.ComponentIndex-nroOBJ].valor+'''');
        query1.open;
        valor:=query1.fieldbyname('id_tipodocto').asstring;
   end;
   if (funcionId_Funcion.Value=21) then
   begin
        Query1.sql.Clear;
        Query1.sql.Add('select id_tipopago from tipo_pago where descripcion='''+funciones[boton.ComponentIndex-nroOBJ].valor+'''');
        query1.open;
        valor:=query1.fieldbyname('id_tipopago').asstring;
   end;
if (funcionId_Funcion.Value=27) then
   begin
        Query1.sql.Clear;
        Query1.sql.Add('select id_producto from producto where descripcion='''+funciones[boton.ComponentIndex-nroOBJ].valor+'''');
        query1.open;
        valor:=query1.fieldbyname('id_producto').asstring;
   end;

   grabavalor:=valor;
end;

function Tfrmconfigpantalla.cargavalor():string;
var
valor:string;
begin
   valor:=FrmMConfigPantalla.DpantallaValor.Value;
   if (valor<>'')then begin
   if (FrmMConfigPantalla.DpantallaFuncion.Value=2) or (FrmMConfigPantalla.DpantallaFuncion.Value=28) or (FrmMConfigPantalla.DpantallaFuncion.Value=35) or (FrmMConfigPantalla.DpantallaFuncion.Value=36) then
   begin
                Query1.sql.Clear;
                Query1.sql.Add('select descripcion from tipo_pago where id_tipopago='+FrmMConfigPantalla.DpantallaValor.Value);
                query1.open;
                valor:=query1.fieldbyname('descripcion').asstring;
   end else
   if (FrmMConfigPantalla.DpantallaFuncion.Value=3) or (FrmMConfigPantalla.DpantallaFuncion.Value=41)
      or (FrmMConfigPantalla.DpantallaFuncion.Value=43) then
   begin
        if FrmMConfigPantalla.DpantallaValor.Value<>'' then
        begin
                Query1.sql.Clear;
                Query1.sql.Add('select descripcion from tipo_pago where id_tipopago='+FrmMConfigPantalla.DpantallaValor.Value);
                query1.open;
                valor:=query1.fieldbyname('descripcion').asstring;
        end;
   end else
   if (FrmMConfigPantalla.DpantallaFuncion.Value=7) then
   begin
        Query1.sql.Clear;
        Query1.sql.Add('select documento from tipo_docto where id_tipodocto='+FrmMConfigPantalla.DpantallaValor.Value);
        query1.open;
        valor:=query1.fieldbyname('documento').asstring;
   end else
   if (FrmMConfigPantalla.DpantallaFuncion.Value=8) then
   begin
        Query1.sql.Clear;
        Query1.sql.Add('select descripcion from familia where id_familia='+FrmMConfigPantalla.DpantallaValor.Value);
        query1.open;
        valor:=query1.fieldbyname('descripcion').asstring;
   end else
   if (FrmMConfigPantalla.DpantallaFuncion.Value=9) then
   begin
        Query1.sql.Clear;
        Query1.sql.Add('select nombre from pantalla where id_pantalla='+FrmMConfigPantalla.DpantallaValor.Value);
        query1.open;
        valor:=query1.fieldbyname('nombre').asstring;
   end else
   if (FrmMConfigPantalla.DpantallaFuncion.Value=11) then
   begin
       if FrmMConfigPantalla.DpantallaValor.Value='1' then
        valor:='Cerrar Sesión' else
        valor:='Mantener Sesión';
   end else
   if (FrmMConfigPantalla.DpantallaFuncion.Value=19) then
   begin
        Query1.sql.Clear;
        Query1.sql.Add('select documento from tipo_docto where id_tipodocto='+FrmMConfigPantalla.DpantallaValor.Value);
        query1.open;
        valor:=query1.fieldbyname('documento').asstring;
   end;
   if (FrmMConfigPantalla.DpantallaFuncion.Value=21) then
   begin
        if FrmMConfigPantalla.DpantallaValor.Value<>'' then
        begin
                Query1.sql.Clear;
                Query1.sql.Add('select descripcion from tipo_pago where id_tipopago='+FrmMConfigPantalla.DpantallaValor.Value);
                query1.open;
                valor:=query1.fieldbyname('descripcion').asstring;
        end;
   end;
   if (FrmMConfigPantalla.DpantallaFuncion.Value=27) then
   begin
        Query1.sql.Clear;
        Query1.sql.Add('select descripcion from producto where id_producto='+FrmMConfigPantalla.DpantallaValor.Value);
        query1.open;
        valor:=query1.fieldbyname('descripcion').asstring;
   end;

  end;
  cargavalor:=valor;
end;

function Tfrmconfigpantalla.grabaLayout(boton:Tbitbtn):string;
var
layout:string;
begin
   layout:='';
   if boton.Layout=blGlyphLeft then
       layout:='blGlyphLeft';
   if boton.Layout=blGlyphRight then
       layout:='blGlyphRight';
   if boton.Layout=blGlyphTop then
       layout:='blGlyphTop';
   if boton.Layout=blGlyphBottom then
       layout:='blGlyphBottom';
   grabalayout:=layout;
end;


function Tfrmconfigpantalla.grabaStyle(boton:Tbitbtn):string;
var
estilo:string;
begin
   estilo:='';
   if fsBold in boton.Font.style then
       estilo:='fsBold';
   if fsItalic in boton.Font.style then
       estilo:='fsItalic';
   if (fsBold in boton.Font.style)
   and (fsItalic in boton.Font.style) then
       estilo:='fsBoldItalic';
   grabastyle:=estilo;
end;


procedure Tfrmconfigpantalla.CargaStyle(boton:Tbitbtn;style:string);
begin
        if (style='fsBold') then boton.Font.Style:=[fsBold];
        if (style='fsItalic') then boton.Font.Style:=[fsItalic];
        if (style='fsUnderline') then boton.Font.Style:=[fsUnderline];
        if (style='fsStrikeout') then boton.Font.Style:=[fsStrikeout];
        if (style='fsBoldItalic') then boton.Font.Style:=[fsItalic,fsBold];
end;

procedure Tfrmconfigpantalla.CargaLayout(boton:Tbitbtn;Layout:string);
begin
        if (Layout='blGlyphLeft') then boton.Layout:=blGlyphLeft;
        if (Layout='blGlyphRight') then boton.Layout:=blGlyphRight;
        if (Layout='blGlyphTop') then boton.Layout:=blGlyphTop;
        if (Layout='blGlyphBottom') then boton.Layout:=blGlyphBottom;
end;


procedure Tfrmconfigpantalla.CargarBotones;
var
puente:Tbitmap;
i:integer;
begin
   FrmMConfigPantalla.Dpantalla.Filter:='id_pantalla='+FrmMConfigPantalla.pantallaId_pantalla.AsString;
   FrmMConfigPantalla.Dpantalla.Filtered:=true;
   FrmMConfigPantalla.Dpantalla.close;
   FrmMConfigPantalla.Dpantalla.open;
   FrmMConfigPantalla.Dpantalla.First;
   funcion.IndexFieldNames:='id_funcion';
   carac:=false;
   i:=0;
   while not FrmMConfigPantalla.Dpantalla.Eof do
   begin
        boton:=TBitBtn.Create(frmConfigPantalla);
        boton.parent:=frmConfigPantalla;
        boton.OnMouseDown:=BitBtn2.OnMouseDown;
        boton.OnMouseMove:=BitBtn2.OnMousemove;
        boton.OnMouseUp:=BitBtn2.OnMouseUp;
        boton.Width:=66*FrmMConfigPantalla.DpantallaAncho.Value;
        boton.Height:=66*FrmMConfigPantalla.DpantallaAlto.Value;
        boton.Top:=Panel1.Height+66*FrmMConfigPantalla.DpantallaFila.Value-66;
        boton.left:=66*FrmMConfigPantalla.DpantallaCol.Value-66;
        boton.Caption:=FrmMConfigPantalla.DpantallaEtiqueta.Value;
        SetLength(funciones,Length(funciones)+1 );
        if not FrmMConfigPantalla.DpantallaFuncion.IsNull then
           begin
                funcion.FindKey([FrmMConfigPantalla.dpantallafuncion.value]);
                funciones[i].funcion:=funcionDescripcion.AsString;
                funciones[i].valor:=cargavalor();
           end;
        // cargo pant sig
        if FrmMConfigPantalla.DpantallaSigPantalla.AsString<>'' then
        begin
                Query1.SQL.Clear;
                Query1.SQL.Add('select * from pantalla where id_pantalla='+FrmMConfigPantalla.DpantallaSigPantalla.AsString);
                Query1.open;
                if not query1.eof then
                        funciones[i].pantsig:=query1.FieldByName('descripcion').asstring;
        end;
        // font color
        if FrmMConfigPantalla.DpantallaFontColor.Value<>'' then
              boton.Font.Color :=Ord(Lo(FrmMConfigPantalla.DpantallaFontColor.AsInteger))+ Ord(Lo(FrmMConfigPantalla.DpantallaFontColor.AsInteger shr 8)) shl 8
              + Ord(Lo(FrmMConfigPantalla.DpantallaFontColor.AsInteger shr 16)) shl 16
              + Ord(Lo(FrmMConfigPantalla.DpantallaFontColor.AsInteger shr 24)) shl 24
                ;
        boton.Font.Size:=FrmMConfigPantalla.DpantallaFontSize.Value;
        boton.Font.Name:=FrmMConfigPantalla.DpantallaFontName.Value;
        CargaStyle(boton,FrmMConfigPantalla.DpantallaFontStyle.Value);
        CargaLayout(boton,FrmMConfigPantalla.DpantallaBitmapLayout.Value);
        if not FrmMConfigPantalla.DpantallaBitmap.IsNull then
           begin
                puente:=TBitmap.Create;
                try
                puente.Assign((FrmMConfigPantalla.DpantallaBitmap as TBlobfield));
                boton.Glyph:=puente;
                puente.free;
                except
                end;
           end;
        FrmMConfigPantalla.Dpantalla.Next;
        i:=i+1;
   end;
   funcion.IndexFieldNames:='descripcion';
end;

procedure Tfrmconfigpantalla.LlenarCombo(Combo:TComboBox;table,campo:string);
begin
 Combo.Clear;
 with frmConfigPantalla.query1 do
 begin
   sql.clear;
   sql.add('select * from '+table + ' order by ' + campo);
   open;
   if Eof then
   begin
        ShowMessage('No existen Valores Definidos para esa función');
        Cfuncion.ItemIndex:=-1;
   end
   else
   while not eof do
   begin
     Combo.items.add(Fieldbyname(Campo).Asstring);
     Next;
   end;
   close
 end;
end;

procedure TfrmConfigPantalla.BitBtn2MouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  xori:=x;
  yori:=y;
  arrastrar:=true;
     carac:=true;
     seleccion:=sender;
     alto.Text:=inttostr(tBitBtn(sender).Height div 66);
     ancho.Text:=inttostr(tBitBtn(sender).Width div 66);
     FontDialog1.Font:=TBitBtn(sender).Font;
     if TBitBtn(sender).Layout=blGlyphLeft then
        posicion.ItemIndex:=3 else
     if TBitBtn(sender).Layout=blGlyphright then
        posicion.ItemIndex:=4 else
     if TBitBtn(sender).Layout=blGlyphTOP then
        posicion.ItemIndex:=1 else
     if TBitBtn(sender).Layout=blGlyphbottom then
        posicion.ItemIndex:=2 else
        posicion.ItemIndex:=-1;
     Etiqueta.Text:=TBitBtn(seleccion).Caption;
//        ShowMessage(funciones[TBitBtn(seleccion).ComponentIndex-nroOBJ].funcion);
if funciones[TBitBtn(seleccion).ComponentIndex-nroOBJ].pantsig<>'' then
       PantSig.ItemIndex:=PantSig.Items.IndexOf(funciones[TBitBtn(seleccion).ComponentIndex-nroOBJ].pantsig)
else
        PantSig.ItemIndex:=-1;

if funciones[TBitBtn(seleccion).ComponentIndex-nroOBJ].funcion<>'' then
begin
        funcion.FindKey([funciones[TBitBtn(seleccion).ComponentIndex-nroOBJ].funcion]);
        Cfuncion.ItemIndex:=Cfuncion.Items.IndexOf(funciones[TBitBtn(seleccion).ComponentIndex-nroOBJ].funcion);
        llenavalor;
        valor.Text:=funciones[TBitBtn(seleccion).ComponentIndex-nroOBJ].valor;
        valor.ItemIndex:=valor.items.indexof(funciones[TBitBtn(seleccion).ComponentIndex-nroOBJ].valor);
end
else
begin
        Cfuncion.ItemIndex:=-1;
        valor.Clear;
end;

end;

procedure TfrmConfigPantalla.BitBtn2MouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);
begin
if (arrastrar) then
begin
     tBitBtn(sender).left:=tBitBtn(sender).left+x-xori;
     tBitBtn(sender).top:=tBitBtn(sender).top+y-yori;
end;
end;

procedure TfrmConfigPantalla.FormActivate(Sender: TObject);
begin
arrastrar:=false;
carac:=false;
cancelar:=false;
LlenarCombo(Cfuncion,'funcion','descripcion');
LlenarCombo(pantsig,'pantalla','descripcion');
NroObj:=ComponentCount;
//ShowMessage(inttostr(nroobj));
if accion='cargar' then CargarBotones;
valor.Clear;
end;

procedure TfrmConfigPantalla.BitBtn2MouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
  var
  i:integer;
begin
arrastrar:=false;
if (TBitBtn(sender).top+y>borrar.Top) and (TBitBtn(sender).top+y<(borrar.Top+Borrar.Height)) and
   (TBitBtn(sender).left+x>borrar.Left) and (TBitBtn(sender).left+x<(borrar.left+Borrar.Width)) then
 begin
   if (MessageDlg('Esta Seguro?',
    mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
     for i:=TBitBtn(seleccion).ComponentIndex-nroOBJ to high(funciones)-1 do
       begin
        funciones[i].funcion:=funciones[i+1].funcion;
        funciones[i].valor:=funciones[i+1].valor;
       end;
        finalize(funciones[high(funciones)]);
       SetLength(funciones,length(funciones)-1);
      Etiqueta.Text:='';
      TBitBtn(sender).destroy;
      carac:=false;
      Cfuncion.ItemIndex:=-1;
      valor.ItemIndex:=-1;
      Ancho.Text:='1';
      Alto.Text:='1';
      posicion.ItemIndex:=3;
      valor.Clear;
    end
    else
    begin
        TBitBtn(sender).top:=panel1.Height;
        TBitBtn(sender).left:=(TBitBtn(sender).left div 66)*66;
    end;
 end
    else
    begin
        TBitBtn(sender).top:=(TBitBtn(sender).top div 66)*66;
        TBitBtn(sender).left:=(TBitBtn(sender).left div 66)*66;
        if TBitBtn(sender).top+TBitBtn(sender).Height>frmConfigPantalla.Height then
                TBitBtn(sender).top:=((frmConfigPantalla.Height-TBitBtn(sender).Height)div 66)*66;
        if TBitBtn(sender).Left+TBitBtn(sender).Width>frmConfigPantalla.Width then
                TBitBtn(sender).Left:=((frmConfigPantalla.Width-TBitBtn(sender).Width)div 66)*66;
        if TBitBtn(sender).top<Panel1.Height then
                TBitBtn(sender).top:=Panel1.Height;
        if TBitBtn(sender).Left<0 then
                TBitBtn(sender).Left:=0;
          TBitBtn(sender).BringToFront;
    end;
  xori:=0;
  yori:=0;
end;

procedure TfrmConfigPantalla.Button1Click(Sender: TObject);
var
i:integer;
begin
boton:=TBitBtn.Create(frmConfigPantalla);
boton.parent:=frmConfigPantalla;
boton.OnMouseDown:=BitBtn2.OnMouseDown;
boton.OnMouseMove:=BitBtn2.OnMousemove;
boton.OnMouseUp:=BitBtn2.OnMouseUp;
//boton.Caption:=inttostr(boton.ComponentIndex);
boton.SetFocus;
boton.Width:=66;
boton.Height:=66;
boton.Top:=Nuevo.Top;
boton.Left:=Nuevo.Left;
carac:=true;
seleccion:=boton;
boton.Caption:='Nuevo';
SetLength(funciones,Length(funciones)+1 );
Cfuncion.ItemIndex:=-1;
valor.ItemIndex:=-1;
Etiqueta.Text:='Nuevo';
Ancho.Text:='1';
Alto.Text:='1';
posicion.ItemIndex:=3;
end;

procedure TfrmConfigPantalla.Timer1Timer(Sender: TObject);
begin
if carac then
//label1.Caption:=inttostr(TBitBtn(seleccion).ComponentIndex);
label1.Caption:=inttostr(frmConfigPantalla.componentcount);
//if ComponentCount>=32 then
//frmConfigPantalla.Components[31].Destroy;
end;

procedure TfrmConfigPantalla.UpDown1MouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
if not carac then
   begin
        showmessage('Seleccione algún botón');
        Ancho.Text:='1';
   end
else
    begin
        if strtoint(ancho.text)*66+TBitBtn(seleccion).left>frmConfigPantalla.Width then
        begin
                Ancho.Text:=inttostr(strtoint(Ancho.Text)-1);
                ShowMessage('Se Sale de los Bordes de la Pantalla');
        end;
        TBitBtn(seleccion).Width:=strtoint(ancho.text)*66;
    end;

end;

procedure TfrmConfigPantalla.UpDown2MouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
if not carac then
   begin
        showmessage('Seleccione algún botón');
        Alto.Text:='1';
   end
else
    begin
      if strtoint(alto.text)*66+TBitBtn(seleccion).top>frmConfigPantalla.Height then
        begin
                Alto.Text:=inttostr(strtoint(Alto.Text)-1);
                ShowMessage('Se Sale de los Bordes de la Pantalla');
        end;

        TBitBtn(seleccion).Height:=strtoint(alto.text)*66;
    end;

end;

procedure TfrmConfigPantalla.Button2Click(Sender: TObject);
begin
if carac then
begin
        FontDialog1.Execute;
        TBitBtn(seleccion).Font:=FontDialog1.Font;
end else
ShowMessage('Seleccione algún botón!!');
end;

procedure TfrmConfigPantalla.SalirClick(Sender: TObject);
begin
if accion='nuevo' then
FrmMConfigPantalla.pantalla.cancel;
Button3.OnClick(sender);
close;
end;

procedure TfrmConfigPantalla.BitBtn1Click(Sender: TObject);
begin
if carac then
begin
OpenPictureDialog1.Execute;
if OpenPictureDialog1.FileName<>'' then
        TBitBtn(seleccion).Glyph.LoadFromFile(OpenPictureDialog1.FileName);
end else
ShowMessage('Seleccione algún botón');
end;

procedure TfrmConfigPantalla.posicionChange(Sender: TObject);
begin
if carac then
begin
        if posicion.ItemIndex=0 then
                TBitBtn(seleccion).Layout:=blGlyphTop else
        if posicion.ItemIndex=1 then
                TBitBtn(seleccion).Layout:=blGlyphBottom else
        if posicion.ItemIndex=2 then
                TBitBtn(seleccion).Layout:=blGlyphLeft else
        if posicion.ItemIndex=3 then
                TBitBtn(seleccion).Layout:=blGlyphRight;
end
else
showmessage('Seleccione algún botón');
end;

procedure TfrmConfigPantalla.EtiquetaChange(Sender: TObject);
begin
if carac then
        TBitBtn(seleccion).Caption:=Etiqueta.Text
else
  begin
        if not cancelar then
          ShowMessage('Seleccione algún botón');
          Etiqueta.Text:='';
  end;
end;

procedure TfrmConfigPantalla.Button3Click(Sender: TObject);
var
i,j:integer;
begin
carac:=false;
j:=frmConfigPantalla.componentcount-1;
    for i:=NroObj to j do
    begin
        FrmConfigPantalla.Components[NroObj].free;
    end;
        // SetLength(funciones,0);
        if Length(funciones)>0 then
         finalize(funciones);
  cancelar:=true;
  carac:=false;
  Ancho.Text:='1';
  Etiqueta.Text:='';
  Alto.Text:='1';
  Ancho.Text:='1';
  Cfuncion.ItemIndex:=-1;
  valor.Clear;
end;

procedure TfrmConfigPantalla.valorExit(Sender: TObject);
begin
if carac and (Cfuncion.Text<>'') then
if valor.Text='' then
begin
  case funcionId_Funcion.Value of
  2,3,7,8,9,11,19,21,27,28,35,36: begin
                  showmessage('Debe seleccionar un valor para la función antes de salir') ;
                  llenavalor;
                  //valor.SetFocus;
                end;
  end;
end
  else
  begin
        funciones[TBitBtn(seleccion).ComponentIndex-nroOBJ].funcion:=funcionDescripcion.AsString;
        funciones[TBitBtn(seleccion).ComponentIndex-nroOBJ].valor:=valor.Text;
  end;


end;

procedure TfrmConfigPantalla.Button5Click(Sender: TObject);
var
i:integer;
begin
//ShowMessage();
if carac then
ShowMessage('boton'+inttostr(TBitBtn(seleccion).ComponentIndex));
//i:=0;
//while (i<=high(funciones)) do
//begin
//showmessage(funciones[i].funcion);
//i:=i+1;
//end;
//SetLength(funciones,Length(funciones)-1 );
end;

procedure TfrmConfigPantalla.CfuncionChange(Sender: TObject);
begin
if carac then
begin
        funcion.FindKey([cfuncion.text]);
        llenavalor;
        valor.SetFocus;
end
else
showmessage('Seleccione algún botón');
end;

procedure TfrmConfigPantalla.CfuncionExit(Sender: TObject);
begin
if (Cfuncion.Text<>'')  and carac then
  begin
        funcion.FindKey([Cfuncion.Text]);
        funciones[TBitBtn(seleccion).ComponentIndex-nroOBJ].funcion:=funcionDescripcion.AsString;
        funciones[TBitBtn(seleccion).ComponentIndex-nroOBJ].valor:=valor.Text;
  end;
end;

procedure TfrmConfigPantalla.Button4Click(Sender: TObject);
var
i:integer;
begin
    FrmMConfigPantalla.Dpantalla.Filter:='id_pantalla='+FrmMConfigPantalla.pantallaId_pantalla.AsString;
    FrmMConfigPantalla.Dpantalla.Filtered:=true;
    while Not FrmMConfigPantalla.Dpantalla.Eof do
    FrmMConfigPantalla.Dpantalla.delete;

    funcion.IndexFieldNames:='descripcion';
    for i:=NroObj to frmConfigPantalla.componentcount-1 do
    begin
        // guardar caracteristicas
        FrmMConfigPantalla.Dpantalla.Append;
        FrmMConfigPantalla.DpantallaId_pantalla.Value:=FrmMConfigPantalla.pantallaId_pantalla.Value;
        FrmMConfigPantalla.DpantallaEtiqueta.Value:=TBitBtn(frmConfigPantalla.Components[i]).Caption;
        FrmMConfigPantalla.DpantallaFila.Value:=((TBitBtn(frmConfigPantalla.Components[i]).Top-Panel1.Height) div 66)+1;
        FrmMConfigPantalla.DpantallaCol.Value:=(TBitBtn(frmConfigPantalla.Components[i]).Left div 66)+1;
        FrmMConfigPantalla.DpantallaAncho.Value:=(TBitBtn(frmConfigPantalla.Components[i]).Width div 66);
        FrmMConfigPantalla.DpantallaAlto.Value:=(TBitBtn(frmConfigPantalla.Components[i]).Height div 66);
        //GRABA VALOR DE FUNCION
        if funciones[i-Nroobj].funcion<>'' then
        begin
                funcion.FindKey([funciones[i-Nroobj].funcion]);
                FrmMConfigPantalla.DpantallaFuncion.Value:=funcionId_Funcion.Value;
                FrmMConfigPantalla.DpantallaValor.Value:=grabavalor(TBitBtn(frmConfigPantalla.Components[i]));
        end;
        FrmMConfigPantalla.DpantallaFontColor.Value:=vartostr(TBitBtn(frmConfigPantalla.Components[i]).Font.color);
        // grabo pant sig
        if funciones[i-Nroobj].pantsig<>'' then
        begin
                Query1.SQL.Clear;
                Query1.SQL.Add('select * from pantalla where descripcion='''+funciones[i-Nroobj].pantsig+'''');
                Query1.open;
                if not query1.eof then
                        FrmMConfigPantalla.DpantallaSigPantalla.Value:=query1.FieldByName('id_pantalla').value;
                end;
        FrmMConfigPantalla.DpantallaFontSize.Value:=TBitBtn(frmConfigPantalla.Components[i]).Font.Size;
        FrmMConfigPantalla.DpantallaFontName.Value:=vartostr(TBitBtn(frmConfigPantalla.Components[i]).Font.Name);
        FrmMConfigPantalla.DpantallaFontStyle.Value:=grabaStyle(TBitBtn(frmConfigPantalla.Components[i]));
        if TBitBtn(frmConfigPantalla.Components[i]).Glyph.Height<>0 then
           begin
                FrmMConfigPantalla.DpantallaBitmap.Assign(TBitBtn(frmConfigPantalla.Components[i]).Glyph);
                TBitBtn(frmConfigPantalla.Components[i]).Glyph.freeimage;
           end;
        FrmMConfigPantalla.DpantallaBitmapLayout.Value:=grabaLayout(TBitBtn(frmConfigPantalla.Components[i]));
        FrmMConfigPantalla.Dpantalla.Post;
    end;
  if accion='nuevo' then
    FrmMConfigPantalla.pantalla.Post;
  Button3.OnClick(sender);
  Close;
end;

procedure TfrmConfigPantalla.PantSigExit(Sender: TObject);
begin
if carac then
if PantSig.Text<>'' then
       funciones[TBitBtn(seleccion).ComponentIndex-nroOBJ].pantsig:=PantSig.Text
else
showmessage('Seleccione algún botón');
end;

end.
