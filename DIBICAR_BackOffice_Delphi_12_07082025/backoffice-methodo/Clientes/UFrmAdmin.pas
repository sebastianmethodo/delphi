unit UFrmAdmin;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, Grids, DBGrids, StdCtrls, AppEvnts;

type
  TFrmAdmin = class(TForm)
    sgrid: TDBGrid;
    Query: TQuery;
    DataSource: TDataSource;
    GroupBox1: TGroupBox;
    EPatron: TEdit;
    GroupBox2: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    QTipo: TQuery;
    SConvenio: TDBGrid;
    QTipoId_Tipo_Convenio: TIntegerField;
    QTipoNombre: TStringField;
    QTipoDescripcion: TStringField;
    QCliente: TQuery;
    TClie: TTable;
    Button1: TButton;
    QClienteid_cliente: TIntegerField;
    QClienteRUT: TStringField;
    QClienteNOMBRE: TStringField;
    QClienteAPELLIDOS: TStringField;
    QClienteACTIVIDAD: TStringField;
    QClienteDIRECCION: TStringField;
    QClienteCOMUNA: TStringField;
    QClienteCIUDAD: TStringField;
    QClienteTELEFONO_CASA: TStringField;
    QClienteTELEFONO_OF: TStringField;
    QClienteOBSERVACIONES: TStringField;
    QClienteFECHA_INGRESO: TDateField;
    QClienteFECHA_MODIFICACION: TDateField;
    QClienteTOPE_CREDITO: TFloatField;
    QClienteID_CONVENIO: TIntegerField;
    QClienteID_PADRE: TIntegerField;
    QClienteTIPO: TStringField;
    QClienteID_CENTROCOSTO: TIntegerField;
    QClienteNROTARJETA: TStringField;
    QClienteINIBLOQ: TDateField;
    QClienteFINBLOQ: TDateField;
    QClienteBLOQUEADO: TFloatField;
    QClienteCDIARIO: TIntegerField;
    QClienteRAZONBLOQ: TStringField;
    QClienteDV: TStringField;
    QClienteTOPE_CONSUMO: TFloatField;
    QClienteACTIVO: TIntegerField;
    QClienteUSA_DELIVERY: TIntegerField;
    QClientesobregiro: TIntegerField;
    QClienteCUMPLE: TDateField;
    QClienteTIPO_PUNTAJE: TIntegerField;
    QClientePUNTAJE: TIntegerField;
    QClienteEMAIL: TStringField;
    QClienteCREDITO_RESTRINGIDO: TIntegerField;
    QClienteCREDITO_LIBRE: TIntegerField;
    QClientesocio: TIntegerField;
    QClienteid_operador: TIntegerField;
    QClienteH_INI_BLOQUEO: TTimeField;
    QClienteH_FIN_BLOQUEO: TTimeField;
    Queryid_cliente: TIntegerField;
    QueryRUT: TStringField;
    QueryNOMBRE: TStringField;
    QueryAPELLIDOS: TStringField;
    QueryACTIVIDAD: TStringField;
    QueryDIRECCION: TStringField;
    QueryCOMUNA: TStringField;
    QueryCIUDAD: TStringField;
    QueryTELEFONO_CASA: TStringField;
    QueryTELEFONO_OF: TStringField;
    QueryOBSERVACIONES: TStringField;
    QueryFECHA_INGRESO: TDateField;
    QueryFECHA_MODIFICACION: TDateField;
    QueryTOPE_CREDITO: TFloatField;
    QueryID_CONVENIO: TIntegerField;
    QueryID_PADRE: TIntegerField;
    QueryTIPO: TStringField;
    QueryID_CENTROCOSTO: TIntegerField;
    QueryNROTARJETA: TStringField;
    QueryINIBLOQ: TDateField;
    QueryFINBLOQ: TDateField;
    QueryBLOQUEADO: TFloatField;
    QueryCDIARIO: TIntegerField;
    QueryRAZONBLOQ: TStringField;
    QueryDV: TStringField;
    QueryTOPE_CONSUMO: TFloatField;
    QueryACTIVO: TIntegerField;
    QueryUSA_DELIVERY: TIntegerField;
    Querysobregiro: TIntegerField;
    QueryCUMPLE: TDateField;
    QueryTIPO_PUNTAJE: TIntegerField;
    QueryPUNTAJE: TIntegerField;
    QueryEMAIL: TStringField;
    QueryCREDITO_RESTRINGIDO: TIntegerField;
    QueryCREDITO_LIBRE: TIntegerField;
    Querysocio: TIntegerField;
    Queryid_operador: TIntegerField;
    QueryH_INI_BLOQUEO: TTimeField;
    QueryH_FIN_BLOQUEO: TTimeField;
    procedure EPatronChange(Sender: TObject);
    procedure EPatronExit(Sender: TObject);
    procedure EPatronKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure RadioButton2Click(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure SConvenioDblClick(Sender: TObject);
    procedure sgridKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Button1Click(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
    Sw:String;
  end;

var
  FrmAdmin: TFrmAdmin;

implementation

uses UFrmIngresarConvenio, UFrmIngConvenioEmpresa,UFrmIngresarCentroCosto;

{$R *.DFM}

procedure TFrmAdmin.EPatronChange(Sender: TObject);
begin
  if (Sw='Persona')  Then
   begin
    Query.Filtered:=True;
    Query.Filter:='Nombre='+#39+EPatron.Text+'*'+#39;
   end;
 if (Sw='Empresa') or (Sw='Empresa2') Then
   begin
    QCliente.Filtered:=True;
    QCliente.Filter:='Nombre='+#39+EPatron.Text+'*'+#39;
   end;
 if Sw='Tipo' then
    begin
      QTipo.Filtered:=True;
      QTipo.Filter:='Nombre='+#39+EPatron.Text+'*'+#39;
    end;
end;

procedure TFrmAdmin.EPatronExit(Sender: TObject);
begin
  if (Sw='Persona') then
   begin
      if (EPatron.Text <> '') then
      begin
        Query.Filtered:=True;
        Query.Filter:='Nombre='+#39+EPatron.Text+'*'+#39;
      end;
      if (Epatron.Text='') then
         Query.Filtered:=False;
   end;
  if (Sw='Empresa') or (Sw='Empresa2') then
   begin
      if (EPatron.Text <> '') then
      begin
        QCliente.Filtered:=True;
        QCliente.Filter:='Nombre='+#39+EPatron.Text+'*'+#39;
      end;
      if (Epatron.Text='') then
         QCliente.Filtered:=False;
   end;
  if (EPatron.Text <> '') And (Sw='Tipo') then
  begin
    QTipo.Filtered:=True;
    QTipo.Filter:='Nombre='+#39+EPatron.Text+'*'+#39;
  end
  else
   if (Epatron.Text='') And (Sw='Tipo') then
     QTipo.Filtered:=False;
end;

procedure TFrmAdmin.EPatronKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) and ((Sw='Persona') or ((Sw='Empresa') or (Sw='Empresa2'))) then
     Sgrid.SetFocus
   else
     if (Key = VK_RETURN) and (Sw='Tipo') then
       SConvenio.SetFocus;
end;

procedure TFrmAdmin.RadioButton2Click(Sender: TObject);
begin
   if Sw='Persona' then
    begin
       Query.Close;
       Query.Open;
       //DataSource.DataSet.Refresh;
       Sgrid.Refresh;
    end;
   if Sw='Tipo' then
     begin
       QTipo.Close;
       QTipo.Sql.Clear;
       QTipo.Sql.Add('Select * From Tipo_Convenio Order By Id_Tipo_Convenio');
       QTipo.Open;
       //DataSource.DataSet.Refresh;
       SConvenio.Refresh;
     end;
   if (Sw='Empresa') or (Sw='Empresa2') then
    begin
       QCliente.Close;
       QCliente.Open;
       //DataSource.DataSet.Refresh;
       Sgrid.Refresh;
    end;
end;

procedure TFrmAdmin.RadioButton1Click(Sender: TObject);
var
  Persona:String;
begin
   Persona:='Persona';
   if Sw='Persona' then
    begin
       Query.Close;
       Query.Sql.Clear;
       Query.Sql.Add('Select * From Clientes Where Tipo='+'"'+Persona+'"'+'Order By Nombre');
       Query.Open;
       //DataSource.DataSet.Refresh;
       Sgrid.Refresh;
    end;
   if Sw='Tipo' then
    begin
       QTipo.Close;
       QTipo.Sql.Clear;
       QTipo.Sql.Add('Select * From Tipo_Convenio Order By Nombre');
       QTipo.Open;
       //DataSource.DataSet.Refresh;
       SConvenio.Refresh;
    end;
   if (Sw='Empresa') or (Sw='Empresa2') then
    begin
       Persona:='Empresa';
       QCliente.Close;
       QCliente.Sql.Clear;
       QCliente.Sql.Add('Select * From Clientes Where Tipo='+'"'+Persona+'"'+'Order By Nombre');
       QCliente.Open;
       //DataSource.DataSet.Refresh;
       Sgrid.Refresh;
    end;
end;

procedure TFrmAdmin.SConvenioDblClick(Sender: TObject);
begin
  if (Sw='Persona') then
   begin
    FrmIngresarConvenio.CodClie.Text:=Sgrid.Fields[0].AsString;
    FrmIngresarConvenio.NomClie.Text:=Sgrid.Fields[2].AsString;
    FrmIngresarConvenio.Sw1:=True;
   end;
  if Sw='Tipo' then
    begin
     FrmIngresarConvenio.CodTip.Text:=SConvenio.Fields[0].AsString;
     FrmIngresarConvenio.NomTip.Text:=SConvenio.Fields[1].AsString;
     FrmIngresarConvenio.Sw2:=True;
    end;
  if (Sw='Empresa') then
   begin
    FrmIngresarConvenio.CodClie.Text:=Sgrid.Fields[0].AsString;
    FrmIngresarConvenio.NomClie.Text:=Sgrid.Fields[2].AsString;
    FrmIngresarConvenio.Sw1:=True;
   end;
  if (Sw='Empleado') then
   begin
    FrmIngConvenioEmpresa.SgridF.Rows[FrmIngConvenioEmpresa.SgridF.Row].Strings[0]:=Sgrid.Fields[0].AsString;
    FrmIngConvenioEmpresa.SgridF.Rows[FrmIngConvenioEmpresa.SgridF.Row].Strings[1]:=Sgrid.Fields[1].AsString;
    FrmIngConvenioEmpresa.SgridF.Rows[FrmIngConvenioEmpresa.SgridF.Row].Strings[2]:=Sgrid.Fields[2].AsString;
   end;
  if (Sw='Empresa2') then
   begin
    FrmIngresarCentroCosto.Sw1:=True;
   end;
  Close;
end;

procedure TFrmAdmin.sgridKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key in [VK_RETURN]) then SConvenioDblClick(Sender);
end;



procedure TFrmAdmin.Button1Click(Sender: TObject);
begin
     Close;
end;

end.
