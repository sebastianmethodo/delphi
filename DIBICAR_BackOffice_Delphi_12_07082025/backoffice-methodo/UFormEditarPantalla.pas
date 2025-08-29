unit UFormEditarPantalla;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Menus, Buttons, StdCtrls, ExtCtrls,Variants;

type
  TFormEditarPantalla = class(TForm)
    marca: TEdit;
    Button01: TBitBtn;
    Button02: TBitBtn;
    Button04: TBitBtn;
    Button03: TBitBtn;
    Button05: TBitBtn;
    Button06: TBitBtn;
    Button07: TBitBtn;
    Button08: TBitBtn;
    Button09: TBitBtn;
    Button10: TBitBtn;
    Button11: TBitBtn;
    Button12: TBitBtn;
    Button13: TBitBtn;
    Button14: TBitBtn;
    Button16: TBitBtn;
    Button15: TBitBtn;
    Button17: TBitBtn;
    Button18: TBitBtn;
    Button19: TBitBtn;
    Button20: TBitBtn;
    Button21: TBitBtn;
    Button22: TBitBtn;
    Button23: TBitBtn;
    Button24: TBitBtn;
    Button25: TBitBtn;
    Button26: TBitBtn;
    Button28: TBitBtn;
    Button27: TBitBtn;
    Button29: TBitBtn;
    Button30: TBitBtn;
    Button31: TBitBtn;
    Button32: TBitBtn;
    Button33: TBitBtn;
    Button34: TBitBtn;
    Button35: TBitBtn;
    Button36: TBitBtn;
    Button37: TBitBtn;
    Button38: TBitBtn;
    Button40: TBitBtn;
    Button39: TBitBtn;
    Button41: TBitBtn;
    Button42: TBitBtn;
    Button43: TBitBtn;
    Button44: TBitBtn;
    Button45: TBitBtn;
    Button46: TBitBtn;
    Button47: TBitBtn;
    Button48: TBitBtn;
    Button49: TBitBtn;
    Button50: TBitBtn;
    Button52: TBitBtn;
    Button51: TBitBtn;
    Button53: TBitBtn;
    Button54: TBitBtn;
    Button55: TBitBtn;
    Button56: TBitBtn;
    Button57: TBitBtn;
    Button58: TBitBtn;
    Button59: TBitBtn;
    Button60: TBitBtn;
    Button61: TBitBtn;
    Button62: TBitBtn;
    Button64: TBitBtn;
    Button63: TBitBtn;
    Button65: TBitBtn;
    Button66: TBitBtn;
    Button67: TBitBtn;
    Button68: TBitBtn;
    Button69: TBitBtn;
    Button70: TBitBtn;
    Button71: TBitBtn;
    Button72: TBitBtn;
    Limpia: TPopupMenu;
    Limpiar1: TMenuItem;
    Pantalla: TQuery;
    QGuarda: TQuery;
    Pantalla1: TQuery;
    PantallaId_pantalla: TIntegerField;
    PantallaNombre: TStringField;
    PantallaEtiqueta: TStringField;
    PantallaFila: TIntegerField;
    PantallaCol: TIntegerField;
    PantallaAncho: TIntegerField;
    PantallaAlto: TIntegerField;
    PantallaFuncion: TIntegerField;
    PantallaFontColor: TStringField;
    PantallaFontSize: TIntegerField;
    PantallaFontName: TStringField;
    PantallaFontStyle: TStringField;
    PantallaBitmapLayout: TStringField;
    Limpio: TBitBtn;
    Id_pan: TEdit;
    QGuarda1: TQuery;
    QGuarda1Id_pantalla: TIntegerField;
    QGuarda1Nombre: TStringField;
    QGuarda1Etiqueta: TStringField;
    QGuarda1Fila: TIntegerField;
    QGuarda1Col: TIntegerField;
    QGuarda1Ancho: TIntegerField;
    QGuarda1Alto: TIntegerField;
    QGuarda1Funcion: TIntegerField;
    QGuarda1FontColor: TStringField;
    QGuarda1FontSize: TIntegerField;
    QGuarda1FontName: TStringField;
    QGuarda1FontStyle: TStringField;
    QGuarda1BitmapLayout: TStringField;
    Hereda: TEdit;
    Qguarda2: TQuery;
    Qguarda2Id_pantalla: TIntegerField;
    Qguarda2Nombre: TStringField;
    Qguarda2Descripcion: TStringField;
    QFuncion: TQuery;
    QFuncionId_Funcion: TIntegerField;
    QFuncionId_Categoria: TIntegerField;
    QFuncionNombre: TStringField;
    QFuncionDescripcion: TStringField;
    PantallaBitmapFile: TStringField;
    QGuarda1BitmapFile: TStringField;
    Panel1: TPanel;
    Descripcion: TEdit;
    Label2: TLabel;
    Nombre: TEdit;
    Label1: TLabel;
    PantallaValor: TStringField;
    QGuarda1Valor: TStringField;
    Aceptar: TButton;
    Cancelar: TButton;
    Cancelar1: TMenuItem;
    Button2: TButton;
    detalle: TTable;
    detalleId_pantalla: TIntegerField;
    detalleNombre: TStringField;
    detalleEtiqueta: TStringField;
    detalleFila: TIntegerField;
    detalleCol: TIntegerField;
    detalleAncho: TIntegerField;
    detalleAlto: TIntegerField;
    detalleFuncion: TIntegerField;
    detalleValor: TStringField;
    detalleFontColor: TStringField;
    detalleFontSize: TIntegerField;
    detalleFontName: TStringField;
    detalleFontStyle: TStringField;
    detalleBitmapFile: TStringField;
    detalleBitmapLayout: TStringField;
    detalleBitmap: TGraphicField;
    PantallaBitmap: TGraphicField;
    procedure FormActivate(Sender: TObject);
    procedure Button01Click(Sender: TObject);
    procedure AceptarClick(Sender: TObject);
    procedure CancelarClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure BtnFormat;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormEditarPantalla: TFormEditarPantalla;
  boton:array[0..72] of TBitBtn;
  Dest:array[0..9] of Char;
  estilo,posicion:string;
