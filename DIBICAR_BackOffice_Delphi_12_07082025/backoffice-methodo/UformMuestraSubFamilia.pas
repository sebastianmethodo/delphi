unit UformMuestraSubFamilia;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db,  Grids, DBGrids, ExtCtrls, StdCtrls, Vcl.DBLookup, Vcl.DBCtrls,
  Data.Win.ADODB, cxGraphics, dxUIAClasses, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFormMuestraSubFamilia = class(TForm)
    Panel1: TPanel;
    DataSource1: TDataSource;
    GroupBox1: TGroupBox;
    Button1: TcxButton;
    cancelar: TCheckBox;
    DBGrid1: TDBGrid;
    GroupBox2: TGroupBox;
    Label1: TLabel;
    prioridad: TEdit;
    tablet: TCheckBox;
    Button2: TcxButton;
    fam_activa: TCheckBox;
    Label2: TLabel;
    DataGrupo: TDataSource;
    ComboGrupoBox: TDBLookupComboBox;
    Nombre_Familia: TEdit;
    Label3: TLabel;
    qSS_QGrupoMayor: TADOQuery;
    tSSfamilia: TADOTable;
    tSSfamiliaID_FAMILIA: TIntegerField;
    tSSfamiliaNOMBRE: TWideStringField;
    tSSfamiliaDESCRIPCION: TWideStringField;
    tSSfamiliaCLASE: TIntegerField;
    tSSfamiliaFAMBASE: TIntegerField;
    tSSfamiliaFAMREQ: TIntegerField;
    tSSfamiliaID_GRUPOMAYOR: TIntegerField;
    tSSfamiliaID_GRUPOREPORTE: TIntegerField;
    tSSfamiliaMAX_DESCUENTO: TLargeintField;
    tSSfamiliaEXENTA: TIntegerField;
    tSSfamiliaHAPPYHOUR: TIntegerField;
    tSSfamiliaMAXREQ: TIntegerField;
    tSSfamiliaAGRUPA_PRODUCTOS: TIntegerField;
    tSSfamiliaCENTRO_COSTO: TWideStringField;
    tSSfamiliaEXTRA: TIntegerField;
    tSSfamiliaFAMILIA_PRINCIPAL_VC: TIntegerField;
    tSSfamiliaID_COCINERO: TIntegerField;
    tSSfamiliaACCESORIOS_DELY: TIntegerField;
    tSSfamiliaDESPACHO_DELY: TIntegerField;
    tSSfamiliaIMPRIME_HORA_PRECUENTA: TIntegerField;
    tSSfamiliaPROPINA_COMPANIA: TIntegerField;
    tSSfamiliaFAMILIA_COVER: TIntegerField;
    tSSfamiliatablet: TIntegerField;
    tSSfamiliaprioridad: TIntegerField;
    tSSfamiliaSUBIDA_CLOUD: TIntegerField;
    tSSfamiliaACTIVO: TIntegerField;
    tSSfamiliaELIMINADO: TIntegerField;
    procedure FormActivate(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure prioridadKeyPress(Sender: TObject; var Key: Char);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormMuestraSubFamilia: TFormMuestraSubFamilia;

implementation
 uses UFormMFamilia, UFormIngresarFamilia, DmBD;
{$R *.DFM}

procedure TFormMuestraSubFamilia.FormActivate(Sender: TObject);
var
s:String;
begin
tSSfamilia.Filter:='clase<>1 and fambase='+FormMFamilia.qSS_QFamiliaId_Familia.AsString;
tSsfamilia.Filtered:=true;

s:='Select descripcion,activo,tablet,prioridad,id_grupomayor from familia where id_familia='+FormMFamilia.qSS_QFamiliaId_Familia.AsString;
 ModuloBD.qSS_QUpFamilia.Close;
 ModuloBD.qSS_QUpFamilia.SQL.Clear;
 ModuloBD.qSS_QUpFamilia.SQL.Add(s);
 ModuloBD.qSS_QUpFamilia.Open;

if ModuloBD.qSS_QUpFamilia.FieldByName('activo').AsString='1' then
     fam_activa.Checked:=True
  Else
     fam_activa.Checked:=False;

if ModuloBD.qSS_QUpFamilia.FieldByName('tablet').AsString='1' then
    Tablet.Checked:=True
  Else
    Tablet.Checked:=False;

if ModuloBD.qSS_QUpFamilia.FieldByName('prioridad').AsString='' then
     prioridad.Text:='0'
  Else
     prioridad.Text:=ModuloBD.qSS_QUpFamilia.FieldByName('prioridad').AsString;

if ModuloBD.qSS_QUpFamilia.FieldByName('id_grupomayor').AsInteger>0 then
       ComboGrupoBox.KeyValue:=ModuloBD.qSS_QUpFamilia.FieldByName('id_grupomayor').AsInteger
      Else
       ComboGrupoBox.KeyValue:=-1;

Nombre_Familia.Text:=ModuloBD.qSS_QUpFamilia.FieldByName('descripcion').AsString;
GroupBox2.Caption:='Edita '+ModuloBD.qSS_QUpFamilia.FieldByName('descripcion').AsString;

end;

procedure TFormMuestraSubFamilia.Button2Click(Sender: TObject);
var
s,tablet_chk,activo_chk,grupomayor:String;
begin
if Nombre_Familia.Text='' then
begin
  ShowMessage('Debe ingresar nombre familia');
  Exit;
end;

if prioridad.Text='' then
   prioridad.Text:='0';

if tablet.Checked then
   tablet_chk:='1'
  else
   tablet_chk:='0';

if fam_activa.Checked then
   activo_chk:='1'
  else
   activo_chk:='0';

if ComboGrupoBox.KeyValue>0 then
  grupomayor:=ComboGrupoBox.KeyValue
 else
  begin
    ShowMessage('Debe Seleccionar Grupo Mayor');
    Exit;
  end;

 s:='Update familia set activo='+activo_chk+',tablet='+tablet_chk+',prioridad='+prioridad.Text
 +' ,id_grupomayor='+grupomayor+', descripcion='''+Nombre_Familia.Text+''' where id_familia='+FormMFamilia.qSS_QFamiliaId_Familia.AsString;
  ModuloBD.qSS_QUpFamilia.Close;
  ModuloBD.qSS_QUpFamilia.SQL.Clear;
  ModuloBD.qSS_QUpFamilia.SQL.Add(s);
Try
  ModuloBD.qSS_QUpFamilia.ExecSQL;
  ShowMessage('Familia Actualizada');
Except
  ShowMessage('No se logro Actualizar la Familia');
End;

end;

procedure TFormMuestraSubFamilia.DBGrid1DblClick(Sender: TObject);
begin
  //INDICA SI FAMILIA ES HAPPY HOUR
  if tSSFamiliaHappyHour.AsString='1' then
    FormIngresarFamilia.chkHappy.Checked:=True
  else
    FormIngresarFamilia.chkHappy.Checked:=False;

  if tSSfamiliatablet.AsString='1' then
    FormIngresarFamilia.chk_tablet.Checked:=True
   Else
    FormIngresarFamilia.chk_tablet.Checked:=False;

  if tSSfamiliaACTIVO.AsString='1' then
     FormIngresarFamilia.Act_familia.Checked:=True
    Else
     FormIngresarFamilia.Act_familia.Checked:=False;


  if tSSfamiliaprioridad.AsString='' then
    FormIngresarFamilia.txt_prioridad.Text:='0'
   Else
    FormIngresarFamilia.txt_prioridad.Text:=tSSfamiliaprioridad.AsString;

  Close;
end;

procedure TFormMuestraSubFamilia.prioridadKeyPress(Sender: TObject; var Key: Char);
begin
IF NOT (Key in['0'..'9',#8])THEN
   key := #0;

end;

procedure TFormMuestraSubFamilia.Button1Click(Sender: TObject);
begin
  cancelar.Checked:=true;
  FormMuestraSubFamilia.close;
end;
end.
