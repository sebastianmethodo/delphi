unit UFormParametrosEditarPantalla;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtDlgs, Buttons, StdCtrls, Db, DBTables;

type
  TFormParametrosEditarPantalla = class(TForm)
    Etiqueta: TEdit;
    Ancho: TEdit;
    Alto: TEdit;
    CBFuncion: TComboBox;
    Aceptar: TButton;
    Cancelar: TButton;
    GroupBox1: TGroupBox;
    CambiarBMP: TBitBtn;
    Font: TBitBtn;
    Prueba: TBitBtn;
    CBposicion: TComboBox;
    OPBMP: TOpenPictureDialog;
    DFont: TFontDialog;
    Borrar: TButton;
    CBValor: TComboBox;
    marca: TEdit;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label1: TLabel;
    Qlee: TQuery;
    Button2: TButton;
    procedure FormActivate(Sender: TObject);
    procedure AceptarClick(Sender: TObject);
    procedure CancelarClick(Sender: TObject);
    procedure CambiarBMPClick(Sender: TObject);
    procedure FontClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure CBFuncionExit(Sender: TObject);
    procedure EtiquetaChange(Sender: TObject);
    procedure AnchoChange(Sender: TObject);
    procedure AltoChange(Sender: TObject);
    procedure CBFuncionChange(Sender: TObject);
    procedure CBposicionChange(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
        Funcion,ValorAnt:string;
    { Public declarations }
  end;

var
  FormParametrosEditarPantalla: TFormParametrosEditarPantalla;

implementation

uses DmBD, UFormEditarPantalla;

//uses //UFormEditarPantalla, DmBD;

{$R *.DFM}

 procedure LlenarCombo(Combo:TComboBox;table,campo:string);
begin
 with ModuloBd.qSS do
 begin
   sql.clear;
   sql.add('select * from '+table + ' order by ' + campo);
   open;
   while not eof do
   begin
     Combo.items.add(Fieldbyname(Campo).Asstring);
     Next;
   end;
   close
 end;
end;

procedure TFormParametrosEditarPantalla.FormActivate(Sender: TObject);
begin
CBFuncion.text:='';
FormEditarPantalla.marca.text:='0';
DFont.Font:=Prueba.Font;
   qlee.SQL.Clear;
   Qlee.SQL.Add('select * from funcion where descripcion='+chr(39)+funcion+chr(39));
   Qlee.open;

     if Qlee.FieldByName('id_funcion').value='9' then
     begin
         CBFuncion.ItemIndex:=CBFuncion.Items.indexof(funcion);
         CBValor.Clear;
         LlenarCombo(cbValor,'Pantalla','Nombre');
         cbValor.Style:=csDropDownList;
         cbValor.ItemIndex:=cbValor.Items.indexof(ValorAnt);
     end
     else
     if Qlee.FieldByName('id_funcion').value='8' then
     begin
          CBFuncion.ItemIndex:=CBFuncion.Items.indexof(funcion);
          cbValor.Clear;
          LlenarCombo(cbValor,'familia','descripcion');
          cbValor.Style:=csDropDownList;
          cbValor.ItemIndex:=cbValor.Items.indexof(ValorAnt);
     end
     else
      if Qlee.FieldByName('id_funcion').value='19' then
     begin
          CBFuncion.ItemIndex:=CBFuncion.Items.indexof(funcion);
          cbValor.Clear;
          LlenarCombo(cbValor,'tipo_docto','documento');
          cbValor.Style:=csDropDownList;
          cbValor.ItemIndex:=cbValor.Items.indexof(ValorAnt);
     end
     else
     if Qlee.FieldByName('id_funcion').value='2' then
     begin
          CBFuncion.ItemIndex:=CBFuncion.Items.indexof(funcion);
          cbValor.Clear;
          LlenarCombo(cbValor,'Tipo_pago where factor<>5 ','descripcion');
          cbValor.Style:=csDropDownList;
          cbValor.ItemIndex:=cbValor.Items.indexof(ValorAnt);
     end
     else
     if Qlee.FieldByName('id_funcion').value='3' then
     begin
          CBFuncion.ItemIndex:=CBFuncion.Items.indexof(funcion);
          cbValor.Clear;
          LlenarCombo(cbValor,'Tipo_pago where factor=5 ','descripcion');
          cbValor.Style:=csDropDownList;
          cbValor.ItemIndex:=cbValor.Items.indexof(ValorAnt);
     end
     else
     begin
         CBFuncion.ItemIndex:=CBFuncion.Items.indexof(funcion);
         cbValor.Clear;
         cbValor.Style:=csDropDown;
     end;

   if Prueba.Layout  =blGlyphLeft then
   begin
      CBposicion.Text:='Izquierda';
   end;
   if Prueba.Layout=blGlyphRight then
   begin
      CBposicion.Text:= 'Derecha';
   end;
   if Prueba.Layout  =blGlyphTop then
   begin
      CBposicion.Text:=' Arriba';
   end;
   if Prueba.Layout  =blGlyphBottom then
   begin
      CBposicion.Text:='Abajo';
   end;

end;

procedure TFormParametrosEditarPantalla.AceptarClick(Sender: TObject);
var
i,code:integer;
begin
Qlee.SQL.Clear;
Qlee.SQL.Add('select * from funcion where descripcion='+chr(39)+CBFuncion.Text+chr(39));
Qlee.open;

     if (qlee.FieldByName('id_funcion').value= '7') then
     begin
          if  (cbvalor.Text = '' ) then
          begin
              showmessage('Elija un Tipo de Documento');
              cbValor.SetFocus;
              exit;
          end
          else
          begin
               Qlee.sql.Clear;
               Qlee.sql.Add('select * from Tipo_docto where Documento='
               + char(39) + cbValor.Text + char(39));
               Qlee.open;
               if Qlee.RecordCount = 0 then
               begin
                    showmessage('Elija un Tipo de Documento');
                    cbValor.SetFocus;
                    exit;
               end;
          end;
     end
     else
     if (qlee.FieldByName('id_funcion').value= '9') then
     begin
          if  (cbvalor.Text = '' ) then
          begin
              showmessage('Elija una pantalla');
              cbValor.SetFocus;
              exit;
          end
          else
          begin
               Qlee.sql.Clear;
               Qlee.sql.Add('select * from pantalla where Nombre='
               + char(39) + cbValor.Text + char(39));
               Qlee.open;
               if Qlee.RecordCount = 0 then
               begin
                    showmessage('Elija una pantalla');
                    cbValor.SetFocus;
                    exit;
               end;
          end;
     end
     else
         if (qlee.FieldByName('id_funcion').value='8') then
         begin
         if  (cbvalor.Text ='' ) then
          begin
             showmessage('Elija una familia');
             cbValor.SetFocus;
             exit;
          end
          else
          begin
               Qlee.sql.Clear;
               Qlee.sql.Add('select * from familia where descripcion ='
               + char(39) + cbValor.Text + char(39));
               Qlee.open;
               if Qlee.RecordCount = 0 then
               begin
                    showmessage('Elija una familia');
                    cbValor.SetFocus;
                    exit;
               end;
          end;
         end
     else
//
         if (qlee.FieldByName('id_funcion').value='19') then
         begin
         if  (cbvalor.Text ='' ) then
          begin
             showmessage('Elija un tipo de documento');
             cbValor.SetFocus;
             exit;
          end
          else
          begin
               Qlee.sql.Clear;
               Qlee.sql.Add('select * from tipo_docto where documento ='
               + char(39) + cbValor.Text + char(39));
               Qlee.open;
               if Qlee.RecordCount = 0 then
               begin
                    showmessage('Elija un tipo de documento');
                    cbValor.SetFocus;
                    exit;
               end;
          end;
         end
     else
 //
      if (qlee.FieldByName('id_funcion').value='3') then
         begin
         if  (cbvalor.Text ='' ) then
          begin
             showmessage('Elija un Descuento');
             cbValor.SetFocus;
             exit;
          end
          else
          begin
               Qlee.sql.Clear;
               Qlee.sql.Add('select * from tipo_pago where descripcion ='
               + char(39) + cbValor.Text + char(39));
               Qlee.open;
               if Qlee.RecordCount = 0 then
               begin
                    showmessage('Elija una forma de pago');
                    cbValor.SetFocus;
                    exit;
               end;
          end;
         end
         else
 //
     if (qlee.FieldByName('id_funcion').value ='2') then
         begin
         if  (cbvalor.Text ='' ) then
          begin
             showmessage('Elija una forma de pago');
             cbValor.SetFocus;
             exit;
          end
          else
          begin
               Qlee.sql.Clear;
               Qlee.sql.Add('select * from tipo_pago where descripcion ='
               + char(39) + cbValor.Text + char(39));
               Qlee.open;
               if Qlee.RecordCount = 0 then
               begin
                    showmessage('Elija un Descuento');
                    cbValor.SetFocus;
                    exit;
               end;
          end;
         end
         else
         if  (cbvalor.Text <>'' ) then
         begin
              Val(cbValor.Text, i, Code);
              if code <> 0 then
              begin
                   if qlee.FieldByName('id_funcion').value <> '0' then
                   begin
                       showmessage('Valor debe ser numero');
                       cbValor.SetFocus;
                       exit;
                   end;
              end;
         end;

     FormEditarPantalla.marca.text:='1';
     modalresult:=1;
     Qlee.close;
end;

procedure TFormParametrosEditarPantalla.CancelarClick(Sender: TObject);
begin
CBFuncion.ItemIndex:=-1;
ModalResult:=1;
Qlee.close;
end;

procedure TFormParametrosEditarPantalla.CambiarBMPClick(Sender: TObject);
begin
OPBMP.Execute;
 if OPBMP.FileName <> '' then
   begin
        Prueba.Glyph.LoadFromFile(OPBMP.FileName);
   end;
end;

procedure TFormParametrosEditarPantalla.FontClick(Sender: TObject);
begin
  DFont.Execute;
  Prueba.Font:=DFont.Font;
end;

procedure TFormParametrosEditarPantalla.FormCreate(Sender: TObject);
begin
LlenarCombo(Cbfuncion,'funcion','descripcion');
CBFuncion.Style:=csDropDownList;
CBposicion.items.add('Izquierda');
CBposicion.items.add('Derecha');
CBposicion.items.add('Arriba');
CBposicion.items.add('Abajo');
OPBMP.FileName:='';
end;

procedure TFormParametrosEditarPantalla.BorrarClick(Sender: TObject);
var Dest:array[0..9] of Char;
begin
     CBFuncion.ItemIndex:=-1;
     CBValor.ItemIndex:=-1;
     StrLCopy(Dest, Pchar(FormEditarPantalla.ActiveControl.name) , 8);
     FormEditarPantalla.QGuarda.sql.Clear;
     FormEditarPantalla.QGuarda.sql.Add('delete from detalle_pantalla where nombre ='
     + char(39) + 'P' +  FormEditarPantalla.Id_pan.Text
     + 'B' + dest[6]+dest[7]+ char(39));
     FormEditarPantalla.QGuarda.ExecSQL;
     FormEditarPantalla.marca.Text:='2';
     modalresult:=1;


end;

procedure TFormParametrosEditarPantalla.CBFuncionExit(Sender: TObject);
begin
   if OPBMP.FileName <> '' then
   begin
        Prueba.Glyph.LoadFromFile(OPBMP.FileName);
   end;
   Prueba.Caption:=Etiqueta.Text;
   Prueba.Font:=DFont.Font;
   if CBposicion.Text ='Izquierda' then
   begin
      Prueba.Layout:=blGlyphLeft
   end;
   if CBposicion.Text ='Derecha' then
   begin
      Prueba.Layout:=blGlyphRight;
   end;
   if CBposicion.Text ='Arriba' then
   begin
      Prueba.Layout:= blGlyphTop;
   end;
   if CBposicion.Text ='Abajo' then
   begin
      Prueba.Layout:= blGlyphBottom;
   end;
   Prueba.Width:=66*strtoint(Ancho.Text);
   Prueba.Height:=66*strtoint(Alto.Text);
   if CBFuncion.Text='Muestra pantalla' then
   begin
         LlenarCombo(CBValor,'Pantalla','Nombre');
   end;
end;


procedure TFormParametrosEditarPantalla.EtiquetaChange(Sender: TObject);
begin
Prueba.Font.Style:=[];
Prueba.Caption:=Etiqueta.Text;
end;

procedure TFormParametrosEditarPantalla.AnchoChange(Sender: TObject);
var
  I, Code: Integer;
begin
     Val(Ancho.Text, I, Code);
     if code <> 0 then
        exit;
     if (strtoint(marca.Text) mod 12) = 0 then
     begin
          if  strtoint(Ancho.Text) > 1 then
          begin
              showmessage('Valor sale de rango de pantalla');
              Ancho.SetFocus;
              exit;
          end;
     end
     else
     begin
          if strtoint(marca.Text) mod 12 + strtoint(Ancho.Text) > 13 then
          begin
               showmessage('Valor sale de rango de pantalla');
               Ancho.SetFocus;
               exit;
          end;
    end;
   Prueba.Width:=66*strtoint(Ancho.Text);
   Prueba.Height:=66*strtoint(Alto.Text);
end;

procedure TFormParametrosEditarPantalla.AltoChange(Sender: TObject);
var
  I, Code: Integer;
begin
     Val(Alto.Text, I, Code);
     if code <> 0 then
        exit;
       if (strtoint(marca.Text) mod 12) = 0 then
       begin
            if (strtoint(marca.Text) div 12) + strtoint(Alto.Text) > 7 then
            begin
                 showmessage('Valor sale de rango de pantalla');
                 Alto.SetFocus;
                 exit;
            end;
       end
       else
       begin
            if (strtoint(marca.Text) div 12) + strtoint(Alto.Text) +1 > 7 then
            begin
                 showmessage('Valor sale de rango de pantalla');
                 Alto.SetFocus;
                 exit;
            end;
       end;
       Prueba.Width:=66*strtoint(Ancho.Text);
       Prueba.Height:=66*strtoint(Alto.Text);
end;

procedure TFormParametrosEditarPantalla.CBFuncionChange(Sender: TObject);
var
i:string;
begin
Qlee.SQL.Clear;
Qlee.SQL.Add('select * from funcion where descripcion="'+CBFuncion.Text+'"');
Qlee.open;
     if Qlee.FieldByName('id_funcion').value='7' then
     begin
          cbValor.Clear;
          LlenarCombo(cbValor,'Tipo_docto','Documento');
          CBValor.Style:=csDropDownList;
     end
     else
     if Qlee.FieldByName('id_funcion').value='9' then
     begin
         cbValor.Clear;
         LlenarCombo(cbValor,'Pantalla','Nombre');
         CBValor.Style:=csDropDownList;
     end
     else
     if Qlee.FieldByName('id_funcion').value='8' then
     begin
          cbValor.Clear;
          LlenarCombo(cbValor,'familia','descripcion');
          CBValor.Style:=csDropDownList;
     end
     else
     if Qlee.FieldByName('id_funcion').value='2' then
     begin
          cbValor.Clear;
          LlenarCombo(cbValor,'Tipo_pago','descripcion');
          cbValor.Style:=csDropDownList;
     end
     else
     if Qlee.FieldByName('id_funcion').value='19' then
     begin
          cbValor.Clear;
          LlenarCombo(cbValor,'Tipo_docto','Documento');
          cbValor.Style:=csDropDownList;
     end
     else
     begin
         cbValor.Clear;
         cbValor.Style:=csDropDown;
     end;
end;

procedure TFormParametrosEditarPantalla.CBposicionChange(Sender: TObject);
begin
   if CBposicion.Text ='Izquierda' then
   begin
      Prueba.Layout:=blGlyphLeft
   end;
   if CBposicion.Text ='Derecha' then
   begin
      Prueba.Layout:=blGlyphRight;
   end;
   if CBposicion.Text ='Arriba' then
   begin
      Prueba.Layout:= blGlyphTop;
   end;
   if CBposicion.Text ='Abajo' then
   begin
      Prueba.Layout:= blGlyphBottom;
   end;
end;




procedure TFormParametrosEditarPantalla.Button2Click(Sender: TObject);
begin
Application.HelpJump('confguraci_n_pantalla');
end;

end.
