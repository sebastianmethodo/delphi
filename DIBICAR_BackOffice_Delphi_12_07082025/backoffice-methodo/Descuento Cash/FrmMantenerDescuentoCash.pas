unit FrmMantenerDescuentoCash;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Grids, Vcl.DBGrids, Vcl.StdCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, Data.DB, Data.Win.ADODB, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TUFrmMantenerDescuentoCash = class(TForm)
    Panel1: TPanel;
    Editar: TcxButton;
    Nuevo: TcxButton;
    Borrar: TcxButton;
    LisDescuentoMonto: TDBGrid;
    DataSource1: TDataSource;
    BtnSalir: TcxButton;
    qSS_Q1: TADOQuery;
    procedure LisDescuentoMontoDblClick(Sender: TObject);
    procedure NuevoClick(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  UFrmMantenerDescuentoCash: TUFrmMantenerDescuentoCash;

implementation

{$R *.dfm}

uses UFrmDescuentoMonto, DmBD;

procedure TUFrmMantenerDescuentoCash.BorrarClick(Sender: TObject);
var
sql:String;
begin
if LisDescuentoMonto.Fields[1].AsString='' then
 begin
   exit;
 end;


 sql:='select * from detalle_pantalla where funcion=88 and valor='''+LisDescuentoMonto.Fields[1].AsString+'''';
   ModuloBD.qSS_QBorra.Close;
   ModuloBD.qSS_QBorra.SQL.Clear;
   ModuloBD.qSS_QBorra.SQL.Add(sql);
   ModuloBD.qSS_QBorra.Open;



if ModuloBD.qSS_QBorra.Eof then
begin
if MessageDlg('¿Eliminar '+LisDescuentoMonto.Fields[1].AsString+' ?',mtConfirmation, [mbYes, mbNo], 0) = mrYes then
        begin

          sql:='delete from descuento_xmonto where id='+LisDescuentoMonto.Fields[0].asstring;
            ModuloBD.qSS_QBorra.Close;
            ModuloBD.qSS_QBorra.SQL.Clear;
            ModuloBD.qSS_QBorra.SQL.Add(sql);
            ModuloBD.qSS_QBorra.ExecSQL;

            qSS_Q1.Close;
            qSS_Q1.Open;
        end;
end
Else
begin
  Application.title:='Aviso';
  ShowMessage('Descuento asociado a pantalla'+chr(13)+'no es posible eliminar');
end;

end;

procedure TUFrmMantenerDescuentoCash.BtnSalirClick(Sender: TObject);
begin
 close;
end;

procedure TUFrmMantenerDescuentoCash.EditarClick(Sender: TObject);
begin
 Application.CreateForm(TFrmDescuentoMonto,FrmDescuentoMonto);
   FrmDescuentoMonto.accion.Caption:='EDITAR';
   FrmDescuentoMonto.Id.Text:=LisDescuentoMonto.Fields[0].AsString;
   FrmDescuentoMonto.Edit1.text:=LisDescuentoMonto.Fields[1].asstring;
   FrmDescuentoMonto.Edit2.text:=LisDescuentoMonto.Fields[2].asstring;
   FrmDescuentoMonto.ShowModal;
   FrmDescuentoMonto.Destroy;
end;

procedure TUFrmMantenerDescuentoCash.LisDescuentoMontoDblClick(Sender: TObject);
begin
Application.CreateForm(TFrmDescuentoMonto,FrmDescuentoMonto);
 FrmDescuentoMonto.accion.Caption:='EDITAR';
 FrmDescuentoMonto.Id.Text:=LisDescuentoMonto.Fields[0].AsString;
 FrmDescuentoMonto.Edit1.text:=LisDescuentoMonto.Fields[1].asstring;
 FrmDescuentoMonto.Edit2.text:=LisDescuentoMonto.Fields[2].asstring;
 FrmDescuentoMonto.ShowModal;
 FrmDescuentoMonto.Destroy;
end;

procedure TUFrmMantenerDescuentoCash.NuevoClick(Sender: TObject);
begin
Application.CreateForm(TFrmDescuentoMonto,FrmDescuentoMonto);
 FrmDescuentoMonto.accion.Caption:='NUEVO';
 FrmDescuentoMonto.Edit1.text:='';
 FrmDescuentoMonto.Edit2.text:='';
 FrmDescuentoMonto.ShowModal;
 FrmDescuentoMonto.Destroy;
end;

end.
