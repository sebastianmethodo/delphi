unit UfrmCentro_Entrega_New;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Data.DB, cxGraphics,
  dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmCentro_Entrega_New = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    Button1: TcxButton;
    Button2: TcxButton;
    txt_estado: TEdit;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmCentro_Entrega_New: TFrmCentro_Entrega_New;

implementation

{$R *.dfm}
uses
UFrmCentroEntrega, DmBD;

procedure TFrmCentro_Entrega_New.Button1Click(Sender: TObject);
var
  sql:string;
begin

 if edit2.Text='' then
   begin
     Application.Title:='Aviso';
     ShowMessage('Ocurrio un error vuleva a intentarlo');
     exit;
   end;

 if edit1.Text='' then
  begin
   ShowMessage('Debe ingresar Centro entrega');
   exit;
  end;


  sql:='select descripcion from centro_entrega where descripcion='''+edit1.Text+'''';
     ModuloBD.qSS_QId_Centro.Close;
     ModuloBD.qSS_QId_Centro.SQL.Clear;
     ModuloBD.qSS_QId_Centro.SQL.Add(sql);
     ModuloBD.qSS_QId_Centro.Open;

     if not ModuloBD.qSS_QId_Centro.Eof then
       begin
           ShowMessage('Centro entrega ya existe');
           exit;
       end;

if txt_estado.Text='Nuevo' then
begin

sql:='select descripcion from centro_entrega where descripcion='''+Uppercase(edit1.Text)+'''';
     ModuloBD.qSS_QId_Centro.Close;
     ModuloBD.qSS_QId_Centro.SQL.Clear;
     ModuloBD.qSS_QId_Centro.SQL.Add(sql);
     ModuloBD.qSS_QId_Centro.Open;

     if not ModuloBD.qSS_QId_Centro.Eof then
       begin
           ShowMessage('Centro entrega ya existe');
           Edit1.Text:='';
           exit;
       end;


sql:='Insert into centro_entrega (descripcion) '
     +' values ('''+Uppercase(edit1.Text)+''')';
     ModuloBD.qSS_QId_Centro.Close;
     ModuloBD.qSS_QId_Centro.SQL.Clear;
     ModuloBD.qSS_QId_Centro.SQL.Add(sql);

end;
if txt_estado.Text='Editar' then
begin
 if edit2.Text='' then
   begin
     Application.Title:='Aviso';
     ShowMessage('Ocurrio un error vuelva a intentarlo');
     exit;
   end;

 if edit1.Text='' then
  begin
   ShowMessage('Debe ingresar Centro entrega');
   exit;
  end;


sql:='update centro_entrega set descripcion='''+Uppercase(edit1.text)+''' where id_centroentrega='''+edit2.Text+'''';
     ModuloBD.qSS_QId_Centro.Close;
     ModuloBD.qSS_QId_Centro.SQL.Clear;
     ModuloBD.qSS_QId_Centro.SQL.Add(sql);
end;

try
  ModuloBD.qSS_QId_Centro.ExecSQL;
  ShowMessage('Datos Actualizados');
  FmrCentroEntrega.qSS_QCEntrega.Close;
  FmrCentroEntrega.qSS_QCEntrega.Open;
  close;
 except
   ShowMessage('Ocurrio Un error');
   exit;
   close;
end;


end;

procedure TFrmCentro_Entrega_New.Button2Click(Sender: TObject);
begin
  close;
end;

end.
