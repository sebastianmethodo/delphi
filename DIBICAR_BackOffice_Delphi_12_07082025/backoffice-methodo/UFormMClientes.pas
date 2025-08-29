unit UFormMClientes;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGrids, StdCtrls, Buttons, ExtCtrls, Menus,Sndkey32;

type
  TFormMClientes = class(TForm)
    Panel1: TPanel;
    Editar: TBitBtn;
    Nuevo: TBitBtn;
    Borrar: TBitBtn;
    BtnSalir: TBitBtn;
    DBGrid1: TDBGrid;
    QCli: TQuery;
    DCliente: TDataSource;
    QCliBorr: TQuery;
    QCliBorrRut: TStringField;
    QCliBorrApellidos: TStringField;
    QCliBorrActividad: TStringField;
    QCliBorrDireccion: TStringField;
    QCliBorrComuna: TStringField;
    QCliBorrCiudad: TStringField;
    QCliBorrTelefono_Casa: TStringField;
    QCliBorrTelefono_Of: TStringField;
    QCliBorrObservaciones: TStringField;
    QCliBorrFecha_Ingreso: TStringField;
    QCliBorrFecha_Modificacion: TDateField;
    GroupBox1: TGroupBox;
    EBus: TEdit;
    Menu: TMainMenu;
    Nuevo1: TMenuItem;
    Nuevo2: TMenuItem;
    Editar1: TMenuItem;
    Borrar1: TMenuItem;
    Salir2: TMenuItem;
    QCliRut: TStringField;
    QCliDireccion: TStringField;
    QCliComuna: TStringField;
    QCliCiudad: TStringField;
    QCliFecha_ingreso: TStringField;
    QCliFecha_Modificacion: TDateField;
    QCliobservaciones: TStringField;
    QCliTelefono_casa: TStringField;
    QCliTelefono_of: TStringField;
    QCliid_cliente: TIntegerField;
    QCliRazonSocial: TStringField;
    QCliBorrID_Cliente: TIntegerField;
    QCliBorrNombre: TStringField;
    RadioGroup1: TRadioGroup;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    RadioButton3: TRadioButton;
    N1: TMenuItem;
    Ayuda1: TMenuItem;
    procedure NuevoClick(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
    procedure EBusExit(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure RadioButton3Click(Sender: TObject);
    procedure EBusChange(Sender: TObject);
    procedure EBusKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Ayuda1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormMClientes: TFormMClientes;

implementation

uses UFormEdCliente,UFrmAcClientes;

{$R *.DFM}



procedure TFormMClientes.NuevoClick(Sender: TObject);
begin
     FormEdCliente.showmodal;
end;

procedure TFormMClientes.EditarClick(Sender: TObject);
begin

formacclientes.Showmodal;
end;

procedure TFormMClientes.BorrarClick(Sender: TObject);
var
   coma,id:string;

begin
     coma:=char(39);

    if MessageDlg('¿Borrar Registro ?',mtConfirmation, [mbYes, mbNo], 0) = mrYes then
     begin
          if DBGrid1.Fields[0].asString < '0' then
          begin
               exit;
          end;
          QcliBorr.sql.Clear;
          QCliBorr.Sql.Add('delete from Clientes where rut = '
          + Coma + DBGrid1.Fields[0].asString + Coma );
          QCliBorr.ExecSQL;
          QCliborr.sql.clear;
          QCliBorr.Sql.Add('delete from contactoCli where id_cliente = '
          +  Qcliid_cliente.AsString);
          
          QCliBorr.ExecSQL;
          QCli.close;
          QCli.open;
     end;
end;

procedure TFormMClientes.BtnSalirClick(Sender: TObject);
begin

     modalresult:=1;
     QCli.close;
     QCliBorr.close;
end;

procedure TFormMClientes.EBusExit(Sender: TObject);
var
  Coma:String;
begin

      Coma :=Char(39);
      If EBus.Text > '' then
      begin
         Qcli.Filter:= 'RazonSocial = ' + coma + Ebus.Text + '*' + coma;
         if qcli.RecordCount <=0 then
         begin
              ebus.SetFocus;
         end;
      end
      else
      begin
          ebus.Clear;
          Qcli.Filter:='';
      end;
        If EBus.Text = '' then
      begin
           QCli.Filter:='';
      end;
End;







procedure TFormMClientes.FormActivate(Sender: TObject);
begin
     qcli.close;
     qcli.open;
end;

procedure TFormMClientes.RadioButton1Click(Sender: TObject);
begin
     QCli.sql.Clear;
     QCli.sql.Add('select id_cliente,Rut, (Nombre + Apellidos) RazonSocial, Direccion, Comuna, Ciudad,Telefono_casa ,Telefono_of,Fecha_ingreso, Fecha_Modificacion,observaciones from clientes order by RazonSocial');
     QCli.open;
     end;

procedure TFormMClientes.RadioButton2Click(Sender: TObject);
begin
     QCli.sql.Clear;
     QCli.sql.Add('select id_cliente,Rut, (Nombre + Apellidos) RazonSocial, Direccion, Comuna, Ciudad,Telefono_casa ,Telefono_of,Fecha_ingreso, Fecha_Modificacion,observaciones from clientes order by rut');
     QCli.open;
end;

procedure TFormMClientes.RadioButton3Click(Sender: TObject);
begin
     QCli.sql.Clear;
     QCli.sql.Add('select id_cliente,Rut, (Nombre + Apellidos) RazonSocial, Direccion, Comuna, Ciudad,Telefono_casa ,Telefono_of,Fecha_ingreso, Fecha_Modificacion,observaciones from clientes order by comuna');
     QCli.open;
end;

procedure TFormMClientes.EBusChange(Sender: TObject);
begin
     Qcli.Filter:= 'RazonSocial = ' + #39 + Ebus.Text + '*' + #39;
end;

procedure TFormMClientes.EBusKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
if (Key = VK_RETURN) then
   DBGrid1.SetFocus;
end;

procedure TFormMClientes.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_RETURN) then
        formacclientes.Showmodal;
end;

procedure TFormMClientes.Ayuda1Click(Sender: TObject);
begin
Application.HelpJump('ejemplo');
end;

end.
