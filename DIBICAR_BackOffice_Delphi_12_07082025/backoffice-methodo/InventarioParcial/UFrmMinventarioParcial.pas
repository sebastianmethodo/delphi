unit UFrmMinventarioParcial;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, Grids, DBGrids, StdCtrls, Buttons, ExtCtrls, Shared,
  Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmMInventarioParcial = class(TForm)
    Panel1: TPanel;
    btn_Imprime: TcxButton;
    Nuevo: TcxButton;
    BtnSalir: TcxButton;
    db_InvParcial: TDBGrid;
    dInvParcial: TDataSource;
    GroupBox1: TGroupBox;
    rdb_nombre: TRadioButton;
    rdb_tipo: TRadioButton;
    rdb_codigo: TRadioButton;
    Borrar: TcxButton;
    qSS_qInvParcial: TADOQuery;
    qSS_qInvParcialid_articulo: TIntegerField;
    qSS_qInvParcialtipo_inventario: TStringField;
    qSS_qInvParcialdia_semana: TStringField;
    qSS_qInvParciallapso_texto: TStringField;
    qSS_qInvParcialnombre: TWideStringField;
    procedure rdb_codigoClick(Sender: TObject);
    procedure rdb_nombreClick(Sender: TObject);
    procedure rdb_tipoClick(Sender: TObject);
    procedure NuevoClick(Sender: TObject);
    procedure btn_ImprimeClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMInventarioParcial: TFrmMInventarioParcial;

implementation

uses UFrmPeriodicidadArticulos, UFrmListadoInvParcial, DmBD;

{$R *.dfm}

procedure TFrmMInventarioParcial.rdb_codigoClick(Sender: TObject);
var
  s:string;
begin
  if rdb_codigo.Checked then begin
      s:='select i.id_articulo, CASE i.tipo_inventario WHEN 1 THEN ''DIARIO''  WHEN 2 THEN ''SEMANAL'' ELSE ''MENSUAL'' END, '
          +'IF ( i.tipo_inventario=2,CASE i.lapso WHEN 1 THEN ''DOMINGO'' WHEN 2 THEN ''LUNES'' WHEN 3 THEN ''MARTES'' '
          +'WHEN 4 THEN ''MIERCOLES'' WHEN 5 THEN ''JUEVES'' WHEN 6 THEN ''VIERNES'' WHEN 7 THEN ''SABADO'' END,''''), '
          +'CAST(IF (i.tipo_inventario=3,i.lapso,'''') as CHAR), '
          +'a.nombre '
          +'from articulo_inventario i, articulo a '
          +'where i.id_articulo=a.id_articulo '
          +'ORDER BY i.id_articulo';
      qSS_qInvParcial.Close;
      qSS_qInvParcial.SQL.Clear;
      qSS_qInvParcial.SQL.Add(s);
      qSS_qInvParcial.Open;
  end;
end;

procedure TFrmMInventarioParcial.rdb_nombreClick(Sender: TObject);
var
  s:String;
begin
  if rdb_nombre.Checked then begin
      s:='select i.id_articulo, CASE i.tipo_inventario WHEN 1 THEN ''DIARIO''   WHEN 2 THEN ''SEMANAL'' ELSE ''MENSUAL'' END, '
          +'IF ( i.tipo_inventario=2,CASE i.lapso WHEN 1 THEN ''DOMINGO'' WHEN 2 THEN ''LUNES'' WHEN 3 THEN ''MARTES'' '
          +'WHEN 4 THEN ''MIERCOLES'' WHEN 5 THEN ''JUEVES'' WHEN 6 THEN ''VIERNES'' WHEN 7 THEN ''SABADO'' END,''''), '
          +'CAST(IF (i.tipo_inventario=3,i.lapso,'''') as CHAR), '
          +'a.nombre '
          +'from articulo_inventario i, articulo a '
          +'where i.id_articulo=a.id_articulo '
          +'ORDER BY a.nombre';
      qSS_qInvParcial.Close;
      qSS_qInvParcial.SQL.Clear;
      qSS_qInvParcial.SQL.Add(s);
      qSS_qInvParcial.Open;
  end;
