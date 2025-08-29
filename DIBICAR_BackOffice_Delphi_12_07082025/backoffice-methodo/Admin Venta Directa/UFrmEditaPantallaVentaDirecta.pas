unit UFrmEditaPantallaVentaDirecta;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.DBCtrls, Data.DB,
  Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmEditaPantallaVentaDirecta = class(TForm)
    Accion: TGroupBox;
    EstadoProd: TEdit;
    DataCaja: TDataSource;
    DataPantalla: TDataSource;
    Button1: TcxButton;
    Button2: TcxButton;
    Combocaja: TComboBox;
    ComboPantalla: TComboBox;
    Label1: TLabel;
    Label2: TLabel;
    qSS_QCaja: TADOQuery;
    qSS_QPantalla: TADOQuery;
    qSS_QPantallaid_pantalla: TIntegerField;
    qSS_QPantallanombre: TWideStringField;
    qSS_QCajaNOMBRE: TWideStringField;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmEditaPantallaVentaDirecta: TFrmEditaPantallaVentaDirecta;

implementation

{$R *.dfm}
uses
UfrmMantenedorPantallaVentaDirecta, DmBD;

procedure TFrmEditaPantallaVentaDirecta.Button1Click(Sender: TObject);
Var
s,caja,pantalla:String;
begin

 caja:=Combocaja.Text;
 pantalla:=ComboPantalla.Text;

 if caja='' then
  begin
    Application.Title:='Aviso';
    ShowMessage('Debe Seleccionar una caja');
    Exit;
  end;

 if pantalla='' then
  begin
    Application.Title:='Aviso';
    ShowMessage('Debe Seleccionar una Pantalla');
    Exit;
  end;


if UpperCase(Accion.Caption)='NUEVA' then
  begin

  s:='Select NOMBRE_CAJA,NOMBRE_VENTADIRECTA from caja_ventadirecta where NOMBRE_CAJA='''+UpperCase(caja)+'''';
ModuloBD.qSS_Q1.Close;
ModuloBD.qSS_Q1.SQL.Clear;
ModuloBD.qSS_Q1.SQL.Add(s);
ModuloBD.qSS_Q1.Open;

if ModuloBD.qSS_Q1.RecordCount>0 then
 begin
   ShowMessage('La caja se encuentra asociada a la pantalla '+#13+ModuloBD.qSS_Q1.FieldByName('nombre_ventadirecta').AsString);
   exit;
 end;

s:='Select NOMBRE_CAJA,NOMBRE_VENTADIRECTA from caja_ventadirecta where NOMBRE_VENTADIRECTA='''+UpperCase(pantalla)+'''';
ModuloBD.qSS_Q1.Close;
ModuloBD.qSS_Q1.SQL.Clear;
ModuloBD.qSS_Q1.SQL.Add(s);
ModuloBD.qSS_Q1.Open;

if ModuloBD.qSS_Q1.RecordCount>0 then
 begin
   ShowMessage('La pantalla '+ModuloBD.qSS_Q1.FieldByName('nombre_ventadirecta').AsString+#13+'ya se encuentra asociada a una caja'+ #13 );
   exit;
 end;

   s:='Insert into caja_ventadirecta (NOMBRE_CAJA,NOMBRE_VENTADIRECTA) '
   +'values ('''+UpperCase(caja)+''','''+UpperCase(pantalla)+''')';
    ModuloBD.qSS_QInserta.Close;
    ModuloBD.qSS_QInserta.SQL.Clear;
    ModuloBD.qSS_QInserta.SQL.Add(s);
    ModuloBD.qSS_QInserta.ExecSQL;

    FrmConfPantallaVentaDirecta.qSS_Q1.close;
    FrmConfPantallaVentaDirecta.qSS_Q1.open;

     Application.Title:='Aviso';
     ShowMessage('Datos insertado');
     close;
  end;

  if UpperCase(Accion.Caption)='EDITAR' then
  begin
    s:='Select NOMBRE_CAJA,NOMBRE_VENTADIRECTA from caja_ventadirecta where NOMBRE_CAJA='''+UpperCase(caja)+''' and id<>'+EstadoProd.text;
ModuloBD.qSS_Q1.Close;
ModuloBD.qSS_Q1.SQL.Clear;
ModuloBD.qSS_Q1.SQL.Add(s);
ModuloBD.qSS_Q1.Open;

if ModuloBD.qSS_Q1.RecordCount>0 then
 begin
   ShowMessage('La caja se encuentra asociada a la pantalla '+#13+ModuloBD.qSS_Q1.FieldByName('nombre_ventadirecta').AsString);
   exit;
 end;

s:='Select NOMBRE_CAJA,NOMBRE_VENTADIRECTA from caja_ventadirecta where NOMBRE_VENTADIRECTA='''+UpperCase(pantalla)+''' and id<>'+EstadoProd.text;
ModuloBD.qSS_Q1.Close;
ModuloBD.qSS_Q1.SQL.Clear;
ModuloBD.qSS_Q1.SQL.Add(s);
ModuloBD.qSS_Q1.Open;

if ModuloBD.qSS_Q1.RecordCount>0 then
 begin
   ShowMessage('La pantalla '+ModuloBD.qSS_Q1.FieldByName('nombre_ventadirecta').AsString+#13+'ya se encuentra asociada a una caja'+ #13 );
   exit;
 end;





   s:='Update caja_ventadirecta set NOMBRE_CAJA='''+UpperCase(caja)+''' ,NOMBRE_VENTADIRECTA='''+UpperCase(pantalla)+''' '
   +'Where id='''+EstadoProd.Text+'''';
    ModuloBD.qSS_QInserta.Close;
    ModuloBD.qSS_QInserta.SQL.Clear;
    ModuloBD.qSS_QInserta.SQL.Add(s);
    ModuloBD.qSS_QInserta.ExecSQL;

    FrmConfPantallaVentaDirecta.qSS_Q1.close;
    FrmConfPantallaVentaDirecta.qSS_Q1.open;

    Application.Title:='Aviso';
    ShowMessage('Datos Actualizados');
    close;
  end;

end;

procedure TFrmEditaPantallaVentaDirecta.Button2Click(Sender: TObject);
begin
   close;
end;

procedure TFrmEditaPantallaVentaDirecta.FormCreate(Sender: TObject);
var
  s:string;
begin
  s:='select SUBSTRING(DOCUMENTO,8,50) as NOMBRE from tipo_docto where upper(documento) LIKE ''BOLETA%'' order by nombre';
  ModuloBD.qSS_QCaja.Close;
  ModuloBD.qSS_QCaja.SQL.Clear;
  ModuloBD.qSS_QCaja.SQL.Add(s);
  ModuloBD.qSS_QCaja.Open;
  combocaja.Clear;
  While not ModuloBD.qSS_QCaja.Eof do begin
      Combocaja.Items.Add(UpperCase(ModuloBD.qSS_QCaja.FieldByName('nombre').AsString));
      ModuloBD.qSS_QCaja.Next;
  end;

    ModuloBD.qSS_QPantalla.Close;
    ModuloBD.qSS_QPantalla.SQL.Clear;
    ModuloBD.qSS_QPantalla.SQL.Add('select nombre from pantalla where nombre like ''ventadirecta%'' order by nombre ASC');
    ModuloBD.qSS_QPantalla.Open;
    ComboPantalla.Clear;
  While not   ModuloBD.qSS_QPantalla.Eof do begin
      ComboPantalla.Items.Add(UpperCase(ModuloBD.qSS_QPantalla.FieldByName('nombre').AsString));
        ModuloBD.qSS_QPantalla.Next;
  end;


end;

end.