implementation

uses UFormMConfigPantalla, UFormParametrosEditarPantalla, DmBD;

{$R *.DFM}




procedure TFormEditarPantalla.FormActivate(Sender: TObject);
var i,j:integer;
Dest:array[0..9] of Char;
coma:string;
puente:Tbitmap;
begin
boton[1]:=button01;
boton[1].parent:=FormEditarPantalla;
boton[2]:=button02;
boton[2].parent:=FormEditarPantalla;
boton[3]:=button03;
boton[3].parent:=FormEditarPantalla;
boton[4]:=button04;
boton[4].parent:=FormEditarPantalla;
boton[5]:=button05;
boton[5].parent:=FormEditarPantalla;
boton[6]:=button06;
boton[6].parent:=FormEditarPantalla;
boton[7]:=button07;
boton[7].parent:=FormEditarPantalla;
boton[8]:=button08;
boton[8].parent:=FormEditarPantalla;
boton[9]:=button09;
boton[9].parent:=FormEditarPantalla;
boton[10]:=button10;
boton[10].parent:=FormEditarPantalla;
boton[11]:=button11;
boton[11].parent:=FormEditarPantalla;
boton[12]:=button12;
boton[12].parent:=FormEditarPantalla;
boton[13]:=button13;
boton[13].parent:=FormEditarPantalla;
boton[14]:=button14;
boton[14].parent:=FormEditarPantalla;
boton[15]:=button15;
boton[15].parent:=FormEditarPantalla;
boton[16]:=button16;
boton[16].parent:=FormEditarPantalla;
boton[17]:=button17;
boton[17].parent:=FormEditarPantalla;
boton[18]:=button18;
boton[18].parent:=FormEditarPantalla;
boton[19]:=button19;
boton[19].parent:=FormEditarPantalla;
boton[20]:=button20;
boton[20].parent:=FormEditarPantalla;
boton[21]:=button21;
boton[21].parent:=FormEditarPantalla;
boton[22]:=button22;
boton[22].parent:=FormEditarPantalla;
boton[23]:=button23;
boton[23].parent:=FormEditarPantalla;
boton[24]:=button24;
boton[24].parent:=FormEditarPantalla;
boton[25]:=button25;
boton[25].parent:=FormEditarPantalla;
boton[26]:=button26;
boton[26].parent:=FormEditarPantalla;
boton[27]:=button27;
boton[27].parent:=FormEditarPantalla;
boton[28]:=button28;
boton[28].parent:=FormEditarPantalla;
boton[29]:=button29;
boton[29].parent:=FormEditarPantalla;
boton[30]:=button30;
boton[30].parent:=FormEditarPantalla;
boton[31]:=button31;
boton[31].parent:=FormEditarPantalla;
boton[32]:=button32;
boton[32].parent:=FormEditarPantalla;
boton[33]:=button33;
boton[33].parent:=FormEditarPantalla;
boton[34]:=button34;
boton[34].parent:=FormEditarPantalla;
boton[35]:=button35;
boton[35].parent:=FormEditarPantalla;
boton[36]:=button36;
boton[36].parent:=FormEditarPantalla;
boton[37]:=button37;
boton[37].parent:=FormEditarPantalla;
boton[38]:=button38;
boton[38].parent:=FormEditarPantalla;
boton[39]:=button39;
boton[39].parent:=FormEditarPantalla;
boton[40]:=button40;
boton[40].parent:=FormEditarPantalla;
boton[41]:=button41;
boton[41].parent:=FormEditarPantalla;
boton[42]:=button42;
boton[42].parent:=FormEditarPantalla;
boton[43]:=button43;
boton[43].parent:=FormEditarPantalla;
boton[44]:=button44;
boton[44].parent:=FormEditarPantalla;
boton[45]:=button45;
boton[45].parent:=FormEditarPantalla;
boton[46]:=button46;
boton[46].parent:=FormEditarPantalla;
boton[47]:=button47;
boton[47].parent:=FormEditarPantalla;
boton[48]:=button48;
boton[48].parent:=FormEditarPantalla;
boton[49]:=button49;
boton[49].parent:=FormEditarPantalla;
boton[50]:=button50;
boton[50].parent:=FormEditarPantalla;
boton[51]:=button51;
boton[51].parent:=FormEditarPantalla;
boton[52]:=button52;
boton[52].parent:=FormEditarPantalla;
boton[53]:=button53;
boton[53].parent:=FormEditarPantalla;
boton[54]:=button54;
boton[54].parent:=FormEditarPantalla;
boton[55]:=button55;
boton[55].parent:=FormEditarPantalla;
boton[56]:=button56;
boton[56].parent:=FormEditarPantalla;
boton[57]:=button57;
boton[57].parent:=FormEditarPantalla;
boton[58]:=button58;
boton[58].parent:=FormEditarPantalla;
boton[59]:=button59;
boton[59].parent:=FormEditarPantalla;
boton[60]:=button60;
boton[60].parent:=FormEditarPantalla;
boton[61]:=button61;
boton[61].parent:=FormEditarPantalla;
boton[62]:=button62;
boton[62].parent:=FormEditarPantalla;
boton[63]:=button63;
boton[63].parent:=FormEditarPantalla;
boton[64]:=button64;
boton[64].parent:=FormEditarPantalla;
boton[65]:=button65;
boton[65].parent:=FormEditarPantalla;
boton[66]:=button66;
boton[66].parent:=FormEditarPantalla;
boton[67]:=button67;
boton[67].parent:=FormEditarPantalla;
boton[68]:=button68;
boton[68].parent:=FormEditarPantalla;
boton[69]:=button69;
boton[69].parent:=FormEditarPantalla;
boton[70]:=button70;
boton[70].parent:=FormEditarPantalla;
boton[71]:=button71;
boton[71].parent:=FormEditarPantalla;
boton[72]:=button72;
boton[72].parent:=FormEditarPantalla;
for i:=1 to 72 do
begin
   boton[i].Width:=66;
   boton[i].Height:=66;
   boton[i].Caption:=inttostr(i);
   boton[i].Glyph:=Limpio.Glyph;
   boton[i].Font:=Limpio.font;
   boton[i].Font.Style:=[fsUnderline];
