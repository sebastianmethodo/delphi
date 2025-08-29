unit UfrmIPremio;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Grids, DBGrids, Db, DBTables;

type
  TfrmSPremios = class(TForm)
    GroupBox1: TGroupBox;
    btnNuevo: TBitBtn;
    brn_editar: TBitBtn;
    DBPremio: TDBGrid;
    GroupBox2: TGroupBox;
    btn_borrar: TBitBtn;
    btn_salir: TBitBtn;
    DPremio: TDataSource;
    QPremio: TQuery;
    QPremionombre: TStringField;
    QPremioid_premio: TIntegerField;
    QPremiopuntaje_premio: TIntegerField;
    QPremiovalor: TFloatField;
    procedure btnNuevoClick(Sender: TObject);
    procedure brn_editarClick(Sender: TObject);
    procedure btn_borrarClick(Sender: TObject);
    procedure btn_salirClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSPremios: TfrmSPremios;

implementation

uses UfrmCPremio;

{$R *.DFM}
procedure TfrmSPremios.btnNuevoClick(Sender: TObject);
begin
    Application.CreateForm(TfrmCPremio,frmCPremio);
    frmCPremio.ShowModal;
    frmCPremio.Destroy;

    QPremio.close;
    QPremio.sql.clear;
    QPremio.sql.add('select id_premio,nombre,puntaje_premio,valor,id_producto from premio order by nombre');
    QPremio.open;
end;

procedure TfrmSPremios.brn_editarClick(Sender: TObject);
begin
   //if QPremioid_premio.As Integer<>0 then begin
   // Application.CreateForm(TfrmCPremio, frmCPremio);
   // frmCPremio.txt_cod.text:=inttostr(qpremioid_premio.AsInteger);
   // frmCPremio.ShowModal;
   // frmCPremio.Destroy;
  //end;
end;

procedure TfrmSPremios.btn_borrarClick(Sender:TObject);
  var s:string;
begin
  if QPremioid_premio.AsInteger<>0 then begin
    if application.MessageBox('¿ESTA SEGURO?','CONFIRME', MB_YESNO)=IDYES then begin
      s:='delete from premio where id_premio='+IntToStr(QPremioId_premio.Asinteger);
      QPremio.close;
      frmCPremio.PQuery(QPremio,s,'e','tratando de borrar');
    end;
  end;
    QPremio.close;
    QPremio.sql.clear;
    QPremio.sql.add('select id_premio,nombre,valor,puntaje_premio from premio order by nombre');
    QPremio.open;
end;

procedure TfrmSPremios.btn_salirClick(Sender: TObject);
begin
 close;
end;

end.
