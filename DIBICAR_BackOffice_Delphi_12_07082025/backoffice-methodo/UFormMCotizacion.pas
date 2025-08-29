unit UFormMCotizacion;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, Db, Sndkey32, Menus,
  Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, cxButtons;

type
  TFormMCotizacion = class(TForm)
    DBGrid1: TDBGrid;
    Panel1: TPanel;
    Editar: TcxButton;
    Nuevo: TcxButton;
    Borrar: TcxButton;
    BtnSalir: TcxButton;
    GroupBox1: TGroupBox;
    EBus: TEdit;
    DCotizacion: TDataSource;
    RadioGroup1: TRadioGroup;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    Menu: TMainMenu;
    Nuevo1: TMenuItem;
    Nuevo2: TMenuItem;
    Editar1: TMenuItem;
    Borrar1: TMenuItem;
    Ayuda1: TMenuItem;
    N1: TMenuItem;
    Salir2: TMenuItem;
    qSS_QCotizacion: TADOQuery;
    qSS_QCotizacionID_COTIZACION: TIntegerField;
    qSS_QCotizacionPRO_ID_PROVEEDOR: TIntegerField;
    qSS_QCotizacionNCOTIZACION: TIntegerField;
    qSS_QCotizacionID_PROVEEDOR: TIntegerField;
    qSS_QCotizacionFECHA: TDateField;
    qSS_QCotizacionTOTAL: TFloatField;
    qSS_QCotizacionDURACION: TDateField;
    qSS_QCotizacionid_proveedor_1: TAutoIncField;
    qSS_QCotizacionRUT: TIntegerField;
    qSS_QCotizacionDV: TWideStringField;
    qSS_QCotizacionNOMBRE: TWideStringField;
    qSS_QCotizacionGIRO: TWideStringField;
    qSS_QCotizacionDIRECCION: TWideStringField;
    qSS_QCotizacionCOMUNA: TWideStringField;
    qSS_QCotizacionCIUDAD: TWideStringField;
    qSS_QCotizacionTELEFONO_OP1: TWideStringField;
    qSS_QCotizacionTELEFONO_OP2: TWideStringField;
    qSS_QCotizacionFECHA_INGRESO: TWideStringField;
    qSS_QCotizacionFECHA_MOD: TDateField;
    qSS_QCotizacionid_local: TIntegerField;
    qSS_QCotizacionSUBIDA_CLOUD: TIntegerField;
    qSS_QCotizacionID_COMISION: TStringField;
    qSS_QCotizacionCENTRALIZADO: TIntegerField;
    qSS_QCotizacionACTIVO: TIntegerField;
    procedure NuevoClick(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
    procedure EBusExit(Sender: TObject);
    procedure EBusChange(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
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
  FormMCotizacion: TFormMCotizacion;

implementation

uses UFormDetalleCotizacion, UFormCotizacion, DmBD;

{$R *.DFM}


procedure TFormMCotizacion.NuevoClick(Sender: TObject);
begin
     FormCotizacion.showmodal;
     qSS_QCotizacion.close;
     qSS_QCotizacion.open;
end;

procedure TFormMCotizacion.EditarClick(Sender: TObject);
begin
     if  qss_QCotizacionid_cotizacion.AsString < '0' then
      begin
        showmessage('No hay cotizaciones para editar');
        exit;
      end;

         FormDetalleCotizacion.ShowModal;


end;

procedure TFormMCotizacion.FormActivate(Sender: TObject);
begin
     qSS_QCotizacion.close;
     qSS_QCotizacion.open;
end;

procedure TFormMCotizacion.BorrarClick(Sender: TObject);
begin
     if MessageDlg('¿Borrar Registro ?',mtConfirmation, [mbYes, mbNo], 0) = mrYes then
     begin
          if DBGrid1.Fields[0].asString < '0' then
          begin
               exit;
          end;
     ModuloBD.qSS_QBorra.sql.Clear;
     ModuloBD.qSS_QBorra.sql.Add('delete from cotizacion where id_cotizacion ='
     + qss_QCotizacionId_cotizacion.AsString);
     ModuloBD.qSS_QBorra.ExecSQL;
     ModuloBD.qSS_QBorra.sql.Clear;
     ModuloBD.qSS_QBorra.sql.Add('delete from detalle_cotizacion where id_cotizacion ='
     + qss_QCotizacionId_cotizacion.AsString);
     ModuloBD.qSS_QBorra.ExecSQL;
     ModuloBD.qSS_QCotizacion.close;
     ModuloBD.qSS_QCotizacion.open;
     end;
end;

procedure TFormMCotizacion.BtnSalirClick(Sender: TObject);
begin
     qSS_QCotizacion.close;
     ModuloBD.qSS_QBorra.close;
     ModalResult:=1;
end;

procedure TFormMCotizacion.EBusExit(Sender: TObject);
begin
     qSS_QCotizacion.Filter:= 'nombre=' + #39 + EBus.Text + '*' +  #39;
     if EBus.Text='' then
     begin
          qSS_QCotizacion.Filter:='';
     end;

end;

procedure TFormMCotizacion.EBusChange(Sender: TObject);
begin
     qSS_QCotizacion.Filter:= 'nombre=' + #39 + EBus.Text + '*' +  #39;
end;

procedure TFormMCotizacion.RadioButton1Click(Sender: TObject);
begin
     qSS_QCotizacion.sql.Clear;
     qSS_QCotizacion.sql.Add('select * from cotizacion c, proveedor p where c.id_proveedor=p.id_proveedor order by p.nombre,c.ncotizacion');
     qSS_QCotizacion.open;
end;

procedure TFormMCotizacion.RadioButton2Click(Sender: TObject);
begin
     qSS_QCotizacion.sql.Clear;
     qSS_QCotizacion.sql.Add('select * from cotizacion c, proveedor p where c.id_proveedor=p.id_proveedor order by c.ncotizacion,p.nombre');
     qSS_QCotizacion.open;
end;

procedure TFormMCotizacion.EBusKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
if (Key = VK_RETURN) then
   DBGrid1.SetFocus;
end;

procedure TFormMCotizacion.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_RETURN) then
     begin
          FormDetalleCotizacion.ShowModal;
     end;
end;


procedure TFormMCotizacion.Ayuda1Click(Sender: TObject);
begin
Application.HelpJump('ejemplo');
end;

end.