end;
if Hereda.Text='1' then
begin
     Nombre.text:=FormMConfigPantalla.Qpantallanombre.AsString;
     Nombre.Enabled:=false;
     Descripcion.Text:=FormMConfigPantalla.Qpantalladescripcion.AsString;
     Descripcion.Enabled:=false;
end;
Id_pan.text:=FormMConfigPantalla.Qpantallaid_pantalla.AsString;
if Hereda.Text='2' then
 begin
 j:=1;
 while 1=1 do
 begin

     coma:=char(39);
     QGuarda.sql.Clear;
     QGuarda.sql.Add('Select * from Pantalla where Nombre = '
     + coma + FormMConfigPantalla.Qpantallanombre.AsString + inttostr(j) + coma );
     QGuarda.open;
     If (QGuarda.RecordCount > 0) then
     begin
          j:=j+1;
     end
     else
     begin
          Nombre.Text:=FormMConfigPantalla.Qpantallanombre.AsString + inttostr(j);
          Descripcion.Text:=FormMConfigPantalla.Qpantalladescripcion.AsString;
          Nombre.Enabled:=true;
          Descripcion.Enabled:=true;
          QGuarda2.sql.Clear;
          QGuarda2.sql.Add('Select * from Pantalla');
          QGuarda2.open;
          QGuarda2.Last;
          Id_pan.Text:=inttostr(QGuarda2Id_pantalla.asinteger + 1);

          QGuarda.sql.Clear;
          QGuarda.sql.Add('insert into Pantalla(id_pantalla,Nombre,Descripcion)'
          + 'values('+ Id_pan.Text + ','+ coma + Nombre.Text + coma + ','
          + coma + Descripcion.Text + coma +')');
          QGuarda.ExecSQL;
          break;
     end;
 end;
