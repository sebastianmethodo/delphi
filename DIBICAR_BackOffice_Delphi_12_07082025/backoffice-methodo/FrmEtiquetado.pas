unit FrmEtiquetado;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.DBCtrls, Vcl.ComCtrls,
  Vcl.Imaging.pngimage, Vcl.ExtCtrls, Data.DB, BaseGrid, AdvGrid,printers,WinSpool,
  shared;

type
  TUFrmEtiquetado = class(TForm)
    produccion: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label16: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    fecha_elab: TDateTimePicker;
    dias_elab: TEdit;
    procesar: TButton;
    CBXalmacena: TDBLookupComboBox;
    Edit1: TEdit;
    CheckBox1: TCheckBox;
    Edit2: TEdit;
    articulo: TDataSource;
    Bodega: TDataSource;
    Almacenamiento: TDataSource;
    cantidad: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    cbxarticulos: TDBLookupComboBox;
    Label10: TLabel;
    cbxbodegas: TDBLookupComboBox;
    Label7: TLabel;
    GroupBox3: TGroupBox;
    Memo2: TMemo;
    Image2: TImage;
    Image1: TImage;
    Button1: TButton;
    procedure procesarClick(Sender: TObject);
    procedure CBXalmacenaClick(Sender: TObject);
    procedure cbxarticulosClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
    procedure cantidadKeyPress(Sender: TObject; var Key: Char);
    procedure imprimeetiqueta;
    procedure Button1Click(Sender: TObject);

   // procedure imprimeetiqueta;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  UFrmEtiquetado: TUFrmEtiquetado;
  fechav,fechae,dias,fecha,fecha_ven,folio,art,tipo_elab,abre,f_elab,s,bodegaa:string;
i,cantidadET:integer;
implementation

{$R *.dfm}

uses
 main, DmBD;

procedure TUFrmEtiquetado.Button1Click(Sender: TObject);
begin
     UfrmEtiquetado.Close;
end;

