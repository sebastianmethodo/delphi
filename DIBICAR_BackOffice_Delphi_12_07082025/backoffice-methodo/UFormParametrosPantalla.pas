unit UFormParametrosPantalla;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtDlgs, Buttons, Db, DBTables;

type
  TFormParametrosPantalla = class(TForm)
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
    OPBMP: TOpenPictureDialog;
    DFont: TFontDialog;
    CBposicion: TComboBox;
    Valor: TComboBox;
    marca: TEdit;
    Borrar: TButton;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label1: TLabel;
    Qlee: TQuery;
    Button2: TButton;
    procedure FormActivate(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure AceptarClick(Sender: TObject);
    procedure CancelarClick(Sender: TObject);
    procedure CambiarBMPClick(Sender: TObject);
    procedure FontClick(Sender: TObject);

    procedure CBFuncionChange(Sender: TObject);
    procedure AnchoChange(Sender: TObject);
    procedure AltoChange(Sender: TObject);
    procedure CBposicionChange(Sender: TObject);
    procedure EtiquetaChange(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
  Funcion,ValorAnt:string;
 { Public declarations }
  end;

var
  FormParametrosPantalla: TFormParametrosPantalla;

implementation

uses DmBD, UFormConfigPantalla;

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

procedure TFormParametrosPantalla.FormActivate(Sender: TObject);
begin
CBFuncion.Text:='';
FormConfigPantalla.marca.text:='0';
CBposicion.Text:='';
Qlee.sql.clear;
Qlee.sql.add('select * from funcion where descripcion='+chr(39)+funcion+chr(39));
qlee.open;

     if  qlee.FieldByName('id_funcion').value='9' then
     begin

         CBFuncion.ItemIndex:=CBFuncion.Items.indexof(funcion);
         Valor.Clear;
         LlenarCombo(Valor,'Pantalla','Nombre');
         Valor.Style:=csDropDownList;
         Valor.ItemIndex:=Valor.Items.indexof(ValorAnt);
     end
     else
     if qlee.FieldByName('id_funcion').value='8' then
     begin
          CBFuncion.ItemIndex:=CBFuncion.Items.indexof(funcion);
          Valor.Clear;
          LlenarCombo(Valor,'familia','descripcion');
          Valor.Style:=csDropDownList;
          Valor.ItemIndex:=Valor.Items.indexof(ValorAnt);
     end
     else
     if qlee.FieldByName('id_funcion').value='3' then
     begin
          CBFuncion.ItemIndex:=CBFuncion.Items.indexof(funcion);
          Valor.Clear;
          LlenarCombo(Valor,'Tipo_pago where factor=5 ','descripcion');
          Valor.Style:=csDropDownList;
          Valor.ItemIndex:=Valor.Items.indexof(ValorAnt);
     end
     else
     if Qlee.FieldByName('id_funcion').value='2' then
     begin
          CBFuncion.ItemIndex:=CBFuncion.Items.indexof(funcion);
          Valor.Clear;
          LlenarCombo(Valor,'Tipo_pago where factor<>5 ','descripcion');
          Valor.Style:=csDropDownList;
          Valor.ItemIndex:=Valor.Items.indexof(ValorAnt);
     end
     else
     if qlee.FieldByName('id_funcion').value='19' then
     begin
          CBFuncion.ItemIndex:=CBFuncion.Items.indexof(funcion);
          Valor.Clear;
          LlenarCombo(Valor,'Tipo_docto','documento');
          Valor.Style:=csDropDownList;
          Valor.ItemIndex:=Valor.Items.indexof(ValorAnt);
     end
     else
     begin
         Valor.Clear;
         Valor.Style:=csDropDown;
     end;

DFont.Font.Size:=8;
DFont.Font.Style:=[];
end;

procedure TFormParametrosPantalla.FormCreate(Sender: TObject);
begin
LlenarCombo(Cbfuncion,'Funcion','descripcion');
CBFuncion.Text:='';
Cbfuncion.Style:=csDropDownList;
CBposicion.items.add('Izquierda');
CBposicion.items.add('Derecha');
CBposicion.items.add('Arriba');
CBposicion.items.add('Abajo');
OPBMP.FileName:='';
end;

procedure TFormParametrosPantalla.AceptarClick(Sender: TObject);
var boton:array[1..72] of tbutton;
var i,code:integer;
begin
Qlee.SQL.Clear;
Qlee.SQL.Add('select * from funcion where descripcion='+chr(39)+CBFuncion.Text+chr(39));
Qlee.open;

     if (Qlee.FieldByName('id_funcion').value ='9') then
     begin
          if  (valor.Text ='' ) then
          begin
             showmessage('Elija una pantalla');
             Valor.SetFocus;
             exit;
          end
          else
          begin
               Qlee.sql.Clear;
               Qlee.sql.Add('select * from pantalla where Nombre='
               + char(39) + Valor.Text + char(39));
               Qlee.open;
               if Qlee.RecordCount = 0 then
               begin
                    showmessage('Elija una pantalla');
                    Valor.SetFocus;
                    exit;
               end;
          end;
     end
     else
         if (Qlee.FieldByName('id_funcion').value ='8') then
         begin
         if  (valor.Text ='' ) then
          begin
             showmessage('Elija una familia');
             Valor.SetFocus;
             exit;
          end
          else
          begin
               Qlee.sql.Clear;
               Qlee.sql.Add('select * from familia where descripcion ='
               + char(39) + Valor.Text + char(39));
               Qlee.open;
               if Qlee.RecordCount = 0 then
               begin
                    showmessage('Elija una familia');
                    Valor.SetFocus;
                    exit;
               end;
          end;
         end
     else
         if  (Qlee.FieldByName('id_funcion').value='19' ) then
         begin
              if (valor.text='') then
              begin
                       showmessage('Valor debe ser un Tipo de Documento');
                       Valor.SetFocus;
                       exit;
              end;
         end
         else
     if (Qlee.FieldByName('id_funcion').value ='3') then
         begin
         if  (valor.Text ='' ) then
          begin
             showmessage('Elija un Descuento');
             Valor.SetFocus;
             exit;
          end
          else
          begin
               Qlee.sql.Clear;
               Qlee.sql.Add('select * from tipo_pago where descripcion ='
               + char(39) + Valor.Text + char(39));
               Qlee.open;
               if Qlee.RecordCount = 0 then
               begin
                    showmessage('Elija una forma de pago');
                    Valor.SetFocus;
                    exit;
               end;
          end;
         end
         else
     if (Qlee.FieldByName('id_funcion').value ='2') then
         begin
         if  (valor.Text ='' ) then
          begin
             showmessage('Elija una forma de pago');
             Valor.SetFocus;
             exit;
          end
          else
          begin
               Qlee.sql.Clear;
               Qlee.sql.Add('select * from tipo_pago where descripcion ='
               + char(39) + Valor.Text + char(39));
               Qlee.open;
               if Qlee.RecordCount = 0 then
               begin
                    showmessage('Elija una forma de pago');
                    Valor.SetFocus;
                    exit;
               end;
          end;
         end
         else
         if  (valor.Text <>'' ) then
         begin
              Val(Valor.Text, i, Code);
              if code <> 0 then
              begin
                   if Qlee.FieldByName('id_funcion').value <> '0' then
                   begin
                       showmessage('Valor debe ser numero');
                       Valor.SetFocus;
                       exit;
                   end;
              end;
         end;

     FormConfigPantalla.marca.text:='1';
     modalresult:=1;
     Qlee.close;


end;

procedure TFormParametrosPantalla.CancelarClick(Sender: TObject);
begin
CBFuncion.ItemIndex:=-1;
ModalResult:=1;
Qlee.close;
end;

procedure TFormParametrosPantalla.CambiarBMPClick(Sender: TObject);
begin
     OPBMP.Execute;
   if OPBMP.FileName <> '' then
   begin
        Prueba.Glyph.LoadFromFile(OPBMP.FileName);
   end;

end;

procedure TFormParametrosPantalla.FontClick(Sender: TObject);
begin
     DFont.Execute;
     Prueba.Font:=DFont.Font;
end;

procedure TFormParametrosPantalla.CBFuncionChange(Sender: TObject);
var i:string;
begin
Qlee.SQL.Clear;
Qlee.SQL.Add('select * from funcion where descripcion='+chr(39)+CBFuncion.Text+chr(39));
Qlee.open;
     if Qlee.FieldByName('id_funcion').value='9' then
     begin
         Valor.Clear;
         LlenarCombo(Valor,'Pantalla','Nombre');
         Valor.Style:=csDropDownList;
     end
     else
     if Qlee.FieldByName('id_funcion').value='8' then
     begin
          Valor.Clear;
          LlenarCombo(Valor,'familia','descripcion');
          Valor.Style:=csDropDownList;
     end
     else
     if Qlee.FieldByName('id_funcion').value='2' then
     begin
          Valor.Clear;
          LlenarCombo(Valor,'Tipo_pago where factor<>5 ','descripcion');
          Valor.Style:=csDropDownList;
     end
     else
     if Qlee.FieldByName('id_funcion').value='3' then
     begin
          Valor.Clear;
          LlenarCombo(Valor,'Tipo_pago where factor=5 ','descripcion');
          Valor.Style:=csDropDownList;
     end
     else
     if Qlee.FieldByName('id_funcion').value='19' then
     begin
          Valor.Clear;
          LlenarCombo(Valor,'Tipo_docto','Documento');
          Valor.Style:=csDropDownList;
     end
     else
     begin
         Valor.Clear;
         Valor.Style:=csDropDown;
     end;

end;

procedure TFormParametrosPantalla.AnchoChange(Sender: TObject);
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

procedure TFormParametrosPantalla.AltoChange(Sender: TObject);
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

procedure TFormParametrosPantalla.CBposicionChange(Sender: TObject);
begin
   if FormParametrosPantalla.CBposicion.Text ='Izquierda' then
   begin
      Prueba.Layout:=blGlyphLeft
   end;
   if FormParametrosPantalla.CBposicion.Text ='Derecha' then
   begin
      Prueba.Layout:=blGlyphRight;
   end;
   if FormParametrosPantalla.CBposicion.Text ='Arriba' then
   begin
      Prueba.Layout:= blGlyphTop;
   end;
   if FormParametrosPantalla.CBposicion.Text ='Abajo' then
   begin
      Prueba.Layout:= blGlyphBottom;
   end;
end;

procedure TFormParametrosPantalla.EtiquetaChange(Sender: TObject);
begin
Prueba.Caption:=Etiqueta.Text;
Prueba.Font.Style:=[];
end;


procedure TFormParametrosPantalla.BorrarClick(Sender: TObject);
var Dest:array[0..9] of Char;
begin
     CBFuncion.ItemIndex:=-1;
     Valor.ItemIndex:=-1;
     StrLCopy(Dest, Pchar(FormConfigPantalla.ActiveControl.name) , 8);
     FormConfigPantalla.QGuarda.sql.Clear;
     FormConfigPantalla.QGuarda.sql.Add('delete from detalle_pantalla where nombre ='
     + char(39) + 'P' + FormConfigPantalla.Id_pan.Text
     + 'B' + dest[6]+ dest[7] + char(39));
     FormConfigPantalla.QGuarda.ExecSQL;
     FormConfigPantalla.marca.Text:='2';
     modalresult:=1;


end;



procedure TFormParametrosPantalla.Button2Click(Sender: TObject);
begin
Application.HelpJump('confguraci_n_pantalla');
end;

end.