end;

procedure TFrmMInventarioParcial.rdb_tipoClick(Sender: TObject);
var
  s:string;
begin
  if rdb_tipo.Checked then begin
      s:='select i.id_articulo, CASE i.tipo_inventario WHEN 1 THEN ''DIARIO''   WHEN 2 THEN ''SEMANAL'' ELSE ''MENSUAL'' END, '
          +'IF ( i.tipo_inventario=2,CASE i.lapso WHEN 1 THEN ''DOMINGO'' WHEN 2 THEN ''LUNES'' WHEN 3 THEN ''MARTES'' '
          +'WHEN 4 THEN ''MIERCOLES'' WHEN 5 THEN ''JUEVES'' WHEN 6 THEN ''VIERNES'' WHEN 7 THEN ''SABADO'' END,''''), '
          +'CAST(IF (i.tipo_inventario=3,i.lapso,'''') as CHAR), '
          +'a.nombre '
          +'from articulo_inventario i, articulo a '
          +'where i.id_articulo=a.id_articulo '
          +'ORDER BY i.tipo_inventario';
      qSS_qInvParcial.Close;
      qSS_qInvParcial.SQL.Clear;
      qSS_qInvParcial.SQL.Add(s);
      qSS_qInvParcial.Open;
  end;
end;

procedure TFrmMInventarioParcial.NuevoClick(Sender: TObject);
begin
    Application.CreateForm(TFrmPeriodicidadArticulos,FrmPeriodicidadArticulos);
    FrmPeriodicidadArticulos.ShowModal;
    FrmPeriodicidadArticulos.Destroy;
end;

procedure TFrmMInventarioParcial.btn_ImprimeClick(Sender: TObject);
begin
    Application.CreateForm(TFrmListadoInvParcial,FrmListadoInvParcial);
    FrmListadoInvParcial.ShowModal;
    FrmListadoInvParcial.Destroy;

end;

procedure TFrmMInventarioParcial.BorrarClick(Sender: TObject);
var
  s:string;
  tipo_inventario,inventario,lapso:string;
  begin
    if qSS_qInvParcial.RecordCount = 0 then begin
        ShowMessage('No existen artículos que eliminar');
        Exit;
    end;
    tipo_inventario:=qSS_qInvParcialtipo_inventario.AsString;

    lapso:=qSS_qInvParciallapso_texto.AsString;

    if tipo_inventario='SEMANAL' then
          tipo_inventario:='2';
    if tipo_inventario='DIARIO' then
          tipo_inventario:='1';
    if tipo_inventario='MENSUAL' then
          tipo_inventario:='3';

if tipo_inventario='1' then
       lapso:=' and lapso=0 ';


if tipo_inventario='2' then
  begin
     if lapso='LUNES' then
        lapso:='and lapso=2 ';

     if lapso='MARTES' then
        lapso:='and lapso=3 ';

     if lapso='MIERCOLES' then
        lapso:='and lapso=4 ';

     if lapso='JUEVES' then
        lapso:='and lapso=5 ';

     if lapso='VIERNES' then
        lapso:='and lapso=6 ';

     if lapso='SABADO' then
        lapso:='and lapso=7 ';

     if lapso='DOMINGO' then
        lapso:=' and lapso=1 ';
  end;

    s:='delete from articulo_inventario where id_articulo='+qSS_qInvParcialid_articulo.AsString+' '
    +'and tipo_inventario='''+tipo_inventario+''' '+lapso;
    PQueryADO(ModuloBD.qSS,s,'e','');

    qSS_qInvParcial.Active:=False;
    qSS_qInvParcial.Active:=True;

end;

end.
