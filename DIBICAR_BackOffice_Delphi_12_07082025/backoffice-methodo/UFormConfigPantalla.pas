unit UFormConfigPantalla;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Menus, Db, DBTables, ExtCtrls,Variants;

type
  TFormConfigPantalla = class(TForm)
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
    marca: TEdit;
    Limpio: TBitBtn;
    Limpia: TPopupMenu;
    Limpiar1: TMenuItem;
    Pantalla: TQuery;
    Id_pan: TEdit;
    PantallaId_pantalla: TIntegerField;
    PantallaNombre: TStringField;
    PantallaDescripcion: TStringField;
    QGuarda: TQuery;
    Pantalla1: TQuery;
    Qguarda1: TQuery;
    Qguarda1Id_pantalla: TIntegerField;
    Qguarda1Nombre: TStringField;
    Qguarda1Etiqueta: TStringField;
    Qguarda1Fila: TIntegerField;
    Qguarda1Col: TIntegerField;
    Qguarda1Ancho: TIntegerField;
    Qguarda1Alto: TIntegerField;
    Qguarda1Funcion: TIntegerField;
    Qguarda1FontColor: TStringField;
    Qguarda1FontSize: TIntegerField;
    Qguarda1FontName: TStringField;
    Qguarda1FontStyle: TStringField;
    Qguarda1BitmapLayout: TStringField;
    QFuncion: TQuery;
    QFuncionId_Funcion: TIntegerField;
    QFuncionId_Categoria: TIntegerField;
    QFuncionNombre: TStringField;
    QFuncionDescripcion: TStringField;
    Qguarda2: TQuery;
    Qguarda2Id_pantalla: TIntegerField;
    Qguarda2Nombre: TStringField;
    Qguarda2Descripcion: TStringField;
    Qguarda1BitmapFile: TStringField;
    Panel1: TPanel;
    Label1: TLabel;
    Nombre: TEdit;
    Label2: TLabel;
    Descripcion: TEdit;
    Qguarda1Valor: TStringField;
    Cancelar: TButton;
    Aceptar: TButton;
    Limpiar: TButton;
    Aceptar1: TMenuItem;
    Cancelar1: TMenuItem;
    Button1: TButton;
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
    detalleBitmap: TBlobField;
    procedure Button01Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure AceptarClick(Sender: TObject);
    procedure LimpiarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);

    procedure CancelarClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormConfigPantalla: TFormConfigPantalla;
  boton:array[0..72] of TBitBtn;
  Actual:integer;
  implementation

uses UFormParametrosPantalla;

{$R *.DFM}

procedure TFormConfigPantalla.Button01Click(Sender: TObject);
var Dest:array[0..9] of Char;
coma,estilo,valor,funcion,posicion,pos:string;
aux,aux1:integer;
puente:tbitmap;
begin
if nombre.Text ='' then
begin
     Showmessage('Elija nombre de pantalla');
     Nombre.Enabled:=true;
     nombre.SetFocus;
     exit;
end;
     coma:=char(39);
     Pantalla.sql.Clear;
     Pantalla.sql.Add('Select * from Pantalla where Nombre = '
     + coma + Nombre.Text + coma );
     Pantalla.open;
     If (Pantalla.RecordCount > 0) and (Id_pan.Text ='')then
     begin
          Showmessage('Nombre no valido');
          nombre.SetFocus;
          exit;
     end
     else
     begin
     if  Id_pan.Text ='' then
     begin
     Pantalla.sql.Clear;
     Pantalla.sql.Add('Select * from Pantalla order by id_pantalla');
     Pantalla.open;
     Pantalla.Last;
     Id_pan.Text:=inttostr(PantallaId_pantalla.asinteger + 1);
     Pantalla.sql.Clear;
     Pantalla.sql.Add('insert into Pantalla(id_pantalla,Nombre,Descripcion)'
     + 'values('+ Id_pan.Text + ','+ coma + Nombre.Text + coma + ','
     + coma + Descripcion.Text + coma +')');
     Pantalla.ExecSQL;
     Pantalla.sql.Clear;
     Pantalla.sql.Add('delete from pantalla where nombre is null');
     Pantalla.ExecSQL;
     end;
     end;


