unit UFormMConfigSalon;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Grids, DBGrids, Buttons, DB, DBTables, Menus, shared;

type
  TFrmMConfigSalon = class(TForm)
    Panel1: TPanel;
    Editar: TBitBtn;
    Nuevo: TBitBtn;
    Borrar: TBitBtn;
    BtnSalir: TBitBtn;
    DBSalon: TDBGrid;
    GroupBox1: TGroupBox;
    EBus: TEdit;
    DSsalon: TDataSource;
    Q3: TQuery;
    salon: TQuery;
    DSsalon2: TDataSource;
    salon2: TTable;
    salon2Id_pantalla: TIntegerField;
    salon2Nombre: TStringField;
    Database1: TDatabase;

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
    salon.filtered:=false
  end
  else begin
    salon.filtered:=true;
    salon.Filter:='nombre='''+EBus.Text+'*'''
  end;
end;

procedure TFrmMConfigSalon.NuevoClick(Sender: TObject);
var
s:string;
idsalonnuevo:integer;
begin
  s:='select max(id_salon) as idmax from salon';
  Q3.SQL.Clear;
  Q3.SQL.Add(s);
  Q3.Open;
  idsalonnuevo:=Q3.fieldbyname('idmax').AsInteger+1;

  salon2.active:=false;
  salon2.active:=true;

  frmconfigsalon.nombresalon.DataSource:=DSsalon2;
  frmconfigsalon.idsalon.DataSource:=nil;
  FrmMConfigSalon.salon2.Append;
  
  frmConfigSalon.idsalon.Text:=inttostr(idsalonnuevo);
  FrmMConfigSalon.salon2.Edit;
  
  FrmConfigSalon.accion:='nuevo';
  FrmConfigSalon.ShowModal;
end;

procedure TFrmMConfigSalon.BtnSalirClick(Sender: TObject);
begin
Application.Terminate;
end;

procedure TFrmMConfigSalon.FormCreate(Sender: TObject);
begin
Application.CreateForm(TFrmConfigSalon, FrmConfigSalon);
end;

procedure TFrmMConfigSalon.BorrarClick(Sender: TObject);
begin
  if MessageDlg('¿Borrar Registro ?',mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
    PQuery(ModuloBD.Qvacia,'DELETE FROM salon WHERE id_salon = "'+DBsalon.Fields[0].AsString+'"','e','Borrando Salon');
    PQuery(ModuloBD.Qvacia,'DELETE FROM detalle_salon WHERE id_salon = "'+DBsalon.Fields[0].AsString+'"','e','Borrando Salon');
    salon.Close;
    salon.Open;
  end;
end;

procedure TFrmMConfigSalon.EditarClick(Sender: TObject);
var
   select:string;
   Flag:boolean;
begin
  salon2.Active:=False;
  salon2.Active:=True;

  select:=DbSalon.Fields[0].AsString;

  FrmMConfigSalon.salon2.First;
  
  Flag:=true;
  while Flag do begin
     if FrmMConfigSalon.salon2.Fields.FieldByName('id_salon').AsString = select then
        Flag:=false
     else
        FrmMConfigSalon.salon2.Next;
  end;

  frmConfigSalon.nombresalon.DataSource:=DSsalon2;
  frmConfigSalon.idsalon.DataSource:=DSsalon2;
  FrmMConfigSalon.salon2.Edit;
  FrmConfigSalon.accion:='cargar';
  FrmConfigSalon.ShowModal;
end;

end.