end;



Pantalla.sql.Clear;
Pantalla.sql.Add('Select * from detalle_Pantalla where id_pantalla='
+ FormMConfigPantalla.Qpantallaid_pantalla.AsString);
Pantalla.open;
detalle.Filter:='id_pantalla='+FormMConfigPantalla.Qpantallaid_pantalla.AsString;
detalle.Filtered:=true;
Pantalla.First;
for i:= 1 to Pantalla.RecordCount do
begin
   StrLCopy(Dest, Pchar(PantallaNombre.asstring) , length(PantallaNombre.AsString)+1);
   boton[(PantallaFila.AsInteger-1)*12 + PantallaCol.AsInteger].Font.Style:=[];
   boton[(PantallaFila.AsInteger-1)*12 + PantallaCol.AsInteger].Font.Size:=PantallaFontSize.AsInteger;
   boton[(PantallaFila.AsInteger-1)*12 + PantallaCol.AsInteger].BringToFront;
   boton[(PantallaFila.AsInteger-1)*12 + PantallaCol.AsInteger].Caption:=PantallaEtiqueta.AsString;
   boton[(PantallaFila.AsInteger-1)*12 + PantallaCol.AsInteger].Width:=66*PantallaAncho.AsInteger;
   boton[(PantallaFila.AsInteger-1)*12 + PantallaCol.AsInteger].Height:=66*PantallaAlto.AsInteger;
   if not pantallaBitmap.IsNull then
   begin
   puente:=tbitmap.Create;
   puente.Assign(pantallabitmap);
   boton[(PantallaFila.AsInteger-1)*12 + PantallaCol.AsInteger].Glyph:=puente;
   // if PantallaBitmapFile.AsString <> '' then
     //    boton[(PantallaFila.AsInteger-1)*12 + PantallaCol.AsInteger].Glyph.LoadFromFile(PantallaBitmapFile.AsString);
   puente.Free;
   end;
   if 'fsBold' =PantallaFontStyle.AsString then
   begin
       boton[(PantallaFila.AsInteger-1)*12 + PantallaCol.AsInteger].Font.Style:=[fsBold];
   end;
   if 'fsItalic'=PantallaFontStyle.AsString then
   begin
       boton[(PantallaFila.AsInteger-1)*12 + PantallaCol.AsInteger].Font.Style:=[fsItalic];
   end;
   if 'fsBoldItalic'= PantallaFontStyle.AsString then
   begin
       boton[(PantallaFila.AsInteger-1)*12 + PantallaCol.AsInteger].Font.Style:=[fsBold,fsItalic];
   end;
   if   'Normal'=PantallaFontStyle.AsString then
   begin
       boton[(PantallaFila.AsInteger-1)*12 + PantallaCol.AsInteger].Font.Style:=[];
   end;
   if  'blGlyphLeft' = PantallaBitmapLayout.AsString then
   begin
      boton[(PantallaFila.AsInteger-1)*12 + PantallaCol.AsInteger].Layout:=blGlyphLeft
   end;
   if 'blGlyphRight' = PantallaBitmapLayout.AsString then
   begin
      boton[(PantallaFila.AsInteger-1)*12 + PantallaCol.AsInteger].Layout:=blGlyphRight;
   end;
   if 'blGlyphTop' = PantallaBitmapLayout.AsString then
   begin
      boton[(PantallaFila.AsInteger-1)*12 + PantallaCol.AsInteger].Layout:= blGlyphTop;
   end;
   if 'blGlyphBottom' = PantallaBitmapLayout.AsString then
   begin
      boton[(PantallaFila.AsInteger-1)*12 + PantallaCol.AsInteger].Layout:= blGlyphBottom;
   end;

   detalle.Filtered:=false;
   if Hereda.Text ='2' then

   begin

   QGuarda.sql.Clear;
   QGuarda.sql.Add('Insert into Detalle_pantalla(id_pantalla,nombre,etiqueta,fila,col,ancho,alto,funcion,valor'
   + ',fontcolor,fontsize,fontname,fontstyle,bitmapfile,bitmaplayout)'
   + 'Values('+ Id_pan.Text +','
   + coma + 'P' + Id_pan.Text + 'B' + dest[length(PantallaNombre.AsString)-2] + dest [length(PantallaNombre.AsString)-1] + coma + ','
   + coma + PantallaEtiqueta.AsString + coma + ','
   + PantallaFila.AsString + ','
   + PantallaCol.AsString + ','
   + PantallaAncho.AsString + ','
   + PantallaAlto.AsString + ','
   + PantallaFuncion.AsString+ ','
   + char(39) + PantallaValor.AsString  + char(39) + ','
   + coma + PantallaFontColor.AsString + coma + ','
   + PantallaFontSize.AsString + ','
   + coma + PantallaFontName.AsString + coma + ','
   + coma + PantallaFontStyle.AsString + coma + ','
   + coma + PantallaBitmapFile.AsString  + coma + ','
   + coma + PantallaBitmapLayout.AsString + coma + ')');
   QGuarda.ExecSQL;
   end;
   Pantalla.Next;
   detalle.Next;