StrLCopy(Dest, Pchar(ActiveControl.Name) , 8);
QGuarda1.sql.Clear;
QGuarda1.sql.Add('select * from detalle_pantalla where id_pantalla =' + Id_pan.Text +
                ' and nombre =' + coma + 'P' + Id_pan.Text + 'B' + dest[6]+dest[7] + coma);
QGuarda1.open;
FormParametrosPantalla.OPBMP.FileName:=Qguarda1BitmapFile.AsString;
FormParametrosPantalla.Prueba.Glyph:=boton[strtoint(dest[6]+dest[7])].Glyph;
FormParametrosPantalla.marca.text:=dest[6] + dest[7];
FormParametrosPantalla.Ancho.Text:=inttostr(boton[strtoint(dest[6]+dest[7])].Width div 66);
FormParametrosPantalla.Alto.Text:=inttostr(boton[strtoint(dest[6]+dest[7])].Height div 66);
FormParametrosPantalla.Prueba.Width:=boton[strtoint(dest[6]+dest[7])].Width;
FormParametrosPantalla.Prueba.Caption:=boton[strtoint(dest[6]+dest[7])].Caption;
FormParametrosPantalla.Prueba.Height:=boton[strtoint(dest[6]+dest[7])].Height;
FormParametrosPantalla.Etiqueta.text:=boton[strtoint(dest[6]+dest[7])].Caption;
FormParametrosPantalla.Prueba.Font:=boton[strtoint(dest[6]+dest[7])].Font;

     QGuarda1.sql.Clear;
     QGuarda1.sql.Add('select * from detalle_pantalla where nombre ='
     + coma + 'P' + Id_pan.Text + 'B' + dest[6]+dest[7] + coma);
     QGuarda1.open;
     valor:=Qguarda1Valor.AsString;
     QFuncion.sql.Clear;
     QFuncion.sql.Add('Select * from funcion where id_funcion = '
     + coma + QGuarda1Funcion.AsString + coma );
     QFuncion.open;
     FormParametrosPantalla.Funcion:=QFuncionDescripcion.AsString;

     if QFuncionId_Funcion.Value = 9 then
     begin
          Pantalla.sql.Clear;
          Pantalla.sql.Add('select * from pantalla where id_pantalla ='
          + Valor);
          Pantalla.open;
          FormParametrosPantalla.Valorant:=PantallaNombre.AsString;
     end
     else
     if QFuncionId_Funcion.Value = 19 then
     begin
          Qguarda.sql.Clear;
          Qguarda.sql.Add('select * from Tipo_docto where id_tipodocto ='
          + Valor);
          Qguarda.open;
          FormParametrosPantalla.Valorant:=QGuarda.fieldbyname('documento').AsString;
     end
     else
     if QFuncionId_Funcion.Value = 8 then
     begin
          QGuarda.sql.Clear;
          QGuarda.sql.Add('select * from familia where id_familia ='
          +  Valor);
          QGuarda.open;
          FormParametrosPantalla.Valorant:=QGuarda.fieldbyname('descripcion').AsString;
     end
     else
     if QFuncionId_Funcion.Value = 2 then
     begin

          QGuarda.sql.Clear;
          QGuarda.sql.Add('select * from tipo_pago where id_tipopago ='
          + Valor);
          QGuarda.open;
          FormParametrosPantalla.Valorant:=QGuarda.fieldbyname('descripcion').AsString;
     end
     else
     if QFuncionId_Funcion.Value = 3 then
     begin
          QGuarda.sql.Clear;
          QGuarda.sql.Add('select * from tipo_pago where id_tipopago ='
          + Valor);
          QGuarda.open;
          FormParametrosPantalla.Valorant:=QGuarda.fieldbyname('descripcion').AsString;
     end
     else
     begin
          FormParametrosPantalla.Valor.text:=QGuarda1Valor.AsString;
     end;


FormParametrosPantalla.showmodal;
actual:=strtoint(dest[6]+dest[7]);
aux:=actual mod 12;
//valor:='-1';
if FormParametrosPantalla.CBFuncion.Text = '' then
begin
     funcion:='-1';
     valor:='';
