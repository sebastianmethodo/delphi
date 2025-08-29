unit UFormMConfigSalon;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Grids, DBGrids, Buttons, DB, Menus, shared,
  Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, cxButtons;

type
  TFrmMConfigSalon = class(TForm)
    Panel1: TPanel;
    Editar: TcxButton;
    Nuevo: TcxButton;
    Borrar: TcxButton;
    BtnSalir: TcxButton;
    DBSalon: TDBGrid;
    GroupBox1: TGroupBox;
    EBus: TEdit;
    DSsalon: TDataSource;
    DSsalon2: TDataSource;
    qSS_salon: TADOQuery;
    tSSsalon2: TADOTable;
    qSS_salonid_salon: TIntegerField;
    qSS_salonnombre: TWideStringField;
    tSSsalon2ID_SALON: TIntegerField;
    tSSsalon2NOMBRE: TWideStringField;
    tSSsalon2BITMAP: TBlobField;
    tSSsalon2subida_cloud: TIntegerField;
    procedure EBusChange(Sender: TObject);
    procedure NuevoClick(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure EditarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMConfigSalon: TFrmMConfigSalon;

implementation

uses UFrmConfigSalon, DmBD;//, UFrmMConfigPantalla;

{$R *.dfm}

procedure TFrmMConfigSalon.EBusChange(Sender: TObject);
begin
  if EBus.Text='' then begin
    qSS_salon.filtered:=false
  end
  else begin
    qSS_salon.filtered:=true;
    qSS_salon.Filter:='nombre='''+EBus.Text+'*'''
  end;
end;

procedure TFrmMConfigSalon.NuevoClick(Sender: TObject);
var

   s:string;
   idsalonnuevo:integer;

begin

   s := 'select max(id_salon) as idmax from salon';

   ModuloBD.qSS_Q3.SQL.Clear;
   ModuloBD.qSS_Q3.SQL.Add(s);
   ModuloBD.qSS_Q3.Open;

   idsalonnuevo := ModuloBD.qSS_Q3.fieldbyname('idmax').AsInteger+1;

   tSSsalon2.active := false;
   tSSsalon2.active := true;

   frmconfigsalon.nombresalon.DataSource := DSsalon2;
   frmconfigsalon.idsalon.DataSource := nil;

   FrmMConfigSalon.tSSsalon2.Append;

   frmConfigSalon.idsalon.Text := inttostr(idsalonnuevo);
   FrmMConfigSalon.tSSsalon2.Edit;

   FrmConfigSalon.accion := 'nuevo';

   FrmConfigSalon.graba := True;

   FrmConfigSalon.ShowModal;

end;

procedure TFrmMConfigSalon.BtnSalirClick(Sender: TObject);
begin
     Close;
end;

procedure TFrmMConfigSalon.FormCreate(Sender: TObject);
begin
   Application.CreateForm(TFrmConfigSalon, FrmConfigSalon);
end;

procedure TFrmMConfigSalon.BorrarClick(Sender: TObject);
begin

   if MessageDlg('¿Borrar Registro ?',mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

      PQueryADO(ModuloBD.qSS,'DELETE FROM salon WHERE id_salon='+qSS_Salon.FieldByName('id_salon').AsString,'e','Borrando Salon');
      PQueryADO(ModuloBD.qSS,'DELETE FROM detalle_salon WHERE id_salon='+qSS_Salon.FieldByName('id_salon').AsString,'e','Borrando Salon');

      qSS_salon.Close;
      qSS_salon.Open;

   end;

end;

procedure TFrmMConfigSalon.EditarClick(Sender: TObject);
var
   select:string;
   Flag:boolean;
begin

   tSSsalon2.Active:=False;
   tSSsalon2.Active:=True;

   select:=qSS_Salon.FieldByName('id_salon').AsString;

   FrmMConfigSalon.tSSsalon2.First;

   Flag:=true;

   while Flag do begin

      if   FrmMConfigSalon.tSSsalon2.Fields.FieldByName('id_salon').AsString = select
      then Flag:=false
      else FrmMConfigSalon.tSSsalon2.Next;

   end;

   frmConfigSalon.nombresalon.DataSource:=DSsalon2;
   frmConfigSalon.idsalon.DataSource:=DSsalon2;

   FrmMConfigSalon.tSSsalon2.Edit;

   FrmConfigSalon.accion:='cargar';

   FrmConfigSalon.ShowModal;

end;

end.