end;
end;

procedure TFormEditarPantalla.Button01Click(Sender: TObject);
var
coma,estilo,valor,funcion,posicion:string;
aux,actual,aux1:integer;
puente:tbitmap;
begin
     coma:=char(39);
     StrLCopy(Dest, Pchar(ActiveControl.Name) , 8);
     QGuarda1.sql.Clear;
     QGuarda1.sql.Add('select * from detalle_pantalla where id_pantalla =' + Id_pan.Text +
                ' and nombre =' + coma + 'P' + Id_pan.Text + 'B' + dest[6]+dest[7] + coma);
     QGuarda1.open;
     FormParametrosEditarPantalla.OPBMP.FileName:=Qguarda1BitmapFile.AsString;
     FormParametrosEditarPantalla.Prueba.Glyph:=boton[strtoint(dest[6]+dest[7])].Glyph;
     FormParametrosEditarPantalla.marca.Text:=dest[6]+dest[7];
     FormParametrosEditarPantalla.Ancho.Text:=inttostr(boton[strtoint(dest[6]+dest[7])].Width div 66);
     FormParametrosEditarPantalla.Alto.Text:=inttostr(boton[strtoint(dest[6]+dest[7])].Height div 66);
     FormParametrosEditarPantalla.Prueba.Caption:=boton[strtoint(dest[6]+dest[7])].Caption;
     FormParametrosEditarPantalla.Prueba.Width:=boton[strtoint(dest[6]+dest[7])].Width;
     FormParametrosEditarPantalla.Prueba.Height:=boton[strtoint(dest[6]+dest[7])].Height;
     FormParametrosEditarPantalla.Etiqueta.text:=boton[strtoint(dest[6]+dest[7])].Caption;
     FormParametrosEditarPantalla.Prueba.Font:=boton[strtoint(dest[6]+dest[7])].Font;
     FormParametrosEditarPantalla.Prueba.Layout:=boton[strtoint(dest[6]+dest[7])].Layout;
     //VALOR FUNCION
     QGuarda1.sql.Clear;
     QGuarda1.sql.Add('select * from detalle_pantalla where nombre ='
     + coma + 'P' + Id_pan.Text + 'B' + dest[6]+dest[7] + coma);
     QGuarda1.open;
     valor:=Qguarda1Valor.AsString;
     //QGuarda1.close;
     //IDENTIFICADOR FUNCION
     QFuncion.sql.Clear;
     QFuncion.sql.Add('Select * from funcion where id_funcion = '
     + coma + QGuarda1Funcion.AsString + coma );
     QFuncion.open;
     FormParametrosEditarPantalla.Funcion:=QFuncionDescripcion.AsString;
     if QFuncionId_Funcion.AsString = '9' then
     begin
          QGuarda.sql.Clear;
          QGuarda.sql.Add('select * from pantalla where id_pantalla ='
          + Valor);
          QGuarda.open;
          FormParametrosEditarPantalla.Valorant:=QGuarda.fieldbyname('Nombre').AsString;
          QGuarda.close;
     end
     else
     if QFuncionId_Funcion.AsString = '8' then
     begin

          QGuarda.sql.Clear;
          QGuarda.sql.Add('select * from familia where id_familia ='
          +  Valor);
          QGuarda.open;
          FormParametroseditarPantalla.Valorant:=QGuarda.fieldbyname('descripcion').AsString;
          QGuarda.close;
     end
     else
     if QFuncionId_Funcion.AsString = '7' then
     begin
          QGuarda.sql.Clear;
          QGuarda.sql.Add('select * from Tipo_docto where id_tipoDocto ='
          + Valor);
          QGuarda.open;
          FormParametrosEditarPantalla.Valorant:=QGuarda.fieldbyname('Documento').AsString;
          QGuarda.close;
     end
     else
     if QFuncionId_Funcion.AsString = '19' then
     begin

          QGuarda.sql.Clear;
          QGuarda.sql.Add('select * from tipo_docto where id_tipodocto ='
          +  Valor);
          QGuarda.open;
          FormParametroseditarPantalla.Valorant:=QGuarda.fieldbyname('documento').AsString;
          QGuarda.close;
     end
     else
     if QFuncionId_Funcion.AsString = '2' then
     begin

          QGuarda.sql.Clear;
          QGuarda.sql.Add('select * from tipo_pago where id_tipopago ='
          + Valor);
          QGuarda.open;
          FormParametroseditarPantalla.Valorant:=QGuarda.fieldbyname('descripcion').AsString;
          QGuarda.close;
     end
     else
     if QFuncionId_Funcion.AsString = '3' then
     begin

          QGuarda.sql.Clear;
          QGuarda.sql.Add('select * from tipo_pago where id_tipopago ='
          + Valor);
          QGuarda.open;
          FormParametroseditarPantalla.Valorant:=QGuarda.fieldbyname('descripcion').AsString;
          QGuarda.close;
     end
     else
     begin
          FormParametroseditarPantalla.cbValor.text:=QGuarda1Valor.AsString;
     end;
     Qfuncion.close;
     FormParametrosEditarPantalla.showmodal;


     actual:=strtoint(dest[6]+dest[7]);