end
else
begin
     QFuncion.sql.Clear;
     QFuncion.sql.Add('Select * from funcion where descripcion = '
     + coma + FormParametrosPantalla.CBFuncion.Text + coma );
     QFuncion.open;
     funcion:=QFuncionId_Funcion.AsString;

     if funcion='9' then
     begin
          qguarda2.sql.Clear;
          qguarda2.sql.Add('Select * from Pantalla where nombre ='
          + coma + FormParametrosPantalla.Valor.Text + coma);
          qguarda2.open;
          valor :=qguarda2Id_pantalla.AsString;
     end
     else
     if funcion='2' then
     begin
          qguarda.sql.Clear;
          qguarda.sql.Add('Select * from tipo_pago where descripcion ='
          + coma + FormParametrosPantalla.Valor.Text + coma);
          qguarda.open;
          valor :=qguarda.fieldbyname('Id_tipopago').AsString;
     end
     else
     if funcion='3' then
     begin
          qguarda.sql.Clear;
          qguarda.sql.Add('Select * from tipo_pago where descripcion ='
          + coma + FormParametrosPantalla.Valor.Text + coma);
          qguarda.open;
          valor :=qguarda.fieldbyname('Id_tipopago').AsString;
     end
     else
     if funcion='19' then
     begin
          qguarda.sql.Clear;
          qguarda.sql.Add('Select * from tipo_docto where documento ='
          + coma + FormParametrosPantalla.Valor.Text + coma);
          qguarda.open;
          valor :=qguarda.fieldbyname('Id_tipodocto').AsString;
     end
     else
     if funcion='8' then
     begin
          qguarda.sql.Clear;
          qguarda.sql.Add('Select * from familia where descripcion ='
          + coma + FormParametrosPantalla.Valor.Text + coma);
          qguarda.open;
          valor :=qguarda.fieldbyname('Id_familia').AsString;
     end
     else
     if funcion<>'0' then
     begin
          valor:=FormParametrosPantalla.Valor.Text;
     end
     else
     begin
     if FormParametrosPantalla.Valor.text <= '' then
     begin
          valor:='';
     end
     else

     begin
          valor:=FormParametrosPantalla.Valor.text;
     end;
     end;
end;

if marca.text='1' then
begin
   boton[strtoint(dest[6]+dest[7])].Caption:=FormParametrosPantalla.Etiqueta.Text;
   boton[strtoint(dest[6]+dest[7])].Width:=66*strtoint(FormParametrosPantalla.Ancho.Text);
   boton[strtoint(dest[6]+dest[7])].Height:=66*strtoint(FormParametrosPantalla.Alto.Text);
//   if FormParametrosPantalla.OPBMP.FileName <> '' then
//      boton[strtoint(dest[6]+dest[7])].Glyph.LoadFromFile(FormParametrosPantalla.OPBMP.FileName);
//      boton[strtoint(dest[6]+dest[7])].BringToFront;
   if aux=0 then
   begin
      aux:=12;
      aux1:=actual div 12;
   end
   else
       aux1:=actual div 12 +1;
   if FormParametrosPantalla.CBposicion.Text ='Izquierda' then
   begin
      posicion:='blGlyphLeft';
      boton[strtoint(dest[6]+dest[7])].Layout:=blGlyphLeft
   end;
   if FormParametrosPantalla.CBposicion.Text ='Derecha' then
   begin
      posicion:='blGlyphRight';
      boton[strtoint(dest[6]+dest[7])].Layout:=blGlyphRight;
   end;
   if FormParametrosPantalla.CBposicion.Text ='Arriba' then
   begin
      posicion:='blGlyphTop';
      boton[strtoint(dest[6]+dest[7])].Layout:= blGlyphTop;
   end;
   if FormParametrosPantalla.CBposicion.Text ='Abajo' then
   begin
      posicion:='blGlyphBottom';
      boton[strtoint(dest[6]+dest[7])].Layout:= blGlyphBottom;
   end;

   boton[strtoint(dest[6]+dest[7])].Font:=FormParametrosPantalla.Prueba.Font;
