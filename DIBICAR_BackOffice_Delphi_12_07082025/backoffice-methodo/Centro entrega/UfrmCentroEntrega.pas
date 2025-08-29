unit UfrmCentroEntrega;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  Vcl.Grids, Vcl.DBGrids, Data.DB, Data.Win.ADODB, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFmrCentroEntrega = class(TForm)
    LisCentroEntrega: TDBGrid;
    Panel1: TPanel;
    Editar: TcxButton;
    Nuevo: TcxButton;
    Borrar: TcxButton;
    DataSource1: TDataSource;
    BtnSalir: TcxButton;
    qSS_QCEntrega: TADOQuery;
    qSS_QCEntregaid_centroentrega: TAutoIncField;
    qSS_QCEntregaDescripcion: TWideStringField;
    qSS_QCEntregaELIMINADO: TIntegerField;
    procedure NuevoClick(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure LisCentroEntregaDblClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure BtnSalirClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FmrCentroEntrega: TFmrCentroEntrega;

implementation

uses UFrmCentro_Entrega_New, DmBD, Shared;

{$R *.dfm}



procedure TFmrCentroEntrega.BorrarClick(Sender: TObject);
var
   s : string;
begin

   if qSS_QCEntrega.RecordCount = 0 then begin

      ShowMessage('No existen centros de entrega.');

      exit;

   end;

   s := 'select COUNT(id_claseproducto) as cuantos from clase_prod_cfg where id_centroentrega = ' + qSS_QCEntregaid_centroentrega.AsString;

   PQueryADO(ModuloBD.qSS, s, 'o', '');

   if ModuloBD.qSS.FieldByName('cuantos').AsInteger > 0 then begin

      ShowMessage('No se puede eliminar este centro de entrega, ya que esta asociado a una clase de producto.');

      Exit;


   end;

   if MessageDlg('¿Eliminar Centro Entrega  '+LisCentroEntrega.Fields[1].AsString+' ?',mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin

      s := 'delete from centro_entrega where id_centroentrega='+LisCentroEntrega.Fields[0].asstring;

      ModuloBD.qSS_QBorra.Close;
      ModuloBD.qSS_QBorra.SQL.Clear;
      ModuloBD.qSS_QBorra.SQL.Add(s);
      ModuloBD.qSS_QBorra.ExecSQL;

      qSS_QCEntrega.Close;
      qSS_QCEntrega.Open;

   end;

end;

procedure TFmrCentroEntrega.BtnSalirClick(Sender: TObject);
begin
close;
end;

procedure TFmrCentroEntrega.EditarClick(Sender: TObject);
var
sql:String;
begin

    Application.CreateForm(TFrmCentro_Entrega_New,FrmCentro_Entrega_New);
    FrmCentro_Entrega_New.txt_estado.Text:='Editar';
    FrmCentro_Entrega_New.Edit2.text:=LisCentroEntrega.Fields[0].asstring;
    FrmCentro_Entrega_New.Edit1.text:=LisCentroEntrega.Fields[1].asstring;
    FrmCentro_Entrega_New.ShowModal;
    FrmCentro_Entrega_New.Destroy;

end;

procedure TFmrCentroEntrega.LisCentroEntregaDblClick(Sender: TObject);
begin

Application.CreateForm(TFrmCentro_Entrega_New,FrmCentro_Entrega_New);
  FrmCentro_Entrega_New.txt_estado.Text:='Editar';
 FrmCentro_Entrega_New.Edit2.text:=LisCentroEntrega.Fields[0].asstring;
 FrmCentro_Entrega_New.Edit1.text:=LisCentroEntrega.Fields[1].asstring;
 FrmCentro_Entrega_New.ShowModal;
 FrmCentro_Entrega_New.Destroy;

end;

procedure TFmrCentroEntrega.NuevoClick(Sender: TObject);
var
sql:String;
begin
  Application.CreateForm(TFrmCentro_Entrega_New,FrmCentro_Entrega_New);

  FrmCentro_Entrega_New.txt_estado.Text:='Nuevo';
  sql:='select max(id_centroentrega) as maximo from centro_entrega';
  ModuloBD.qSS_QId_Centro.Close;
  ModuloBD.qSS_QId_Centro.SQL.Clear;
  ModuloBD.qSS_QId_Centro.SQL.Add(sql);
  ModuloBD.qSS_QId_Centro.Open;

  if ModuloBD.qSS_QId_Centro.FieldByName('Maximo').AsString='' then
     FrmCentro_Entrega_New.Edit2.Text:='1'
    else
     FrmCentro_Entrega_New.Edit2.Text:=IntToStr(ModuloBD.qSS_QId_Centro.FieldByName('maximo').AsInteger+1);

  FrmCentro_Entrega_New.ShowModal;
  FrmCentro_Entrega_New.Destroy;
end;

end.