aux:=actual mod 12;
valor:='-1';
if FormParametrosEditarPantalla.CBFuncion.Text = '' then
begin
     funcion:='-1';
     valor:='';
end
else
begin
     QFuncion.sql.Clear;
     QFuncion.sql.Add('Select * from funcion where descripcion = '
     + coma + FormParametrosEditarPantalla.CBFuncion.Text + coma );
     QFuncion.open;
     funcion:=QFuncionId_Funcion.AsString;
     Qfuncion.close;
     if funcion='7' then
     begin
          qguarda.sql.Clear;
          qguarda.sql.Add('Select * from Tipo_Docto where Documento='
          + coma + FormParametrosEditarPantalla.CBValor.Text + coma);
          qguarda.open;
          valor := QGuarda.fieldbyname('id_tipoDocto').AsString;
          qGuarda.close;
     end
     else
     if funcion='9' then
     begin
          qguarda2.sql.Clear;
          qguarda2.sql.Add('Select * from Pantalla where nombre ='
          + coma + FormParametrosEditarPantalla.CBValor.Text + coma);
          qguarda2.open;
          valor := QGuarda2Id_pantalla.AsString;
          Qguarda2.close;
     end
     else
     if funcion='8' then
     begin
          qguarda.sql.Clear;
          qguarda.sql.Add('Select * from familia where descripcion ='
          + coma + FormParametroseditarPantalla.cbValor.Text + coma);
          qguarda.open;
          valor :=qguarda.fieldbyname('Id_familia').AsString;
          QGuarda.close;

     end
     else
     if funcion='19' then
     begin
          qguarda.sql.Clear;
          qguarda.sql.Add('Select * from tipo_docto where documento ='
          + coma + FormParametroseditarPantalla.cbValor.Text + coma);
          qguarda.open;
          valor :=qguarda.fieldbyname('Id_tipodocto').AsString;
          QGuarda.close;
     end
     else
     if funcion='2' then
     begin
          qguarda.sql.Clear;
          qguarda.sql.Add('Select * from tipo_pago where descripcion ='
          + coma + FormParametrosEditarPantalla.CBValor.Text + coma);
          qguarda.open;
          valor :=qguarda.fieldbyname('Id_tipopago').AsString;
          QGuarda.close;
     end
     else
     if funcion='3' then
     begin
          qguarda.sql.Clear;
          qguarda.sql.Add('Select * from tipo_pago where descripcion ='
          + coma + FormParametrosEditarPantalla.CBValor.Text + coma);
          qguarda.open;
          valor :=qguarda.fieldbyname('Id_tipopago').AsString;
          QGuarda.close;
     end
     else
     if funcion<>'0' then
     begin
          valor:=FormParametrosEditarPantalla.cbValor.Text;
     end
     else
     begin
     if FormParametrosEditarPantalla.cbValor.text <= '' then
     begin
          valor:='-1';
     end
     else
     begin
          valor:=FormParametrosEditarPantalla.cbValor.text;
     end;
     end;
