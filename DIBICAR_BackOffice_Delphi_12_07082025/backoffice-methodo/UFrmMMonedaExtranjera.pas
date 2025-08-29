unit UFrmMMonedaExtranjera;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.Grids, Vcl.DBGrids, Data.DB, Shared, Data.Win.ADODB,
  cxGraphics, dxUIAClasses, cxLookAndFeels, cxLookAndFeelPainters, cxButtons;

type
  TFrmMMonedaExtranjera = class(TForm)
    DB_Monedas: TDBGrid;
    Panel1: TPanel;
    Editar: TcxButton;
    Nuevo: TcxButton;
    Borrar: TcxButton;
    BtnSalir: TcxButton;
    Menu: TMainMenu;
    Nuevo1: TMenuItem;
    Nuevo2: TMenuItem;
    Editar1: TMenuItem;
    Borrar1: TMenuItem;
    Ayuda1: TMenuItem;
    N1: TMenuItem;
    Salir2: TMenuItem;
    DS_Moneda: TDataSource;
    GroupBox1: TGroupBox;
    EBus: TEdit;
    GroupBox2: TGroupBox;
    Label4: TLabel;
    RBNombre: TRadioButton;
    RBCodigo: TRadioButton;
    qSS_qMoneda: TADOQuery;
    procedure BtnSalirClick(Sender: TObject);
    procedure Salir2Click(Sender: TObject);
    procedure EBusChange(Sender: TObject);
    procedure NuevoClick(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure DB_MonedasDblClick(Sender: TObject);
    procedure RBNombreClick(Sender: TObject);
    procedure RBCodigoClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMMonedaExtranjera: TFrmMMonedaExtranjera;

implementation

{$R *.dfm}

uses UFrmMonedaExtranjera, DmBD;

procedure TFrmMMonedaExtranjera.BorrarClick(Sender: TObject);
var
  s:string;
  Nombre:string;
begin
    if qSS_qMoneda.FieldByName('id_monedaextranjera').AsString <> '' then begin
        Nombre:=UpperCase(qSS_qMoneda.FieldByName('nombre').AsString);
        s:='delete from monedas_extranjeras where id_monedaextranjera='
              +qSS_qMoneda.FieldByName('id_monedaextranjera').AsString;
        PQueryADO(qSS_qMoneda,s,'e','');

        s:='delete from tipo_pago where upper(nombre)='''+Nombre+'''';
        PQueryADO(qSS_qMoneda,s,'e','');

       s:='select id_monedaextranjera, nombre from monedas_extranjeras order by nombre';
       PQueryADO(qSS_qMoneda,s,'o','');

       DB_Monedas.Refresh;
    end;
end;

procedure TFrmMMonedaExtranjera.BtnSalirClick(Sender: TObject);
begin
    Close;
end;

procedure TFrmMMonedaExtranjera.DB_MonedasDblClick(Sender: TObject);
begin
  Editar.Click;
end;

procedure TFrmMMonedaExtranjera.EBusChange(Sender: TObject);
begin
  If EBus.Text <> '' then begin
    qSS_qMoneda.Filter:= 'nombre= '+#39+Ebus.Text+'*'+#39;
    qSS_qMoneda.Filtered:=true;
  end else
    qSS_qMoneda.Filtered:=false;
end;

procedure TFrmMMonedaExtranjera.EditarClick(Sender: TObject);
begin
    if qSS_qMoneda.RecordCount = 0 then begin
        ShowMessage('No existen monedas extranjeras que editar');
        Exit;
    end;

    Application.CreateForm(TFrmMonedaExtranjera, FrmMonedaExtranjera);
    FrmMonedaExtranjera.Txt_Estado.Text:='Editar';
    FrmMonedaExtranjera.Txt_Codigo.Text:=qSS_qMoneda.FieldByName('id_monedaextranjera').AsString;
    FrmMonedaExtranjera.ShowModal;
    FrmMonedaExtranjera.Destroy;
end;

procedure TFrmMMonedaExtranjera.NuevoClick(Sender: TObject);
begin
   Application.CreateForm(TFrmMonedaExtranjera, FrmMonedaExtranjera);
   FrmMonedaExtranjera.Txt_Estado.Text:='Nuevo';

   FrmMonedaExtranjera.ShowModal;
   FrmMonedaExtranjera.Destroy;
end;

procedure TFrmMMonedaExtranjera.RBCodigoClick(Sender: TObject);
var
  s:string;
begin
  if RBCodigo.Checked then begin
       s:='select id_monedaextranjera, nombre from monedas_extranjeras order by id_monedaextranjera';
       PQueryADO(qSS_qMoneda,s,'o','');

       DB_Monedas.Refresh;
  end;
end;

procedure TFrmMMonedaExtranjera.RBNombreClick(Sender: TObject);
var
  s:string;
begin
  if RBNombre.Checked then begin
       s:='select id_monedaextranjera, nombre from monedas_extranjeras order by nombre';
       PQueryADO(qSS_qMoneda,s,'o','');

       DB_Monedas.Refresh;
  end;
end;

procedure TFrmMMonedaExtranjera.Salir2Click(Sender: TObject);
begin
  Close;
end;

end.
