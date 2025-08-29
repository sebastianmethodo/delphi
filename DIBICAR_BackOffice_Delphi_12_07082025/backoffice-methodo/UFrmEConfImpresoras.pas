unit UFrmEConfImpresoras;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls, CPortCtl,
  Vcl.DBLookup, Data.DB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmEConfImpresoras = class(TForm)
    GroupBox1: TGroupBox;
    Txt_Estado: TEdit;
    txt_nombre: TEdit;
    Label1: TLabel;
    LBL_Tipo: TLabel;
    Label3: TLabel;
    Label2: TLabel;
    Button1: TcxButton;
    Button2: TcxButton;
    tipo: TComComboBox;
    fuente_pdv: TComComboBox;
    fuente_tablet: TComComboBox;
    Label4: TLabel;
    txt_codigo: TEdit;
    Label5: TLabel;
    url_tablet: TEdit;
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure url_tabletKeyPress(Sender: TObject; var Key: Char);
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmEConfImpresoras: TFrmEConfImpresoras;

implementation

{$R *.dfm}

uses UFrmConfImpresoras, DmBD;

procedure TFrmEConfImpresoras.Button1Click(Sender: TObject);
var
s,mensaje,url:string;
begin

if txt_nombre.Text='' then
begin
  Application.Title:='Aviso';
  showmessage('Nombre de impresora no es válido');
  exit;
end;

if tipo.Text='' then
 tipo.Text:='0';

if fuente_tablet.Text='' then
   fuente_tablet.Text:='0';

if fuente_pdv.Text='' then
   fuente_pdv.Text:='0';
url:=QuotedStr(StringReplace(url_tablet.Text,'\','\\',[rfReplaceAll, rfIgnoreCase]));
s:='select nombre from impresora where nombre='''+txt_nombre.Text+''' and id_impresora<>'+txt_codigo.Text;
 ModuloBD.qSS_q1.Close;
 ModuloBD.qSS_Q1.SQL.Clear;
 ModuloBD.qSS_Q1.SQL.Add(s);
 ModuloBD.qSS_Q1.Open;

if ModuloBD.qSS_Q1.eof then
Begin
 if Txt_Estado.Text='Editar' then
  begin
   s:='Update impresora set comanda_tablet='+fuente_tablet.Text+','
   +'comanda='+fuente_PDV.Text+',nombre='''+UpperCase(txt_nombre.Text)+''',tipo='+tipo.Text+',nombre_tablet='+url
   +' where id_impresora='+txt_codigo.Text;
   ModuloBD.qSS_Q1.Close;
   ModuloBD.qSS_Q1.SQL.Clear;
   ModuloBD.qSS_Q1.SQL.Add(s);
   ModuloBD.qSS_Q1.ExecSQL;
   Application.Title:='Aviso';
   ShowMessage('Datos Actualizados');
   Button2.SetFocus;
  end
 else
  begin
   s:='insert into impresora (comanda,comanda_tablet,nombre,tipo,id_impresora,nombre_tablet)values'
    +'('+fuente_pdv.Text+','+fuente_tablet.Text+','''+txt_nombre.Text+''','+tipo.Text+','+txt_codigo.Text+','+url+')';
   ModuloBD.qSS_Q1.Close;
   ModuloBD.qSS_Q1.SQL.Clear;
   ModuloBD.qSS_Q1.SQL.Add(s);
   ModuloBD.qSS_Q1.ExecSQL;
   Button2.SetFocus;

        Application.Title:='Aviso';
      if MessageDlg('¿Desea agregar una nueva impresora?',mtConfirmation, [mbYes, mbNo], 0) = mrNo then begin
             Button2.Click;
            end;
             txt_nombre.Text:='';
             tipo.Text:='0';
             fuente_pdv.Text:='0';
             fuente_tablet.Text:='0';
             tipo.Text:='7';
                    ModuloBD.qSS_Q1.Close;
                    ModuloBD.qSS_Q1.sql.Clear;
                    ModuloBD.qSS_Q1.SQL.Add('select max(id_impresora) as codigo from impresora');
                try
                   ModuloBD.qSS_Q1.Open;
                   txt_codigo.Text:=IntToStr(ModuloBD.qSS_Q1.FieldByName('codigo').AsInteger+1);
               Except
                 begin
                   Application.Title:='Aviso';
                   ShowMessage('Error al obtner ultimo Codigo Impresora');
                   Button2.Click;

                  end;
             txt_nombre.Text:='';
             tipo.Text:='0';
             fuente_pdv.Text:='0';
             fuente_tablet.Text:='0';
             tipo.Text:='7';
        end;
  end;

  FrmconfImpresoras.qSS_Query1.Close;
  FrmconfImpresoras.qSS_Query1.open;

 End
Else
 begin
   Application.Title:='Aviso';
   ShowMessage('La impresora ya existe');
   txt_nombre.Text:=UpperCase(txt_nombre.Text)+'1';
   exit;
 end;
end;

procedure TFrmEConfImpresoras.Button2Click(Sender: TObject);
begin
  Close;
end;

procedure TFrmEConfImpresoras.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
   If not (key in ['0'..'9',chr(8),'_','-','A'..'Z','a'..'z']) then
          key:=chr(0);
end;

procedure TFrmEConfImpresoras.FormCreate(Sender: TObject);
var
i,ii:integer;
begin

tipo.items.add('0');
tipo.items.add('1');
tipo.items.add('2');
tipo.items.add('3');
tipo.items.add('4');
tipo.items.add('5');
tipo.items.add('6');
tipo.items.add('7');
tipo.items.add('8');
tipo.items.add('9');
tipo.items.add('10');
tipo.items.add('12');
tipo.items.add('13');
tipo.items.add('21');

for i:=0 to 21 do
begin
    fuente_pdv.items.add(inttoStr(i));
end;

for ii:=0 to 21 do
begin
    fuente_tablet.items.add(inttoStr(ii));
end;

end;

procedure TFrmEConfImpresoras.url_tabletKeyPress(Sender: TObject;
  var Key: Char);
begin
   If not (key in ['0'..'9',chr(8),'_','-','A'..'Z','a'..'z','.','/','\']) then
          key:=chr(0);
end;

end.