//   boton[strtoint(dest[6]+dest[7])].Font.Style:=FormParametrosPantalla.DFont.Font.Style;
   if fsBold in FormParametrosPantalla.DFont.Font.style then
   begin
       estilo:='fsBold';
   end;
   if fsItalic in FormParametrosPantalla.DFont.Font.style then
   begin
       estilo:='fsItalic';
   end;
   if (fsBold in FormParametrosPantalla.DFont.Font.style)
   and (fsItalic in FormParametrosPantalla.DFont.Font.style) then
   begin
       estilo:='fsBoldItalic';
   end;
   if  FormParametrosPantalla.DFont.Font.style = [] then
   begin
       estilo:='Normal';
   end;
   Pantalla1.sql.Clear;
   Pantalla1.sql.Add('Select * from detalle_pantalla where nombre ='
   + coma + 'P'+ Id_pan.Text + 'B' + (dest[6] + dest[7]) + coma );
   Pantalla1.open;
   if  Pantalla1.RecordCount > 0 then
   begin
        Pantalla.sql.Clear;
        Pantalla.sql.Add('delete from Detalle_pantalla where nombre='
        + coma + 'P'+ Id_pan.Text + 'B' + (dest[6] + dest[7]) + coma );
        Pantalla.ExecSQL;
   end;
   QGuarda.sql.Clear;
   QGuarda.sql.Add('Insert into Detalle_pantalla(id_pantalla,nombre,etiqueta,fila,col,ancho,alto,funcion,valor'
   + ',fontcolor,fontsize,fontname,fontstyle,bitmapfile,bitmaplayout)'
   + 'Values('+ Id_pan.Text +','
   + coma + 'P' + Id_pan.Text + 'B' + dest[6]+dest[7] + coma + ','
   + coma + FormParametrosPantalla.Etiqueta.Text + coma + ','
   + inttostr(aux1 ) + ','
   + inttostr(aux) + ','
   + FormParametrosPantalla.Ancho.Text + ','
   + FormParametrosPantalla.Alto.Text + ','
   + funcion + ','
   + coma + Valor + coma + ','
   + coma + vartostr(FormParametrosPantalla.DFont.Font.Color) + coma + ','
   + inttostr(FormParametrosPantalla.DFont.Font.size) + ','
   + coma + FormParametrosPantalla.DFont.Font.Name + coma + ','
   + coma + estilo + coma + ','
   + coma + FormParametrosPantalla.OPBMP.FileName + coma + ','
   + coma + posicion + coma + ')');
   QGuarda.ExecSQL;

   if (FormParametrosPantalla.OPBMP.FileName<>'') then
   begin
        detalle.First;
        while (detallenombre.Value<>'P' + Id_pan.Text + 'B' + dest[6]+dest[7]) do
        detalle.Next;
        detalle.edit;
        detalleBitmap.LoadFromFile(FormParametrosPantalla.OPBMP.FileName);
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


end;

FormParametrosPantalla.CBFuncion.Text:='';
FormParametrosPantalla.Valor.Clear;

if marca.Text='2' then
   begin
   boton[strtoint(dest[6]+dest[7])].Height:=Limpio.Height;
   boton[strtoint(dest[6]+dest[7])].Width:=Limpio.Width;
   boton[strtoint(dest[6]+dest[7])].Font:=Limpio.Font;
   boton[strtoint(dest[6]+dest[7])].Glyph:=Limpio.Glyph;
   boton[strtoint(dest[6]+dest[7])].Caption:=(dest[6]+dest[7]);
   end;

end;