end;
if marca.text='1' then
begin
   boton[strtoint(dest[6]+dest[7])].Caption:=FormParametrosEditarPantalla.Etiqueta.Text;
   boton[strtoint(dest[6]+dest[7])].Width:=66*strtoint(FormParametrosEditarPantalla.Ancho.Text);
   boton[strtoint(dest[6]+dest[7])].Height:=66*strtoint(FormParametrosEditarPantalla.Alto.Text);
   if (FormParametroseditarPantalla.OPBMP.FileName<>'') then
   begin
        detalle.First;
        while (detallenombre.Value<>'P' + Id_pan.Text + 'B' + dest[6]+dest[7]) do
        detalle.Next;
        detalle.edit;
        detalleBitmap.LoadFromFile(FormParametroseditarPantalla.OPBMP.FileName);
        detalle.Post;
   end;
      if not detalleBitmap.IsNull then
   begin
   puente:=tbitmap.Create;
   puente.Assign(detallebitmap);
   boton[strtoint(dest[6]+dest[7])].Glyph:=puente;
   boton[strtoint(dest[6]+dest[7])].BringToFront;
   puente.Free;
   end;
   boton[strtoint(dest[6]+dest[7])].BringToFront;
    if aux=0 then
   begin
      aux:=12;
      aux1:=actual div 12;
   end
   else
       aux1:=actual div 12 +1;

   Pantalla1.sql.Clear;
   Pantalla1.sql.Add('Select * from detalle_pantalla where nombre ='
   + coma + 'P'+ Id_pan.Text + 'B' + (dest[6] + dest[7]) + coma );
   Pantalla1.open;
   if  Pantalla1.RecordCount > 0 then
   begin
   BtnFormat;
   With ModuloBd.qSS do begin
   sql.Clear;
   sql.Add('update Detalle_pantalla set '
   + '  etiqueta=' + coma + FormParametrosEditarPantalla.Etiqueta.Text + coma
   + ' ,fila=' + inttostr(aux1)
   + ' ,col=' + inttostr(aux)
   + ' ,ancho=' + FormParametrosEditarPantalla.Ancho.Text
   + ' ,alto=' + FormParametrosEditarPantalla.Alto.Text
   + ' ,funcion=' + funcion
   + ' ,valor=' + char(39) + Valor + char(39)
   + ' ,fontcolor=' + coma + vartostr(FormParametrosEditarPantalla.DFont.Font.Color) + coma
   + ' ,fontsize=' + inttostr(FormParametrosEditarPantalla.DFont.Font.size)
   + ' ,fontname=' + coma + FormParametrosEditarPantalla.DFont.Font.Name + coma
   + ' ,fontstyle=' + coma + estilo + coma
   + ' ,bitmapfile=' + coma + FormParametrosEditarPantalla.OPBMP.FileName + coma
   + ' ,bitmaplayout=' + coma + posicion + coma
   + ' where nombre =' + coma + 'P'+ Id_pan.Text + 'B' + (dest[6] + dest[7]) + coma);
//   QGuarda.ExecSQL;
   ExecSql;
   end;
   if (FormParametrosEditarPantalla.OPBMP.FileName<>'') then
   begin
        detalle.First;
        while (detallenombre.Value<>'P' + Id_pan.Text + 'B' + dest[6]+dest[7]) do
        detalle.Next;
        detalle.edit;
        detalleBitmap.LoadFromFile(FormParametrosEditarPantalla.OPBMP.FileName);
        detalle.Post;
   end;
   end
   else
   begin
   QGuarda.sql.Clear;
   QGuarda.sql.Add('Insert into Detalle_pantalla(id_pantalla,nombre,etiqueta,fila,col,ancho,alto,funcion,valor'
   + ',fontcolor,fontsize,fontname,fontstyle,bitmapfile,bitmaplayout)'
   + 'Values('+ Id_pan.Text +','
   + coma + 'P' + Id_pan.Text + 'B' + dest[6]+dest[7] + coma + ','
   + coma + FormParametrosEditarPantalla.Etiqueta.Text + coma + ','
   + inttostr(aux1) + ','
   + inttostr(aux) + ','
   + FormParametrosEditarPantalla.Ancho.Text + ','
   + FormParametrosEditarPantalla.Alto.Text + ','
   + funcion + ','
   + char(39) + Valor + char(39) + ','
   + coma + vartostr(FormParametrosEditarPantalla.DFont.Font.Color) + coma + ','
   + inttostr(FormParametrosEditarPantalla.DFont.Font.size) + ','
   + coma + FormParametrosEditarPantalla.DFont.Font.Name + coma + ','
   + coma + estilo + coma + ','
   + coma + FormParametrosEditarPantalla.OPBMP.FileName + coma + ','
   + coma + posicion + coma + ')');
   QGuarda.ExecSQL;

   if (FormParametrosEditarPantalla.OPBMP.FileName<>'') then
   begin
        detalle.First;
        while (detallenombre.Value<>'P' + Id_pan.Text + 'B' + dest[6]+dest[7]) do
        detalle.Next;
        detalle.edit;
        detalleBitmap.LoadFromFile(FormParametrosEditarPantalla.OPBMP.FileName);
        detalle.Post;
   end;

   end;




