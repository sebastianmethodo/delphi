unit FrmEcongelados;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Grids, AdvObj,
  BaseGrid, AdvGrid, Vcl.Buttons,shared, Vcl.ExtCtrls, Data.DB, printers, WinSpool,
  Vcl.Imaging.pngimage, AdvUtil;

type
  TUfrmCongelados = class(TForm)
    Panel1: TPanel;
    Borrar: TBitBtn;
    GEC: TAdvStringGrid;
    RadioGroup1: TRadioGroup;
    RadioButton2: TRadioButton;
    RadioButton3: TRadioButton;
    RadioButton1: TRadioButton;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Label1: TLabel;
    Label3: TLabel;
    btnimprimir: TBitBtn;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Edit1: TEdit;
    imprime_et: TCheckBox;
    Image1: TImage;
    Image2: TImage;
    BtnSalir: TBitBtn;
    procedure BtnSalirClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure valoresgrilla;
    procedure GECSelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure GECDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure RadioButton2Click(Sender: TObject);
    procedure RadioButton3Click(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure limpiagrillas;
    procedure btnimprimirClick(Sender: TObject);
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
    procedure Edit1Exit(Sender: TObject);
    procedure cambiar_estado;

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  UfrmCongelados: TUfrmCongelados;
  falmacenaje:string;
  folio:string;

implementation

uses main, DmBD;//ModuloBD;
{$R *.dfm}
var
articulo:string;

procedure TUfrmCongelados.btnimprimirClick(Sender: TObject);
var
i,PrintIdx,PrintHeight,dias,PtrCuenta:integer;
fecha, fecha_ven:string;
begin
i:=strtoint(edit1.Text);

if (i=0) or (edit1.Text='') then
  begin
   showmessage ('La cantidad de etiquetas debe ser mayor a 0');
   edit1.Text:='1';
   exit;
  end;

if articulo='' then
  begin
   showmessage ('Debe seleccionar un articulo');
   image1.Visible:=True;
   image2.Visible:=False;
   exit;
  end;

if imprime_et.Checked=True then
   begin
while i>0 do
     begin
        PtrCuenta:=LocalPrintIdx('ETIQUETA');
        PrintHeight:=14;
        Printer.Canvas.Font.Style:=[fsBold];
        Printer.printerindex:=PtrCuenta;
        Printer.BeginDoc;
        PrintIdx:=1;
        Printer.Canvas.Font.Size:=7;
        PrintIdx:=PrintIdx+2;
        Printer.Canvas.Font.Style:=[];
        Printer.Canvas.Font.Style:=[fsBold];
        Printer.Canvas.Font.Size:=7;
        Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,' DESCONGELAMIENTO');
        PrintIdx:=PrintIdx+2;
        Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,' 0° a 5° [_]     Folio '+GEC.Cells[0,GEC.Row]);
        Printer.Canvas.Font.Size:=7;
        PrintIdx:=PrintIdx+2;
        Printer.Canvas.Font.Style:=[fsBold];
        Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,' Desc: '+label5.Caption);
        PrintIdx:=PrintIdx+2;
        Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,' Venc: '+label9.Caption);
        PrintIdx:=PrintIdx+3;
        Printer.Canvas.Font.Size:=6;
        Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,' *No perder cadena de frio');
        PrintIdx:=PrintIdx+2;
        Printer.Canvas.TextOut(0, PrintIdx*PrintHeight,' Descongelar entre 0° y 5°');
        printer.EndDoc;
        i:=i-1;
   end;
end;
  limpiagrillas;
  cambiar_estado;
  valoresgrilla;
  articulo:='';
  image2.Visible:=True;
end;

procedure TUfrmCongelados.BtnSalirClick(Sender: TObject);
var
s:string;
begin
 s:=habilita_campos;
     PQueryADO(ModuloBD.qSS_QCierraFn,s,'e','');
     UfrmCongelados.Close;
end;

procedure TUfrmCongelados.Edit1Exit(Sender: TObject);
begin
if (edit1.Text='') then
   edit1.Text:='1';
end;