procedure TFormConfigPantalla.FormActivate(Sender: TObject);
var i,j:integer;
begin
boton[1]:=button01;
boton[1].parent:=formconfigpantalla;
boton[2]:=button02;
boton[2].parent:=formconfigpantalla;
boton[3]:=button03;
boton[3].parent:=formconfigpantalla;
boton[4]:=button04;
boton[4].parent:=formconfigpantalla;
boton[5]:=button05;
boton[5].parent:=formconfigpantalla;
boton[6]:=button06;
boton[6].parent:=formconfigpantalla;
boton[7]:=button07;
boton[7].parent:=formconfigpantalla;
boton[8]:=button08;
boton[8].parent:=formconfigpantalla;
boton[9]:=button09;
boton[9].parent:=formconfigpantalla;
boton[10]:=button10;
boton[10].parent:=formconfigpantalla;
boton[11]:=button11;
boton[11].parent:=formconfigpantalla;
boton[12]:=button12;
boton[12].parent:=formconfigpantalla;
boton[13]:=button13;
boton[13].parent:=formconfigpantalla;
boton[14]:=button14;
boton[14].parent:=formconfigpantalla;
boton[15]:=button15;
boton[15].parent:=formconfigpantalla;
boton[16]:=button16;
boton[16].parent:=formconfigpantalla;
boton[17]:=button17;
boton[17].parent:=formconfigpantalla;
boton[18]:=button18;
boton[18].parent:=formconfigpantalla;
boton[19]:=button19;
boton[19].parent:=formconfigpantalla;
boton[20]:=button20;
boton[20].parent:=formconfigpantalla;
boton[21]:=button21;
boton[21].parent:=formconfigpantalla;
boton[22]:=button22;
boton[22].parent:=formconfigpantalla;
boton[23]:=button23;
boton[23].parent:=formconfigpantalla;
boton[24]:=button24;
boton[24].parent:=formconfigpantalla;
boton[25]:=button25;
boton[25].parent:=formconfigpantalla;
boton[26]:=button26;
boton[26].parent:=formconfigpantalla;
boton[27]:=button27;
boton[27].parent:=formconfigpantalla;
boton[28]:=button28;
boton[28].parent:=formconfigpantalla;
boton[29]:=button29;
boton[29].parent:=formconfigpantalla;
boton[30]:=button30;
boton[30].parent:=formconfigpantalla;
boton[31]:=button31;
boton[31].parent:=formconfigpantalla;
boton[32]:=button32;
boton[32].parent:=formconfigpantalla;
boton[33]:=button33;
boton[33].parent:=formconfigpantalla;
boton[34]:=button34;
boton[34].parent:=formconfigpantalla;
boton[35]:=button35;
boton[35].parent:=formconfigpantalla;
boton[36]:=button36;
boton[36].parent:=formconfigpantalla;
boton[37]:=button37;
boton[37].parent:=formconfigpantalla;
boton[38]:=button38;
boton[38].parent:=formconfigpantalla;
boton[39]:=button39;
boton[39].parent:=formconfigpantalla;
boton[40]:=button40;
boton[40].parent:=formconfigpantalla;
boton[41]:=button41;
boton[41].parent:=formconfigpantalla;
boton[42]:=button42;
boton[42].parent:=formconfigpantalla;
boton[43]:=button43;
boton[43].parent:=formconfigpantalla;
boton[44]:=button44;
boton[44].parent:=formconfigpantalla;
boton[45]:=button45;
boton[45].parent:=formconfigpantalla;
boton[46]:=button46;
boton[46].parent:=formconfigpantalla;
boton[47]:=button47;
boton[47].parent:=formconfigpantalla;
boton[48]:=button48;
boton[48].parent:=formconfigpantalla;
boton[49]:=button49;
boton[49].parent:=formconfigpantalla;
boton[50]:=button50;
boton[50].parent:=formconfigpantalla;
boton[51]:=button51;
boton[51].parent:=formconfigpantalla;
boton[52]:=button52;
boton[52].parent:=formconfigpantalla;
boton[53]:=button53;
boton[53].parent:=formconfigpantalla;
boton[54]:=button54;
boton[54].parent:=formconfigpantalla;
boton[55]:=button55;
boton[55].parent:=formconfigpantalla;
boton[56]:=button56;
boton[56].parent:=formconfigpantalla;
boton[57]:=button57;
boton[57].parent:=formconfigpantalla;
boton[58]:=button58;
boton[58].parent:=formconfigpantalla;
boton[59]:=button59;
boton[59].parent:=formconfigpantalla;
boton[60]:=button60;
boton[60].parent:=formconfigpantalla;
boton[61]:=button61;
boton[61].parent:=formconfigpantalla;
boton[62]:=button62;
boton[62].parent:=formconfigpantalla;
boton[63]:=button63;
boton[63].parent:=formconfigpantalla;
boton[64]:=button64;
boton[64].parent:=formconfigpantalla;
boton[65]:=button65;
boton[65].parent:=formconfigpantalla;
boton[66]:=button66;
boton[66].parent:=formconfigpantalla;
boton[67]:=button67;
boton[67].parent:=formconfigpantalla;
boton[68]:=button68;
boton[68].parent:=formconfigpantalla;
boton[69]:=button69;
boton[69].parent:=formconfigpantalla;
boton[70]:=button70;
boton[70].parent:=formconfigpantalla;
boton[71]:=button71;
boton[71].parent:=formconfigpantalla;
boton[72]:=button72;
boton[72].parent:=formconfigpantalla;
for i:=1 to 72 do
begin
   //boton[i].parent:=formconfigpantalla;
   boton[i].Width:=66;
   boton[i].Height:=66;
   boton[i].Caption:=inttostr(i);
   boton[i].Glyph:=Limpio.Glyph;
   boton[i].Font:=Limpio.font;
   boton[i].Font.Style:=[fsUnderline];