procedure TUFrmEtiquetado.cantidadKeyPress(Sender: TObject; var Key: Char);
begin
if not( key in ['0'..'9',#8,#13]) then
   begin
      key := #0;
      beep;
   end;
end;

procedure TUFrmEtiquetado.CBXalmacenaClick(Sender: TObject);
var
s1,almacenaje:string;
begin
   almacenaje:=uppercase(CBXalmacena.Text);
  if cbxarticulos.Text='' then
     begin
        showmessage ('debe seleccionar articulo');
        cbxarticulos.SetFocus;
        exit;
     end;

    s1:='select *from articulo where id_articulo='''+inttostr(cbxarticulos.KeyValue)+'''';
    ModuloBD.qSS_Q1.Close;
    ModuloBD.qSS_Q1.SQL.Clear;
    ModuloBD.qSS_Q1.SQL.Add(s1);
    ModuloBD.qSS_Q1.open;

  if almacenaje='REFRIGERADO' then
    begin
     almacenaje:=ModuloBD.qSS_q1.FieldByName('dias_refrigerado').AsString;
    end
  else if almacenaje='CONGELADO' then
     begin
     almacenaje:=ModuloBD.qSS_q1.FieldByName('dias_congelacion').AsString;
    end
  else if almacenaje='SECO' then
     begin
     almacenaje:=ModuloBD.qSS_q1.FieldByName('dias_seco').AsString;
     end
  else
  begin
     almacenaje:='0';
  end;
  dias_elab.Text:=almacenaje;
  almacenaje:='0';
end;

procedure TUFrmEtiquetado.cbxarticulosClick(Sender: TObject);
var
s:string;
begin
cbxalmacena.KeyValue:='';
dias_elab.Text:='0';

s:='select cu.id_unid_compra,cu.id_unid_inventario,cu.id_unid_receta, un.nombre as nombre, ar.nombre as nombrear '
+' from conversion_unid cu, '
+'unidad un, articulo ar where cu.id_articulo='''+inttostr(cbxarticulos.keyvalue)+''' and '
+'ar.id_articulo=cu.id_articulo and cu.id_unid_inventario=un.id_unidad';
ModuloBD.qSS_Q1.close;
ModuloBD.qSS_Q1.SQL.Clear;
ModuloBD.qSS_Q1.SQL.Add(s);
ModuloBD.qSS_Q1.Open;

label6.Caption:=ModuloBD.qSS_Q1.FieldByName('nombre').AsString;
label8.Caption:=ModuloBD.qSS_Q1.FieldByName('nombrear').AsString;
label1.Caption:=ModuloBD.qSS_Q1.FieldByName('nombre').AsString;
end;

procedure TUFrmEtiquetado.CheckBox1Click(Sender: TObject);
begin
  if CheckBox1.Checked=True then
   begin
    edit2.Visible:=True;
    edit2.Text:='1';
    label1.Visible:=True;
   end
  else if CheckBox1.Checked=False then
   Begin
     edit2.Visible:=False;
     edit2.Text:='';
     label1.Visible:=False;
   End;
end;

procedure TUFrmEtiquetado.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
if not( key in ['0'..'9',#8,#13]) then
   begin
      key := #0;
      beep;
   end;
end;

procedure TUFrmEtiquetado.FormCreate(Sender: TObject);
begin
  fecha_elab.Date:=now;
end;

procedure TUFrmEtiquetado.procesarClick(Sender: TObject);
begin
if cbxbodegas.Text='' then
   begin
     showmessage ('Debe bodega de almacenaje');
     cbxbodegas.SetFocus;
     exit;
   end;

if (CBXalmacena.Text='') or (cbxarticulos.Text='') then
    begin
      showmessage ('Debe seleccionar almacenaje y articulo');
      cbxarticulos.SetFocus;
      exit;
    end;

if (edit2.Text='') and (checkbox1.Checked=True)  then
   begin
      showmessage ('Cantidad para etiqueta no es valida');
      edit2.SetFocus;
      exit;
    end
   else if (edit2.Text='0') and (checkbox1.Checked=True) then
    begin
      showmessage ('Cantidad para etiqueta debe ser mayor a 0');
      edit2.SetFocus;
      exit;
    end;

  FormatSettings.ShortDateFormat:='YYYY-MM-DD';
  fechae:= DateTimeToStr(fecha_elab.Date);
  dias:=dias_elab.Text;
  fechav:= datetimeTostr(fecha_elab.Date+strtoint(dias));
  FormatSettings.ShortDateFormat:='YYYY-MM-DD';
  fecha:=DateTimeToStr(fecha_elab.Date);
  fecha_ven:=datetimeTostr(fecha_elab.Date+strtoint(dias));
  folio:=cantidad.text;
  art:=inttostr(cbxarticulos.keyvalue);
  tipo_elab:=inttostr(cbxalmacena.KeyValue);
  bodegaa:=inttostr(cbxbodegas.Keyvalue);
  abre:=uppercase(copy(cbxalmacena.Text,1,1));
  i:=strtoint(edit1.Text);
  f_elab:=datetostr(fecha_elab.Date);

if i<0 then
   begin
     showmessage ('La cantidad de etiquetas no puedes ser cero');
     exit;
   end;

 if abre='C' then
   begin
    abre:='CONGELADO -10°a-18°';
   end
 else if abre='C' then
   begin
    abre:='REFRIGERADO 0°a5°';
   end
 else if abre='S' then
   begin
    abre:='SECO 8 a 15°';
   end;

if procesar.Caption='&REIMPRIMIR' then
 begin
    imprimeetiqueta;
    procesar.Caption:='&IMPRIMIR';
    exit;
 end;

 s:='select id_articulo,folio_produccion,tipo_elaboracion from almacenamiento where '
  +'folio_produccion='''+folio+''' and tipo_elaboracion='+tipo_elab+' and id_articulo='+art+' ';
  ModuloBD.qSS_Q1.Close;
  ModuloBD.qSS_Q1.SQL.Clear;
  ModuloBD.qSS_Q1.SQL.Add(s);
  ModuloBD.qSS_Q1.open;

  if ModuloBD.qSS_Q1.eof=False then
    begin
      memo2.Clear;
      memo2.Lines.Add('La etiqueta para el articulo '+label8.caption);
      memo2.Lines.Add('Folio '+Folio);
      memo2.Lines.Add('ya ha sido impresa.....');
      image2.Visible:=False;
      image1.Visible:=True;
      procesar.Caption:='&REIMPRIMIR';
      exit;
    end
  else
    begin
     s:='insert into almacenamiento (id_articulo,id_bodega,folio_produccion,tipo_elaboracion,fecha_congelacion, '
       +'fecha_vencimiento,cantidad,fecha_elaboracion) '
       +'values ('+art+','''+bodegaa+''','''+folio+''','''+tipo_elab+''','''+fecha+''','''+fecha_ven+''','
       +''''+edit2.Text+''','''+f_elab+''')';
      ModuloBD.qSS_Q1.Close;
      ModuloBD.qSS_Q1.SQL.Clear;
      ModuloBD.qSS_Q1.SQL.Add(s);
      ModuloBD.qSS_Q1.ExecSQL;

      FormatSettings.ShortDateFormat:='YYYY-MM-DD';
      memo2.Clear;
      memo2.Lines.Add('    Articulo : '+label8.Caption);
      memo2.Lines.Add('    Fecha Elaboracion : '+fechae);
      memo2.Lines.Add('    Fecha vencimiento : '+fechav);
      memo2.Lines.Add('    Proceso :  '+cbxalmacena.Text);
      memo2.Lines.Add('    Cantidad : '+edit2.Text+' '+label1.Caption);
      memo2.Lines.Add('    Cantidad de etiquetas: '+inttostr(i));
      memo2.Lines.Add('');
      memo2.Lines.Add('Imprimiendo etiqueta..... ');
      edit1.Text:='1';
      imprimeetiqueta;
    end;
end;

procedure TUfrmEtiquetado.imprimeetiqueta;
var
PrintIdx,PrintHeight,dias,PtrCuenta:integer;
begin
    while i>0 do
      begin
        PtrCuenta:=LocalPrintIdx('ETIQUETA');
        PrintHeight:=14;
        Printer.Canvas.Font.Style:=[fsBold];
        Printer.printerindex:=PtrCuenta;
        Printer.BeginDoc;
        PrintIdx:=2;
        Printer.Canvas.Font.Size:=7;
        Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'    '+label8.Caption);
        PrintIdx:=PrintIdx+2;
        Printer.Canvas.Font.Style:=[];
        Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,''+LOCALETIQUETA);
        PrintIdx:=PrintIdx+2;
        Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'Almacenaje :  '+cbxalmacena.Text+ '  '+edit2.Text+' '+label1.Caption);
        PrintIdx:=PrintIdx+2;
        Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'Folio : '+folio);
        PrintIdx:=PrintIdx+2;
        Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'Usuario : '+NOMBRE_USUARIO);
        PrintIdx:=PrintIdx+2;
        Printer.Canvas.Font.Style:=[fsBold];
        Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'Elab:'+fechae+' Venc:'+fechav);
        PrintIdx:=PrintIdx+2;
        Printer.Canvas.Font.Size:=11;
        Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,''+abre);
        PrintIdx:=PrintIdx+2;
        Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,'');
        Printer.EndDoc;
        i:=i-1;
        image1.Visible:=False;
        image2.Visible:=True;
        end;
end;
end.