procedure TUfrmCongelados.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
if not( key in ['0'..'9',#8,#13]) then
   begin
      key := #0;
      beep;
   end;
end;

procedure TUfrmCongelados.limpiagrillas;
var
x1: integer;
begin
For x1:= 1 to GEC.RowCount do begin
    GEC.Rows[x1].Clear;
  end;
label4.Caption:='';
label5.Caption:='';
label6.Caption:='';
label7.Caption:='';
label9.Caption:='';
groupbox1.Caption:='Impresion etiqueta folio';
end;

procedure TUfrmCongelados.FormActivate(Sender: TObject);
begin
falmacenaje:='';
valoresgrilla;
imprime_et.Checked:=true;
end;

procedure TUfrmCongelados.GECDblClickCell(Sender: TObject; ARow, ACol: Integer);
var
s:string;
f:integer;
fecha:Tdatetime;
begin
   GroupBox1.Caption:='Impresion etiqueta folio '+GEC.Cells[0,GEC.Row];
   label4.Caption:=GEC.Cells[2,GEC.Row]+'   '+GEC.Cells[3,GEC.Row];
   articulo:= GEC.Cells[1,GEC.Row];
   folio:=GEC.Cells[0,GEC.Row];

 s:='select dias_descongelacion from articulo where id_articulo='''+articulo+''' ' ;
 ModuloBD.qSS_Q.SQL.Clear;
 ModuloBD.qSS_Q.Close;
 ModuloBD.qSS_Q.SQL.Add(s);
 ModuloBD.qSS_Q.Open;
 f:=strtoint(ModuloBD.qSS_q.FieldByName('dias_descongelacion').AsString);
 FormatSettings.ShortDateFormat:='YYYY-MM-DD';
 fecha:=now;
 s:=dateTostr(fecha+f);
 label9.Caption:=s;
 label6.Caption:=inttostr(f);
 label5.caption:=datetostr(fecha);
 btnimprimir.Enabled:=True;
 image1.Visible:=False;
 image2.Visible:=False;
end;

procedure TUfrmCongelados.GECSelectCell(Sender: TObject; ACol, ARow: Integer;
  var CanSelect: Boolean);
begin
   showmessage(''+GEC.Cells[0,GEC.Row])
end;

procedure TUfrmCongelados.RadioButton1Click(Sender: TObject);
begin
  limpiagrillas;
  ModuloBD.qSS_Q.SQL.CLEAR;
  articulo:='';
  falmacenaje:=radiobutton1.Caption;
  falmacenaje:='and el.descripcion_elab='''+falmacenaje+'''';
  valoresgrilla;
end;

procedure TUfrmCongelados.RadioButton2Click(Sender: TObject);
begin
  limpiagrillas;
  articulo:='';
  ModuloBD.qSS_Q.SQL.CLEAR;
  falmacenaje:=radiobutton2.Caption;
  falmacenaje:='and el.descripcion_elab='''+falmacenaje+'''';
  valoresgrilla;
end;

procedure TUfrmCongelados.RadioButton3Click(Sender: TObject);
begin
  limpiagrillas;
  ModuloBD.qSS_Q.SQL.CLEAR;
  articulo:='';
  falmacenaje:=radiobutton3.Caption;
  falmacenaje:='and el.descripcion_elab='''+falmacenaje+'''';
  valoresgrilla;
end;

procedure TUfrmCongelados.ValoresGrilla;
var
s:string;
j:integer;
begin
  GEC.Cells[0,0]:='FOLIO';
  GEC.Cells[1,0]:='ID ARTICULO';
  GEC.Cells[2,0]:='NOMBRE ARTICULO';
  GEC.Cells[3,0]:='UNIDAD';
  GEC.Cells[4,0]:='FECHA CONGELAMIENTO';
  GEC.Cells[5,0]:='DIAS DESCONGELAMIENTO';
  GEC.Cells[6,0]:='DIAS CONGELADOS';
  GEC.ColWidths[0]:=60;
  GEC.ColWidths[1]:=85;
  GEC.ColWidths[2]:=200;
  GEC.ColWidths[3]:=65;
  GEC.ColWidths[4]:=150;
  GEC.ColWidths[5]:=150;
  GEC.ColWidths[6]:=150;

 s:='select al.folio_produccion as folio,ar.id_articulo as articulo, ar.nombre as nombre,'
 +'al.fecha_congelacion as fc,ar.dias_descongelacion as fd,ar.dias_congelacion as dc, un.nombre as uni from'
 +' conversion_unid cu,unidad un, articulo ar, almacenamiento al, estado_elaboracion el where '
 +'ar.id_Articulo=al.id_articulo and el.id_elaboracion=al.tipo_elaboracion and un.id_unidad=cu.id_unid_inventario '
 +'and cu.id_articulo=ar.id_articulo '+falmacenaje+' order by folio asc ' ;
 ModuloBD.qSS_Q.Close;
 ModuloBD.qSS_Q.SQL.Clear;
 ModuloBD.qSS_Q.SQL.Add(s);
 ModuloBD.qSS_Q.Open;

 j:=1;
while not ModuloBD.qSS_Q.Eof do begin
          GEC.Cells[0,j]:=ModuloBD.qSS_Q.FieldByName('folio').AsString;
          GEC.Cells[1,j]:=ModuloBD.qSS_Q.FieldByName('articulo').AsString;
          GEC.Cells[2,j]:=ModuloBD.qSS_Q.FieldByName('nombre').AsString;
          GEC.Cells[3,j]:=ModuloBD.qSS_Q.FieldByName('uni').AsString;
          GEC.Cells[4,j]:=ModuloBD.qSS_Q.FieldByName('fc').AsString;
          GEC.Cells[5,j]:=ModuloBD.qSS_Q.FieldByName('fd').AsString;
          GEC.Cells[6,j]:=ModuloBD.qSS_Q.FieldByName('dc').AsString;
          GEC.RowCount:=GEC.RowCount+1;
          ModuloBD.qSS_Q.Next;
          j:=j+1;
 end;
end;

procedure TUfrmCongelados.cambiar_estado;
var
s:string;
begin
 s:='update almacenamiento set tipo_elaboracion=3 where id_articulo='''+articulo+''' and folio_produccion='''+folio+'''  '
 +' and tipo_elaboracion=2';
  ModuloBD.qSS_Q.Close;
  ModuloBD.qSS_Q.SQL.Clear;
  ModuloBD.qSS_Q.SQL.Add(s);
  ModuloBD.qSS_Q.ExecSQL;
end;
end.
