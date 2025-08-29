unit UFrmDescuentoMonto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Data.DB, cxGraphics,
  dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmDescuentoMonto = class(TForm)
    accion: TGroupBox;
    Button1: TcxButton;
    Button2: TcxButton;
    Label1: TLabel;
    Label2: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    Id: TEdit;
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Edit2KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmDescuentoMonto: TFrmDescuentoMonto;

implementation

{$R *.dfm}
uses
FrmMantenerDescuentoCash, DmBD;

procedure TFrmDescuentoMonto.Button1Click(Sender: TObject);
var
sql:String;
begin

if Edit1.Text='' then
 begin
   Application.Title:='Aviso';
   ShowMessage('Debe ingresar descripcion');
   Edit1.SetFocus;
   Exit;
 end;

if Edit2.Text='' then
begin
  Application.Title:='Aviso';
  ShowMessage('Debe ingresar Monto');
  Edit2.SetFocus;
  Exit;
end;

if accion.Caption='NUEVO' then
  begin
      sql:='select descripcion from descuento_xmonto where descripcion='''+edit1.text+'''';
        ModuloBD.qSS_Q2.Close;
        ModuloBD.qSS_Q2.SQL.Clear;
        ModuloBD.qSS_Q2.SQL.Add(sql);
        ModuloBD.qSS_Q2.open;

        if not ModuloBD.qSS_Q2.Eof then
         begin
           Application.Title:='Aviso';
           showmessage ('El nombre para el descuento ya existe');
           Edit1.SetFocus;
           exit;
         end;

     sql:='Insert into descuento_xmonto (descripcion,monto) values ('''+edit1.text+''','''+Edit2.Text+''')';
        ModuloBD.qSS_Q2.Close;
        ModuloBD.qSS_Q2.SQL.Clear;
        ModuloBD.qSS_Q2.SQL.Add(sql);
        ModuloBD.qSS_Q2.ExecSQL;

     Application.Title:='Aviso';
      ShowMessage('Registro Ingresado');
  end
else
  begin

     sql:='select descripcion from descuento_xmonto where descripcion='''+edit1.text+''' and id<>'+id.Text;
        ModuloBD.qSS_Q2.Close;
        ModuloBD.qSS_Q2.SQL.Clear;
        ModuloBD.qSS_Q2.SQL.Add(sql);
        ModuloBD.qSS_Q2.open;

        if not ModuloBD.qSS_Q2.Eof then
         begin
           Application.Title:='Aviso';
           showmessage ('El nombre para el descuento ya existe');
           Edit1.SetFocus;
           exit;
         end;

     sql:='Update descuento_xmonto set descripcion='''+edit1.text+''',Monto='''+Edit2.Text+''' where id='+Id.Text;
        ModuloBD.qSS_Q2.Close;
        ModuloBD.qSS_Q2.SQL.Clear;
        ModuloBD.qSS_Q2.SQL.Add(sql);
        ModuloBD.qSS_Q2.ExecSQL;
     Application.Title:='Aviso';
      ShowMessage('Datos Actualizados');
end;

UFrmMantenerDescuentoCash.qSS_Q1.Close;
UFrmMantenerDescuentoCash.qSS_Q1.Open;
Close;

end;

procedure TFrmDescuentoMonto.Button2Click(Sender: TObject);
begin
 close;
end;

procedure TFrmDescuentoMonto.Edit2KeyPress(Sender: TObject; var Key: Char);
begin
IF NOT (Key in['0'..'9',#8,#0])THEN
   key := #0;

end;

end.
