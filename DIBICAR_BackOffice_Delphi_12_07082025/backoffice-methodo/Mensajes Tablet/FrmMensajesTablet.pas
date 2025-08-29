unit FrmMensajesTablet;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  Vcl.Grids, Vcl.DBGrids, Data.DB, Data.Win.ADODB, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TUFrmMensajesTablet = class(TForm)
    Panel1: TPanel;
    Editar: TcxButton;
    Nuevo: TcxButton;
    Borrar: TcxButton;
    BtnSalir: TcxButton;
    LisMensajesTablet: TDBGrid;
    Mensajes: TDataSource;
    qSS_QMenTablet: TADOQuery;
    procedure NuevoClick(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure LisMensajesTabletDblClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  UFrmMensajesTablet: TUFrmMensajesTablet;

implementation

{$R *.dfm}

uses FrmMantenedorMensajes, DmBD;

procedure TUFrmMensajesTablet.BorrarClick(Sender: TObject);
var
s:String;
begin
  if LisMensajesTablet.Fields[0].AsString='' then
    begin
      exit;
    end;

 if MessageDlg('¿Desea Eliminar el registro seleccionado ?',mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
   Application.Title:='Advertencia';
    s:='Delete from mensajes where id='+LisMensajesTablet.Fields[0].AsString;
     ModuloBD.qSS_QBmensaje.Close;
     ModuloBD.qSS_QBmensaje.SQL.Clear;
     ModuloBD.qSS_QBmensaje.SQL.Add(s);
    try
     ModuloBD.qSS_QBmensaje.ExecSQL;
     ShowMessage('Se eliminó el registro');
     qSS_QMenTablet.Close;
     qSS_QMenTablet.Open;
    except
     ShowMessage('No fue posible eliminar el registro');
     exit;
    end;
  end;

end;

procedure TUFrmMensajesTablet.BtnSalirClick(Sender: TObject);
begin
 Close;
end;

procedure TUFrmMensajesTablet.EditarClick(Sender: TObject);
begin

if LisMensajesTablet.Fields[0].AsString='' then
 begin
   exit;
 end;


Application.CreateForm(TUFrmMantenedorMensajes,UFrmMantenedorMensajes);
 UFrmMantenedorMensajes.accion.Caption:='EDITAR';
 UFrmMantenedorMensajes.tabletmensaje.Text:=LisMensajesTablet.Fields[1].AsString;
 UFrmMantenedorMensajes.id_mensaje.Text:=LisMensajesTablet.Fields[0].AsString;
 if LisMensajesTablet.Fields[2].AsString='ACTIVO' then
   UFrmMantenedorMensajes.mensaje_activo.checked:=True
  Else
   UFrmMantenedorMensajes.mensaje_inactivo.checked:=True;


 UFrmMantenedorMensajes.ShowModal;
 UFrmMantenedorMensajes.Destroy;
end;

procedure TUFrmMensajesTablet.LisMensajesTabletDblClick(Sender: TObject);
begin


if LisMensajesTablet.Fields[0].AsString='' then
 begin
   exit;
 end;


Application.CreateForm(TUFrmMantenedorMensajes,UFrmMantenedorMensajes);
 UFrmMantenedorMensajes.accion.Caption:='EDITAR';
  UFrmMantenedorMensajes.tabletmensaje.Text:=LisMensajesTablet.Fields[1].AsString;
 if LisMensajesTablet.Fields[2].AsString='ACTIVO' then
   UFrmMantenedorMensajes.mensaje_activo.checked:=True
  Else
   UFrmMantenedorMensajes.mensaje_inactivo.checked:=True;
 UFrmMantenedorMensajes.id_mensaje.Text:=LisMensajesTablet.Fields[0].AsString;
 UFrmMantenedorMensajes.ShowModal;
 UFrmMantenedorMensajes.Destroy;
end;

procedure TUFrmMensajesTablet.NuevoClick(Sender: TObject);
begin
Application.CreateForm(TUFrmMantenedorMensajes,UFrmMantenedorMensajes);
 UFrmMantenedorMensajes.accion.Caption:='NUEVO';
 UFrmMantenedorMensajes.tabletmensaje.Text:='';
 UFrmMantenedorMensajes.Mensaje_Activo.Checked:=True;
 UFrmMantenedorMensajes.ShowModal;
 UFrmMantenedorMensajes.Destroy;
end;

end.
