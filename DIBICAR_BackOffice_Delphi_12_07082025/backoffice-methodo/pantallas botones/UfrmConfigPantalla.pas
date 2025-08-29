unit UfrmConfigPantalla;

interface
//PARA AGREGAR tSSfuncion SE DEBE ESPECIFICAR tSSfuncionES CARGAVALOR Y GRABAVALOR
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, ExtDlgs, Mask, DBCtrls, Db, shared, DmBD,
   jpeg,Variants, Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TfrmConfigPantalla = class(TForm)
    BitBtn2: TcxButton;
    Timer1: TTimer;
    Salir: TcxButton;
    Panel1: TPanel;
    Etiqueta: TEdit;
    posicion: TComboBox;
    Label3: TLabel;
    Label2: TLabel;
    Label1: TLabel;
    Ancho: TEdit;
    Alto: TEdit;
    BitBtn1: TcxButton;
    Button2: TcxButton;
    FontDialog1: TFontDialog;
    OpenPictureDialog1: TOpenPictureDialog;
    UpDown1: TUpDown;
    UpDown2: TUpDown;
    Label4: TLabel;
    GroupBox1: TGroupBox;
    Button3: TcxButton;
    Label5: TLabel;
    Label6: TLabel;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    Label7: TLabel;
    Label8: TLabel;
    valor: TComboBox;
    Borrar: TImage;
    Button4: TcxButton;
    Button5: TcxButton;
    Nuevo: TImage;
    PantSig: TComboBox;
    Label9: TLabel;
    Cfuncion: TComboBox;
    tSSfuncion: TADOTable;
    tSSfuncionID_FUNCION: TIntegerField;
    tSSfuncionID_CATEGORIA: TIntegerField;
    tSSfuncionnombre: TWideStringField;
    tSSfuncionDESCRIPCION: TWideStringField;
    cxButton1: TcxButton;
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
    procedure EtiquetaChange(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure valorExit(Sender: TObject);
    procedure Button5Click(Sender: TObject);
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
    procedure posicionChange(Sender: TObject);
    function Text2BD(S:String):String;
    procedure DBEdit1Exit(Sender: TObject);
    procedure DBEdit2Exit(Sender: TObject);
    procedure EtiquetaExit(Sender: TObject);
    procedure CfuncionChange(Sender: TObject);
    procedure CfuncionExit(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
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
tSSfunciones sin valor ---> nada....
tSSfunciones con valor ---> agregar en:
                                    - CargaValor.
                                    - GrabarValor.
                                    - Valor.onExit.
                                    - CtSSfuncion.onExit.
REVISAR.
###############################################################}

function Tfrmconfigpantalla.Text2BD(S:String):String;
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
      if ((((Ord(M)>=33) and (Ord(M)<=41) and (Ord(M)<>37)) or ((Ord(M)>=58) and (Ord(M)<=64))) or (((Ord(M)>=91) and (Ord(M)<=96)) or ((M='¿') or (M='¡'))) or
         (((Ord(M)>=123) and (Ord(M)<=163)) or ((Ord(M)>=166) and (Ord(M)<=208)))) or ((((Ord(M)>=210) and (Ord(M)<=240)) or ((Ord(M)>=242) and (Ord(M)<=254)))) then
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

procedure Tfrmconfigpantalla.llenavalor;
var
  s:String;
  PorcentCta:integer;
begin

       case tSSfuncionId_funcion.Value of
          2,28,36,41:  LlenarCombo(valor,'tipo_pago where factor<>5 and factor<>6','descripcion');
          3:  LlenarCombo(valor,'tipo_pago where factor=5 and factor<>6','descripcion');
          43:  LlenarCombo(valor,'tipo_pago where factor=5 and factor<>6 and valor1 is not null','descripcion');
          7,39:  LlenarCombo(valor,'tipo_docto','documento');
          8: LlenarCombo(valor,'familia Where clase=1 and activo=1','descripcion');

          42:  LlenarCombo(valor,'familia Where activo=1','descripcion');
          9:   LlenarCombo(valor,'pantalla','nombre');
          88: LlenarCombo(valor,'descuento_xmonto','descripcion');
          11: begin
                        valor.Clear;
                        valor.Items.Add('Mantener Sesión');
                        valor.Items.Add('Cerrar Sesión');
              end;
          19: LlenarCombo(valor,'tipo_docto','documento');
          21: LlenarCombo(valor,'tipo_pago where factor=4','descripcion');
          27: LlenarCombo(valor,'producto where activo=1','descripcion');
          35: LlenarCombo(valor,'tipo_pago where factor<>5 and factor<>6','descripcion');
          62:begin
               valor.Clear;
             end;
          67: begin
                  valor.Clear;
                  PorcentCta:=5;
                  while PorcentCta <=  100 do begin
                      valor.Items.Add(IntToStr(PorcentCta));

                      PorcentCta:=PorcentCta + 5;
                  end;
              end;
        else
          valor.Clear;
        end;
end;

function Tfrmconfigpantalla.grabavalor(boton:Tbitbtn):string;
var
valor:string;
begin
   valor:='';
   if (tSSfuncionId_funcion.Value=2) or (tSSfuncionId_funcion.Value=28) or (tSSfuncionId_funcion.Value=35) or (tSSfuncionId_funcion.Value=36) then
   begin
        ModuloBD.qSS_Query1.sql.Clear;
        ModuloBD.qSS_Query1.sql.Add('select id_tipopago from tipo_pago where descripcion='''+funciones[boton.ComponentIndex-nroOBJ].valor+'''');
        ModuloBD.qSS_query1.open;
        valor:=ModuloBD.qSS_query1.fieldbyname('id_tipopago').asstring;
   end;
   if (tSSfuncionId_funcion.Value=3) or (tSSfuncionId_funcion.Value=41) or (tSSfuncionId_funcion.Value=43) then
   begin
        ModuloBD.qSS_Query1.sql.Clear;
        ModuloBD.qSS_Query1.sql.Add('select id_tipopago from tipo_pago where descripcion='''+funciones[boton.ComponentIndex-nroOBJ].valor+'''');
        ModuloBD.qSS_query1.open;
        valor:=ModuloBD.qSS_query1.fieldbyname('id_tipopago').asstring;
   end;
   if (tSSfuncionId_funcion.Value=7) or (tSSfuncionId_funcion.Value=39) then
   begin
        ModuloBD.qSS_Query1.sql.Clear;
        ModuloBD.qSS_Query1.sql.Add('select id_tipodocto from tipo_docto where documento='''+funciones[boton.ComponentIndex-nroOBJ].valor+'''');
        ModuloBD.qSS_query1.open;
        valor:=ModuloBD.qSS_query1.fieldbyname('id_tipodocto').asstring;
   end;
   if (tSSfuncionId_funcion.Value=42) then
     begin
        ModuloBD.qSS_Query1.sql.Clear;
        ModuloBD.qSS_Query1.sql.Add('select id_familia from familia where activo=1 and descripcion='''+funciones[boton.ComponentIndex-nroOBJ].valor+'''');
        ModuloBD.qSS_query1.open;
        valor:=ModuloBD.qSS_query1.fieldbyname('id_familia').asstring;
     end;

   if (tSSfuncionId_funcion.Value=8)  then
   begin
        ModuloBD.qSS_Query1.sql.Clear;
        ModuloBD.qSS_Query1.sql.Add('select id_familia from familia where clase=1 and activo=1 and descripcion='''+funciones[boton.ComponentIndex-nroOBJ].valor+'''');
        ModuloBD.qSS_query1.open;
        valor:=ModuloBD.qSS_query1.fieldbyname('id_familia').asstring;
   end;
   if (tSSfuncionId_funcion.Value=9) then
   begin
        ModuloBD.qSS_Query1.sql.Clear;
        ModuloBD.qSS_Query1.sql.Add('select id_pantalla from pantalla where nombre='''+funciones[boton.ComponentIndex-nroOBJ].valor+'''');
        ModuloBD.qSS_query1.open;
        valor:=ModuloBD.qSS_query1.fieldbyname('id_pantalla').asstring;
   end;
   if (tSSfuncionId_funcion.Value=11) then
   begin
       if funciones[boton.ComponentIndex-nroOBJ].valor='Cerrar Sesión' then
          valor:='1'
       else
          valor:='0';
   end;
   if (tSSfuncionId_funcion.Value=19) then
   begin
        ModuloBD.qSS_Query1.sql.Clear;
        ModuloBD.qSS_Query1.sql.Add('select id_tipodocto from tipo_docto where documento='''+funciones[boton.ComponentIndex-nroOBJ].valor+'''');
        ModuloBD.qSS_query1.open;
        valor:=ModuloBD.qSS_query1.fieldbyname('id_tipodocto').asstring;
   end;
   if (tSSfuncionId_funcion.Value=21) then
   begin
        ModuloBD.qSS_Query1.sql.Clear;
        ModuloBD.qSS_Query1.sql.Add('select id_tipopago from tipo_pago where descripcion='''+funciones[boton.ComponentIndex-nroOBJ].valor+'''');
        ModuloBD.qSS_query1.open;
        valor:=ModuloBD.qSS_query1.fieldbyname('id_tipopago').asstring;
   end;
   if (tSSfuncionId_funcion.Value=27) then
   begin
        ModuloBD.qSS_Query1.sql.Clear;
        ModuloBD.qSS_Query1.sql.Add('select id_producto from producto where activo=1 and  descripcion='''+funciones[boton.ComponentIndex-nroOBJ].valor+'''');
        ModuloBD.qSS_query1.open;
        valor:=ModuloBD.qSS_query1.fieldbyname('id_producto').asstring;
   end;

  if (tSSfuncionId_funcion.Value=88) then
   begin
        ModuloBD.qSS_Query1.sql.Clear;
        ModuloBD.qSS_Query1.sql.Add('select monto from descuento_xmonto where descripcion='''+funciones[boton.ComponentIndex-nroOBJ].valor+'''');
        ModuloBD.qSS_query1.open;
        valor:=ModuloBD.qSS_query1.fieldbyname('monto').asstring;
   end;


   if tSSfuncionId_funcion.Value = 67 then begin
        valor:=funciones[boton.ComponentIndex-nroOBJ].valor;
   end;

   if tSSfuncionId_funcion.Value = 62 then begin
        valor:=funciones[boton.ComponentIndex-nroOBJ].valor;
   end;

   grabavalor:=valor;
end;

function Tfrmconfigpantalla.cargavalor():string;
var
valor:string;
begin
   valor:=FrmMConfigPantalla.tSSDpantallaValor.Value;
   if (valor<>'')then begin
   if (FrmMConfigPantalla.tSSDpantallafuncion.Value=2) or (FrmMConfigPantalla.tSSDpantallafuncion.Value=28) or (FrmMConfigPantalla.tSSDpantallafuncion.Value=35) or (FrmMConfigPantalla.tSSDpantallafuncion.Value=36) then
   begin
                ModuloBD.qSS_Query1.sql.Clear;
                ModuloBD.qSS_Query1.sql.Add('select descripcion from tipo_pago where id_tipopago='+FrmMConfigPantalla.tSSDpantallaValor.Value);
                ModuloBD.qSS_query1.open;
                valor:=ModuloBD.qSS_query1.fieldbyname('descripcion').asstring;
   end else
   if (FrmMConfigPantalla.tSSDpantallafuncion.Value=3) or (FrmMConfigPantalla.tSSDpantallafuncion.Value=41)
      or (FrmMConfigPantalla.tSSDpantallafuncion.Value=43) then
   begin
        if FrmMConfigPantalla.tSSDpantallaValor.Value<>'' then
        begin
                ModuloBD.qSS_Query1.sql.Clear;
                ModuloBD.qSS_Query1.sql.Add('select descripcion from tipo_pago where id_tipopago='+FrmMConfigPantalla.tSSDpantallaValor.Value);
                ModuloBD.qSS_query1.open;
                valor:=ModuloBD.qSS_query1.fieldbyname('descripcion').asstring;
        end;
   end else
   if (FrmMConfigPantalla.tSSDpantallafuncion.Value=7) or (FrmMConfigPantalla.tSSDpantallafuncion.Value=39) then
   begin
        ModuloBD.qSS_Query1.sql.Clear;
        ModuloBD.qSS_Query1.sql.Add('select documento from tipo_docto where id_tipodocto='+FrmMConfigPantalla.tSSDpantallaValor.Value);
        ModuloBD.qSS_query1.open;
        valor:=ModuloBD.qSS_query1.fieldbyname('documento').asstring;
   end else
   if (FrmMConfigPantalla.tSSDpantallafuncion.Value=8) then
   begin
        ModuloBD.qSS_Query1.sql.Clear;
        ModuloBD.qSS_Query1.sql.Add('select descripcion from familia where clase=1 and activo=1 and id_familia='+FrmMConfigPantalla.tSSDpantallaValor.Value);
        ModuloBD.qSS_query1.open;
        valor:=ModuloBD.qSS_query1.fieldbyname('descripcion').asstring;
   end else
   if (FrmMConfigPantalla.tSSDpantallafuncion.Value=9) then
   begin
        ModuloBD.qSS_Query1.sql.Clear;
        ModuloBD.qSS_Query1.sql.Add('select nombre from pantalla where id_pantalla='+FrmMConfigPantalla.tSSDpantallaValor.Value);
        ModuloBD.qSS_query1.open;
        valor:=ModuloBD.qSS_query1.fieldbyname('nombre').asstring;
   end else
   if (FrmMConfigPantalla.tSSDpantallafuncion.Value=11) then
   begin
       if FrmMConfigPantalla.tSSDpantallaValor.Value='1' then
        valor:='Cerrar Sesión' else
        valor:='Mantener Sesión';
   end else
   if (FrmMConfigPantalla.tSSDpantallafuncion.Value=19) then
   begin
        ModuloBD.qSS_Query1.sql.Clear;
        ModuloBD.qSS_Query1.sql.Add('select documento from tipo_docto where id_tipodocto='+FrmMConfigPantalla.tSSDpantallaValor.Value);
        ModuloBD.qSS_query1.open;
        valor:=ModuloBD.qSS_query1.fieldbyname('documento').asstring;
   end;
   if (FrmMConfigPantalla.tSSDpantallafuncion.Value=21) then
   begin
        if FrmMConfigPantalla.tSSDpantallaValor.Value<>'' then
        begin
                ModuloBD.qSS_Query1.sql.Clear;
                ModuloBD.qSS_Query1.sql.Add('select descripcion from tipo_pago where id_tipopago='+FrmMConfigPantalla.tSSDpantallaValor.Value);
                ModuloBD.qSS_query1.open;
                valor:=ModuloBD.qSS_query1.fieldbyname('descripcion').asstring;
        end;
   end;
   if (FrmMConfigPantalla.tSSDpantallafuncion.Value=27) then
   begin
        ModuloBD.qSS_Query1.sql.Clear;
        ModuloBD.qSS_Query1.sql.Add('select descripcion from producto where id_producto='+FrmMConfigPantalla.tSSDpantallaValor.Value);
        ModuloBD.qSS_query1.open;
        valor:=ModuloBD.qSS_query1.fieldbyname('descripcion').asstring;
   end;
   if (FrmMConfigPantalla.tSSDpantallafuncion.Value=42) then
   begin
        ModuloBD.qSS_Query1.sql.Clear;
        ModuloBD.qSS_Query1.sql.Add('select descripcion from Familia where id_familia='+FrmMConfigPantalla.tSSDpantallaValor.Value);
        ModuloBD.qSS_query1.SQL.Text;
        ModuloBD.qSS_query1.open;
        valor:=ModuloBD.qSS_query1.fieldbyname('descripcion').asstring;
   end;

  if (FrmMConfigPantalla.tSSDpantallafuncion.Value=88) then
   begin
        ModuloBD.qSS_Query1.sql.Clear;
        ModuloBD.qSS_Query1.sql.Add('select descripcion from Descuento_xmonto where monto='+FrmMConfigPantalla.tSSDpantallaValor.Value);
        ModuloBD.qSS_query1.SQL.Text;
        ModuloBD.qSS_query1.open;
        valor:=ModuloBD.qSS_query1.fieldbyname('descripcion').asstring;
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
   FrmMConfigPantalla.tSSDpantalla.Filter:='id_pantalla='+FrmMConfigPantalla.qSS_PantallaId_pantalla.AsString;
   FrmMConfigPantalla.tSSDpantalla.Filtered:=true;
   FrmMConfigPantalla.tSSDpantalla.close;
   FrmMConfigPantalla.tSSDpantalla.open;
   FrmMConfigPantalla.tSSDpantalla.First;
   tSSfuncion.IndexFieldNames:='id_funcion';
   carac:=false;
   i:=0;
   while not FrmMConfigPantalla.tSSDpantalla.Eof do
   begin
        boton:=TBitBtn.Create(frmConfigPantalla);
        boton.parent:=frmConfigPantalla;
        boton.OnMouseDown:=BitBtn2.OnMouseDown;
        boton.OnMouseMove:=BitBtn2.OnMousemove;
        boton.OnMouseUp:=BitBtn2.OnMouseUp;
        boton.Width:=66*FrmMConfigPantalla.tSSDpantallaAncho.Value;
        boton.Height:=66*FrmMConfigPantalla.tSSDpantallaAlto.Value;
        boton.Top:=Panel1.Height+66*FrmMConfigPantalla.tSSDpantallaFila.Value-66;
        boton.left:=66*FrmMConfigPantalla.tSSDpantallaCol.Value-66;
        boton.Caption:=FrmMConfigPantalla.tSSDpantallaEtiqueta.Value;
        SetLength(funciones,Length(funciones)+1 );
        if not FrmMConfigPantalla.tSSDpantallafuncion.IsNull then
           begin
                tSSfuncion.Locate('id_funcion',FrmMConfigPantalla.tSSDpantallafuncion.value,[loPartialKey]);
                funciones[i].funcion:=tSSfuncionDescripcion.AsString;
                funciones[i].valor:=cargavalor();
           end;
        // cargo pant sig
        if FrmMConfigPantalla.tSSDpantallaSigPantalla.AsString<>'' then
        begin
                ModuloBD.qSS_Query1.SQL.Clear;
                ModuloBD.qSS_Query1.SQL.Add('select * from pantalla where id_pantalla='+FrmMConfigPantalla.tSSDpantallaSigPantalla.AsString);
                ModuloBD.qSS_Query1.open;
                if not ModuloBD.qSS_query1.eof then
                        funciones[i].pantsig:=ModuloBD.qSS_query1.FieldByName('descripcion').asstring;
        end;
        // font color
        if FrmMConfigPantalla.tSSDpantallaFontColor.Value<>'' then
              boton.Font.Color :=Ord(Lo(FrmMConfigPantalla.tSSDpantallaFontColor.AsInteger))+ Ord(Lo(FrmMConfigPantalla.tSSDpantallaFontColor.AsInteger shr 8)) shl 8
              + Ord(Lo(FrmMConfigPantalla.tSSDpantallaFontColor.AsInteger shr 16)) shl 16
              + Ord(Lo(FrmMConfigPantalla.tSSDpantallaFontColor.AsInteger shr 24)) shl 24
                ;
        boton.Font.Size:=FrmMConfigPantalla.tSSDpantallaFontSize.Value;
        boton.Font.Name:=FrmMConfigPantalla.tSSDpantallaFontName.Value;
        CargaStyle(boton,FrmMConfigPantalla.tSSDpantallaFontStyle.Value);
        CargaLayout(boton,FrmMConfigPantalla.tSSDpantallaBitmapLayout.Value);
        if not FrmMConfigPantalla.tSSDpantallaBitmap.IsNull then
           begin
                puente:=TBitmap.Create;
                try
                puente.Assign((FrmMConfigPantalla.tSSDpantallaBitmap as TBlobfield));
                boton.Glyph:=puente;
                puente.free;
                except
                end;
           end;
        FrmMConfigPantalla.tSsDpantalla.Next;
        i:=i+1;
   end;
   tSSfuncion.IndexFieldNames:='descripcion';
end;

procedure Tfrmconfigpantalla.LlenarCombo(Combo:TComboBox;table,campo:string);
var
  s:string;
begin
 Combo.Clear;
 with ModuloBD.qSS_query1 do
 begin
   s:='select * from '+table + ' order by ' + campo;
   sql.clear;
   sql.add(s);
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
        posicion.ItemIndex:=2 else
     if TBitBtn(sender).Layout=blGlyphright then
        posicion.ItemIndex:=3 else
     if TBitBtn(sender).Layout=blGlyphTOP then
        posicion.ItemIndex:=0 else
     if TBitBtn(sender).Layout=blGlyphbottom then
        posicion.ItemIndex:=1 else
        posicion.ItemIndex:=-1;
     Etiqueta.Text:=TBitBtn(seleccion).Caption;

if funciones[TBitBtn(seleccion).ComponentIndex-nroOBJ].pantsig<>'' then
       PantSig.ItemIndex:=PantSig.Items.IndexOf(funciones[TBitBtn(seleccion).ComponentIndex-nroOBJ].pantsig)
else
        PantSig.ItemIndex:=-1;

if funciones[TBitBtn(seleccion).ComponentIndex-nroOBJ].funcion<>'' then
begin
        tSSfuncion.Locate('descripcion',funciones[TBitBtn(seleccion).ComponentIndex-nroOBJ].funcion,[loPartialKey]);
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

if accion='cargar' then Begin
  CargarBotones;
end;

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
ModuloBD.qSS_pantalla.cancel;
Button3.OnClick(sender);
close;
end;

procedure TfrmConfigPantalla.BitBtn1Click(Sender: TObject);
begin

   if carac then begin

      OpenPictureDialog1.Execute;

      if   OpenPictureDialog1.FileName<>''
      then TBitBtn(seleccion).Glyph.LoadFromFile(OpenPictureDialog1.FileName);

   end
   else ShowMessage('Seleccione algún botón');

end;

procedure TfrmConfigPantalla.EtiquetaChange(Sender: TObject);
begin

   if   carac
   then TBitBtn(seleccion).Caption:=Etiqueta.Text
   else begin

      if   not cancelar
      then ShowMessage('Seleccione algún botón');

      Etiqueta.Text:='';

   end;

end;

procedure TfrmConfigPantalla.Button3Click(Sender: TObject);
var
i,j:integer;
begin

   carac:=false;

   j:=frmConfigPantalla.componentcount-1;

   for i:=NroObj to j do begin

      FrmConfigPantalla.Components[NroObj].free;

   end;

   if   Length(funciones)>0
   then finalize(funciones);

   cancelar           := true;
   carac              := false;
   Ancho.Text         := '1';
   Etiqueta.Text      := '';
   Alto.Text          := '1';
   Ancho.Text         := '1';
   Cfuncion.ItemIndex := -1;

   valor.Clear;

end;

procedure TfrmConfigPantalla.valorExit(Sender: TObject);
var
   s:String;
begin

   if carac and (Cfuncion.Text<>'') then

   if valor.Text='' then begin

      case tSSfuncionId_funcion.Value of

         2,3,7,8,9,11,19,21,27,28,35,36,39: begin

            showmessage('Debe seleccionar un valor para la función antes de salir') ;

            llenavalor;

         end;

      end;

   end
   else begin

      funciones[TBitBtn(seleccion).ComponentIndex-nroOBJ].funcion:=tSSfuncionDescripcion.AsString;
      funciones[TBitBtn(seleccion).ComponentIndex-nroOBJ].valor:=valor.Text;

   end;


end;

procedure TfrmConfigPantalla.Button5Click(Sender: TObject);
var
  i:integer;
begin

   if   carac
   then ShowMessage('boton'+inttostr(TBitBtn(seleccion).ComponentIndex));

end;

procedure TfrmConfigPantalla.CfuncionChange(Sender: TObject);
begin

   if carac then begin

      tSSfuncion.Locate('descripcion',cfuncion.Text,[loPartialKey]);
      llenavalor;
      valor.SetFocus;

   end
   else showmessage('Seleccione algún botón');

   if   cfuncion.text='Cambia productos del formato menu especial (menu chino)'
   then valor.clear;

end;


procedure TfrmConfigPantalla.CfuncionExit(Sender: TObject);
begin

   if (Cfuncion.Text<>'')  and carac then begin

      funciones[TBitBtn(seleccion).ComponentIndex-nroOBJ].funcion:=tSSfuncionDescripcion.AsString;
      funciones[TBitBtn(seleccion).ComponentIndex-nroOBJ].valor:=valor.Text;

   end;

end;


procedure TfrmConfigPantalla.cxButton1Click(Sender: TObject);
begin

   if carac then begin

      TBitBtn(seleccion).Glyph.Assign(nil);

   end
   else ShowMessage('Seleccione algún botón');

end;

procedure TfrmConfigPantalla.Button4Click(Sender: TObject);
var
   i:integer;
   id_nuevo:string;
   s:String;
begin

   if DBEdit1.Text='' then begin

      ShowMessage('El nombre de la pantalla no puede ir vacio');
      DBEdit1.SetFocus;
      Exit;

   end;


   s:='update detalle_pantalla set valor='''' where funcion=62';

   ModuloBD.qSS_Query1.SQL.Clear;
   ModuloBD.qSS_Query1.SQL.Add(s);
   ModuloBD.qSS_Query1.ExecSQL;

   if accion='nuevo' then begin

      ModuloBD.qSS_Query1.sql.Clear;
      ModuloBD.qSS_Query1.sql.Add('select max(id_pantalla) as maximo from pantalla');
      ModuloBD.qSS_Query1.open;

      if   ModuloBD.qSS_Query1.eof
      then id_nuevo:='1'
      else id_nuevo:=IntToStr(ModuloBD.qSS_Query1.fieldbyname('maximo').asinteger+1);

      ModuloBD.qSS_Query1.close;

      FrmMConfigPantalla.tSSpantalla_2Id_pantalla.asstring:=id_nuevo;

      PQueryADO(ModuloBD.qSS,'DELETE FROM detalle_pantalla WHERE id_pantalla='''+id_nuevo+'''','e','pantalla');

   end
   else begin

      FrmMConfigPantalla.tSSDpantalla.Filter:='id_pantalla='+FrmMConfigPantalla.qSS_PantallaId_pantalla.AsString;
      PQueryADO(ModuloBD.qSS,'DELETE FROM detalle_pantalla WHERE id_pantalla='''+FrmMConfigPantalla.qSS_PantallaId_pantalla.AsString+'''','e','salvando pantalla');

   end;

   FrmMConfigPantalla.tSSDpantalla.close;
   FrmMConfigPantalla.tSSDpantalla.open;

   tSSfuncion.IndexFieldNames:='descripcion';

   for i:=NroObj to frmConfigPantalla.componentcount-1 do begin

      FrmMConfigPantalla.tSSDpantalla.Append;

      if   accion='nuevo'
      then FrmMConfigPantalla.tSSDpantallaId_pantalla.asstring:=id_nuevo
      else FrmMConfigPantalla.tSSDpantallaId_pantalla.asstring:=FrmMConfigPantalla.qSS_PantallaId_pantalla.AsString;

      FrmMConfigPantalla.tSSDpantallaEtiqueta.Value:=TBitBtn(frmConfigPantalla.Components[i]).Caption;
      FrmMConfigPantalla.tSSDpantallaFila.Value:=((TBitBtn(frmConfigPantalla.Components[i]).Top-Panel1.Height) div 66)+1;
      FrmMConfigPantalla.tSSDpantallaCol.Value:=(TBitBtn(frmConfigPantalla.Components[i]).Left div 66)+1;
      FrmMConfigPantalla.tSSDpantallaAncho.Value:=(TBitBtn(frmConfigPantalla.Components[i]).Width div 66);
      FrmMConfigPantalla.tSSDpantallaAlto.Value:=(TBitBtn(frmConfigPantalla.Components[i]).Height div 66);

      //GRABA VALOR DE tSSfuncion
      if funciones[i-Nroobj].funcion<>'' then begin

         tSSfuncion.Locate('descripcion',funciones[i-Nroobj].funcion,[loPartialKey]);
         FrmMConfigPantalla.tSSDpantallafuncion.Value:=tSSfuncionId_funcion.Value;
         FrmMConfigPantalla.tSSDpantallaValor.Value:=grabavalor(TBitBtn(frmConfigPantalla.Components[i]));

      end;

      FrmMConfigPantalla.tSSDpantallaFontColor.Value:=vartostr(TBitBtn(frmConfigPantalla.Components[i]).Font.color);

      // grabo pant sig
      if funciones[i-Nroobj].pantsig<>'' then begin

         ModuloBD.qSS_Query1.SQL.Clear;
         ModuloBD.qSS_Query1.SQL.Add('select * from pantalla where descripcion='''+funciones[i-Nroobj].pantsig+'''');
         ModuloBD.qSS_Query1.open;

         if   not ModuloBD.qSS_query1.eof
         then FrmMConfigPantalla.tSSDpantallaSigPantalla.Value:=ModuloBD.qSS_query1.FieldByName('id_pantalla').value;

      end;

      FrmMConfigPantalla.tSSDpantallaFontSize.Value:=TBitBtn(frmConfigPantalla.Components[i]).Font.Size;
      FrmMConfigPantalla.tSSDpantallaFontName.Value:=vartostr(TBitBtn(frmConfigPantalla.Components[i]).Font.Name);
      FrmMConfigPantalla.tSSDpantallaFontStyle.Value:=grabaStyle(TBitBtn(frmConfigPantalla.Components[i]));

      if TBitBtn(frmConfigPantalla.Components[i]).Glyph.Height<>0 then begin

         FrmMConfigPantalla.tSSDpantallaBitmap.Assign(TBitBtn(frmConfigPantalla.Components[i]).Glyph);
         TBitBtn(frmConfigPantalla.Components[i]).Glyph.freeimage;

      end;

      FrmMConfigPantalla.tSSDpantallaBitmapLayout.Value:=grabaLayout(TBitBtn(frmConfigPantalla.Components[i]));
      FrmMConfigPantalla.tSSDpantalla.Post;

   end;

   FrmMConfigPantalla.tSSpantalla_2.Post;

   Button3.OnClick(sender);

   FrmMConfigPantalla.qSS_pantalla.close;
   FrmMConfigPantalla.qSS_pantalla.open;

   Close;

end;

procedure TfrmConfigPantalla.PantSigExit(Sender: TObject);
begin

   if carac then

   if   PantSig.Text<>''
   then funciones[TBitBtn(seleccion).ComponentIndex-nroOBJ].pantsig:=PantSig.Text
   else showmessage('Seleccione algún botón');

end;

procedure TfrmConfigPantalla.posicionChange(Sender: TObject);
begin

   if carac then begin

      if   posicion.ItemIndex=0
      then TBitBtn(seleccion).Layout:=blGlyphTop else

      if   posicion.ItemIndex=1
      then TBitBtn(seleccion).Layout:=blGlyphBottom else

      if   posicion.ItemIndex=2
      then TBitBtn(seleccion).Layout:=blGlyphLeft else

      if   posicion.ItemIndex=3
      then TBitBtn(seleccion).Layout:=blGlyphRight;

   end
   else showmessage('Seleccione algún botón');

end;

procedure TfrmConfigPantalla.DBEdit1Exit(Sender: TObject);
begin
   dbedit1.Text:=trim(text2bd(dbedit1.Text));
end;

procedure TfrmConfigPantalla.DBEdit2Exit(Sender: TObject);
begin
   dbedit2.Text:=trim(text2bd(dbedit2.Text));
end;

procedure TfrmConfigPantalla.EtiquetaExit(Sender: TObject);
begin
   etiqueta.Text:=trim(text2bd(etiqueta.Text));
end;

end.