end;

   if marca.Text='2' then
   begin
   boton[strtoint(dest[6]+dest[7])].Height:=Limpio.Height;
   boton[strtoint(dest[6]+dest[7])].Width:=Limpio.Width;
   boton[strtoint(dest[6]+dest[7])].Font:=Limpio.Font;
   boton[strtoint(dest[6]+dest[7])].Glyph:=Limpio.Glyph;
   boton[strtoint(dest[6]+dest[7])].Caption:=(dest[6]+dest[7]);

   end;
   FormParametrosEditarPantalla.CBFuncion.Text:='';
   FormParametrosEditarPantalla.cbValor.Clear;
end;


procedure TFormEditarPantalla.AceptarClick(Sender: TObject);
begin
     QGuarda.sql.Clear;
     QGuarda.sql.Add('update pantalla set Nombre =' + char(39) + Nombre.Text + char(39) + ','
     + 'descripcion =' + char(39) + Descripcion.Text + char(39) + ' where id_pantalla =' + Id_pan.Text);
     QGuarda.ExecSQL;
     Modalresult:=1;
     Pantalla.close;
     QGuarda.close;
     QGuarda1.close;
     QGuarda2.close;
     Pantalla1.close;
     QFuncion.close;
end;

procedure TFormEditarPantalla.CancelarClick(Sender: TObject);
begin
     if Hereda.Text = '2' then
     begin
           Pantalla.sql.Clear;
           Pantalla.sql.Add('delete from pantalla where id_pantalla =' + Id_pan.Text);
           Pantalla.ExecSQL;
           Pantalla.sql.Clear;
           Pantalla.sql.Add('delete from detalle_pantalla where id_pantalla =' + Id_pan.Text);
           Pantalla.ExecSQL;
           Id_pan.Text:='';
     end;
     modalresult:=1;
     Pantalla.close;
     QGuarda.close;
     QGuarda1.close;
     QGuarda2.close;
     Pantalla1.close;
     QFuncion.close;
end;





procedure TFormEditarPantalla.Button2Click(Sender: TObject);
begin
Application.HelpJump('configuraci_n_pantalla');
end;

procedure TFormEditarPantalla.BtnFormat;
var posicion:string;
begin
   if FormParametrosEditarPantalla.CBposicion.Text ='Izquierda' then
   begin
      posicion:='blGlyphLeft';
      boton[strtoint(dest[6]+dest[7])].Layout:=blGlyphLeft
   end;
   if FormParametrosEditarPantalla.CBposicion.Text ='Derecha' then
   begin
      posicion:='blGlyphRight';
      boton[strtoint(dest[6]+dest[7])].Layout:=blGlyphRight;
   end;
   if FormParametrosEditarPantalla.CBposicion.Text ='Arriba' then
   begin
      posicion:='blGlyphTop';
      boton[strtoint(dest[6]+dest[7])].Layout:= blGlyphTop;
   end;
   if FormParametrosEditarPantalla.CBposicion.Text ='Abajo' then
   begin
      posicion:='blGlyphBottom';
      boton[strtoint(dest[6]+dest[7])].Layout:= blGlyphBottom;
   end;

   boton[strtoint(dest[6]+dest[7])].Font:=FormParametrosEditarPantalla.DFont.Font;
   if fsBold in FormParametrosEditarPantalla.DFont.Font.style then
   begin
       estilo:='fsBold';
       boton[strtoint(dest[6]+dest[7])].Font.Style:=[fsBold];
   end
   else
   if fsItalic in FormParametrosEditarPantalla.DFont.Font.style then
   begin
       estilo:='fsItalic';
       boton[strtoint(dest[6]+dest[7])].Font.Style:=[fsItalic];
   end
   else
   if (fsBold in FormParametrosEditarPantalla.DFont.Font.style)
   and (fsItalic in FormParametrosEditarPantalla.DFont.Font.style) then
   begin
       estilo:='fsBoldItalic';
       boton[strtoint(dest[6]+dest[7])].Font.Style:=[fsBold,fsItalic];
   end
   else
   if  FormParametrosEditarPantalla.DFont.Font.style = [] then
   begin
       estilo:='Normal';
       boton[strtoint(dest[6]+dest[7])].Font.Style:=[];
   end
   else
       boton[strtoint(dest[6]+dest[7])].Font.Style:=[];

end;
end.