end;
Nombre.Enabled:=true;
Nombre.SetFocus;
Nombre.Clear;
Id_pan.Clear;
j:=0;
while 1=1 do
begin


     QGuarda.sql.Clear;
     QGuarda.sql.Add('Select * from Pantalla where Nombre = '
     + char(39) + 'Pantalla' + inttostr(j) + char(39) );
     QGuarda.open;
     If (QGuarda.RecordCount > 0) then
     begin
          j:=j+1;
     end
     else
     begin
          Nombre.Text:='Pantalla'+ inttostr(j);
          Descripcion.Text:='';
          Nombre.Enabled:=true;
          Descripcion.Enabled:=true;
          break;
     end;
 end;

end;

procedure TFormConfigPantalla.AceptarClick(Sender: TObject);
begin
     if Id_pan.Text = '' then
     begin
          modalresult:=1;
          exit;
     end;
     QGuarda.sql.Clear;
     QGuarda.sql.Add('update pantalla set Nombre =' + char(39) + Nombre.Text + char(39) + ','
     + 'descripcion =' + char(39) + Descripcion.Text + char(39) + ' where id_pantalla =' + Id_pan.Text);
     QGuarda.ExecSQL;
     modalresult:=1;
     QFuncion.close;
     QGuarda.close;
     QGuarda2.close;
     QGuarda1.close;
     Pantalla1.close;
     Pantalla.close;
end;



procedure TFormConfigPantalla.LimpiarClick(Sender: TObject);
var coma:string;
i:integer;
begin
if Id_pan.Text ='' then
begin
     Nombre.Enabled:=true;
     nombre.SetFocus;
     exit;
end;
     Pantalla.sql.Clear;
     Pantalla.sql.Add('delete from pantalla where id_pantalla =' + Id_pan.Text);
     Pantalla.ExecSQL;
     Pantalla.sql.Clear;
     Pantalla.sql.Add('delete from detalle_pantalla where id_pantalla =' + Id_pan.Text);
     Pantalla.ExecSQL;

     for i:=1 to 72 do
     begin
         boton[i].Width:=66;
         boton[i].Height:=66;
         boton[i].Caption:=inttostr(i);
         boton[i].Glyph:=Limpio.Glyph;
         boton[i].Font:=Limpio.font;
         boton[i].Font.Style:=[fsUnderline];
     end;
     Nombre.Enabled:=true;
    Nombre.SetFocus;
end;

procedure TFormConfigPantalla.FormCreate(Sender: TObject);
begin
     Actual:=0;
end;







procedure TFormConfigPantalla.CancelarClick(Sender: TObject);
begin
if Id_pan.Text ='' then
begin
     Nombre.Enabled:=true;
     modalresult:=1;
     nombre.SetFocus;
     exit;
     QFuncion.close;
     QGuarda.close;
     QGuarda2.close;
     QGuarda1.close;
     Pantalla1.close;
     Pantalla.close;
end;

     Pantalla.sql.Clear;
     Pantalla.sql.Add('delete from pantalla where id_pantalla =' + Id_pan.Text);
     Pantalla.ExecSQL;
     Pantalla.sql.Clear;
     Pantalla.sql.Add('delete from detalle_pantalla where id_pantalla =' + Id_pan.Text);
     Pantalla.ExecSQL;
     Id_pan.Text:='';
     modalresult:=1;
end;





procedure TFormConfigPantalla.Button1Click(Sender: TObject);
begin
Application.HelpJump('configuraci_n_pantalla');
end;

end.


