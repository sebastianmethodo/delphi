unit UfrmMantenedorPantallaVentaDirecta;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Grids, Vcl.DBGrids,
  Vcl.Buttons, Data.DB, Data.Win.ADODB, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmConfPantallaVentaDirecta = class(TForm)
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    Nuevo: TcxButton;
    Editar: TcxButton;
    Borrar: TcxButton;
    BtnSalir: TcxButton;
    DBPantalla: TDBGrid;
    DataPantalla: TDataSource;
    qSS_Q1: TADOQuery;
    qSS_Q1Id: TAutoIncField;
    qSS_Q1NOMBRE_CAJA: TWideStringField;
    qSS_Q1NOMBRE_VENTADIRECTA: TWideStringField;
    procedure BtnSalirClick(Sender: TObject);
    procedure NuevoClick(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure DBPantallaDblClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmConfPantallaVentaDirecta: TFrmConfPantallaVentaDirecta;

implementation

{$R *.dfm}

uses UFrmEditaPantallaVentaDirecta, DmBD;

procedure TFrmConfPantallaVentaDirecta.BorrarClick(Sender: TObject);
var
ss:String;
begin

if (DBPantalla.Fields[0].asstring<>'') AND (UpperCase(DBPantalla.Fields[0].asstring)<>'ID') then
Begin

  if MessageDlg('VA A ELIMINAR LA CONFIGURACIóN DE PANTALLA' + #13#13 + ' ¿ESTA SEGURO?',mtConfirmation, [mbYes, mbNo], 0) = mrNo then
        exit;



ss:='delete from caja_ventadirecta where id='+DBPantalla.Fields[0].asstring;
ModuloBD.qSS_QElimina.Close;
ModuloBD.qSS_QElimina.SQL.Clear;
ModuloBD.qSS_QElimina.SQL.Add(ss);
ModuloBD.qSS_QElimina.ExecSQL;
End;
 FrmConfPantallaVentaDirecta.qSS_Q1.close;
 FrmConfPantallaVentaDirecta.qSS_Q1.open;

 end;

procedure TFrmConfPantallaVentaDirecta.BtnSalirClick(Sender: TObject);
begin
Close;
end;

procedure TFrmConfPantallaVentaDirecta.DBPantallaDblClick(Sender: TObject);
var
cc,cp:string;
begin
cc:=DBPantalla.Fields[0].AsString;
cp:=DBPantalla.Fields[1].AsString;

 Application.CreateForm(TFrmEditaPantallaVentaDirecta, FrmEditaPantallaVentaDirecta);
  FrmEditaPantallaVentaDirecta.Combocaja.ItemIndex:=FrmEditaPantallaVentaDirecta.Combocaja.Items.IndexOf(DBPantalla.Fields[1].asstring);
  FrmEditaPantallaVentaDirecta.ComboPantalla.ItemIndex:=FrmEditaPantallaVentaDirecta.ComboPantalla.Items.IndexOf(DBPantalla.Fields[2].asstring);
  FrmEditaPantallaVentaDirecta.Accion.Caption:='EDITAR';
  FrmEditaPantallaVentaDirecta.EstadoProd.Text:=DBPantalla.Fields[0].asstring;
  FrmEditaPantallaVentaDirecta.ShowModal;
  FrmEditaPantallaVentaDirecta.Destroy;
end;

procedure TFrmConfPantallaVentaDirecta.EditarClick(Sender: TObject);
begin
Application.CreateForm(TFrmEditaPantallaVentaDirecta, FrmEditaPantallaVentaDirecta);
  FrmEditaPantallaVentaDirecta.Accion.Caption:='EDITAR';
  FrmEditaPantallaVentaDirecta.Combocaja.ItemIndex:=FrmEditaPantallaVentaDirecta.Combocaja.Items.IndexOf(DBPantalla.Fields[1].asstring);
  FrmEditaPantallaVentaDirecta.ComboPantalla.ItemIndex:=FrmEditaPantallaVentaDirecta.ComboPantalla.Items.IndexOf(DBPantalla.Fields[2].asstring);
  FrmEditaPantallaVentaDirecta.EstadoProd.Text:=DBPantalla.Fields[0].asstring;
  FrmEditaPantallaVentaDirecta.ShowModal;
  FrmEditaPantallaVentaDirecta.Destroy;
end;

procedure TFrmConfPantallaVentaDirecta.NuevoClick(Sender: TObject);
begin
  Application.CreateForm(TFrmEditaPantallaVentaDirecta, FrmEditaPantallaVentaDirecta);
  FrmEditaPantallaVentaDirecta.Accion.Caption:='NUEVA';
  FrmEditaPantallaVentaDirecta.EstadoProd.Text:=DBPantalla.Fields[0].asstring;
  FrmEditaPantallaVentaDirecta.Width:=759;
  FrmEditaPantallaVentaDirecta.ShowModal;
  FrmEditaPantallaVentaDirecta.Destroy;
end;

end.
