unit UFrmIngConvenioEmpresa;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, StdCtrls, Db, DBTables, Mask, Buttons,shared, Vcl.DBCtrls, Vcl.ExtCtrls;

type
  TFrmIngConvenioEmpresa = class(TForm)
    Cancela: TButton;
    Graba: TButton;
    GroupBox2: TGroupBox;
    SgridF: TStringGrid;
    DesAsiganConvenio: TButton;
    AsignaConvenio: TButton;
    DesAsignaCentro: TButton;
    AsignaCentro: TButton;
    GroupBox3: TGroupBox;
    Convenios: TComboBox;
    GroupBox4: TGroupBox;
    Centros: TComboBox;
    Button2: TButton;
    TClientes: TTable;
    QCentros: TQuery;
    QConvenios: TQuery;
    QWork: TQuery;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    FiltroCentro: TComboBox;
    Label2: TLabel;
    TConvenio: TTable;
    TCentro: TTable;
    QFiltroConvenio: TQuery;
    QFiltroCentro: TQuery;
    AsigTC: TBitBtn;
    PTC: TGroupBox;
    TConsumo: TEdit;
    TCentroID_CENTROCOSTO: TIntegerField;
    TCentroID_CLIENTE: TIntegerField;
    TCentroNOMBRE: TStringField;
    TConvenioID_CLIENTE: TIntegerField;
    TConvenioID_TIPO_CONVENIO: TIntegerField;
    TConvenioINICIO: TDateField;
    TConvenioFIN: TDateField;
    TConvenioNOMBRE: TStringField;
    TConvenioDESCRIPCION: TStringField;
    TConvenioINICIOBLOQUEO: TDateField;
    TConvenioTERMBLOQUEO: TDateField;
    TConvenioDIA_PAGO: TFloatField;
    TConvenioOBSERVACION: TStringField;
    TConvenioBLOQUEADO: TFloatField;
    QConveniosID_CLIENTE: TIntegerField;
    QConveniosID_TIPO_CONVENIO: TIntegerField;
    QConveniosINICIO: TDateField;
    QConveniosFIN: TDateField;
    QConveniosNOMBRE: TStringField;
    QConveniosDESCRIPCION: TStringField;
    QConveniosINICIOBLOQUEO: TDateField;
    QConveniosTERMBLOQUEO: TDateField;
    QConveniosDIA_PAGO: TFloatField;
    QConveniosOBSERVACION: TStringField;
    QConveniosBLOQUEADO: TFloatField;
    QCentrosID_CENTROCOSTO: TIntegerField;
    QCentrosID_CLIENTE: TIntegerField;
    QCentrosNOMBRE: TStringField;
    QWorkID_CLIENTE: TIntegerField;
    QWorkID_TIPO_CONVENIO: TIntegerField;
    QWorkINICIO: TDateField;
    QWorkFIN: TDateField;
    QWorkNOMBRE: TStringField;
    QWorkDESCRIPCION: TStringField;
    QWorkINICIOBLOQUEO: TDateField;
    QWorkTERMBLOQUEO: TDateField;
    QWorkDIA_PAGO: TFloatField;
    QWorkOBSERVACION: TStringField;
    QWorkBLOQUEADO: TFloatField;
    QFiltroConvenioID_CONVENIO: TFloatField;
    QFiltroConvenioID_CLIENTE: TIntegerField;
    QFiltroConvenioID_TIPO_CONVENIO: TIntegerField;
    QFiltroConvenioINICIO: TDateField;
    QFiltroConvenioFIN: TDateField;
    QFiltroConvenioNOMBRE: TStringField;
    QFiltroConvenioDESCRIPCION: TStringField;
    QFiltroConvenioINICIOBLOQUEO: TDateField;
    QFiltroConvenioTERMBLOQUEO: TDateField;
    QFiltroConvenioDIA_PAGO: TFloatField;
    QFiltroConvenioOBSERVACION: TStringField;
    QFiltroConvenioBLOQUEADO: TFloatField;
    QFiltroConvenioID_CLIENTE_1: TIntegerField;
    QFiltroConvenioRUT: TStringField;
    QFiltroConvenioNOMBRE_1: TStringField;
    QFiltroConvenioAPELLIDOS: TStringField;
    QFiltroConvenioACTIVIDAD: TStringField;
    QFiltroConvenioDIRECCION: TStringField;
    QFiltroConvenioCOMUNA: TStringField;
    QFiltroConvenioCIUDAD: TStringField;
    QFiltroConvenioTELEFONO_CASA: TStringField;
    QFiltroConvenioTELEFONO_OF: TStringField;
    QFiltroConvenioOBSERVACIONES: TStringField;
    QFiltroConvenioFECHA_INGRESO: TStringField;
    QFiltroConvenioFECHA_MODIFICACION: TDateField;
    QFiltroConvenioTOPE_CREDITO: TFloatField;
    QFiltroConvenioID_CONVENIO_1: TIntegerField;
    QFiltroConvenioID_PADRE: TIntegerField;
    QFiltroConvenioTIPO: TStringField;
    QFiltroConvenioID_CENTROCOSTO: TIntegerField;
    QFiltroConvenioNROTARJETA: TStringField;
    QFiltroConvenioINIBLOQ: TDateField;
    QFiltroConvenioFINBLOQ: TDateField;
    QFiltroConvenioBLOQUEADO_1: TFloatField;
    QFiltroConvenioCDIARIO: TIntegerField;
    QFiltroConvenioRAZONBLOQ: TStringField;
    QFiltroConvenioDV: TStringField;
    QFiltroConvenioTOPE_CONSUMO: TFloatField;
    QFiltroCentroID_CENTROCOSTO: TIntegerField;
    QFiltroCentroID_CLIENTE: TIntegerField;
    QFiltroCentroNOMBRE: TStringField;
    QFiltroCentroID_CLIENTE_1: TIntegerField;
    QFiltroCentroRUT: TStringField;
    QFiltroCentroNOMBRE_1: TStringField;
    QFiltroCentroAPELLIDOS: TStringField;
    QFiltroCentroACTIVIDAD: TStringField;
    QFiltroCentroDIRECCION: TStringField;
    QFiltroCentroCOMUNA: TStringField;
    QFiltroCentroCIUDAD: TStringField;
    QFiltroCentroTELEFONO_CASA: TStringField;
    QFiltroCentroTELEFONO_OF: TStringField;
    QFiltroCentroOBSERVACIONES: TStringField;
    QFiltroCentroFECHA_INGRESO: TStringField;
    QFiltroCentroFECHA_MODIFICACION: TDateField;
    QFiltroCentroTOPE_CREDITO: TFloatField;
    QFiltroCentroID_CONVENIO: TIntegerField;
    QFiltroCentroID_PADRE: TIntegerField;
    QFiltroCentroTIPO: TStringField;
    QFiltroCentroID_CENTROCOSTO_1: TIntegerField;
    QFiltroCentroNROTARJETA: TStringField;
    QFiltroCentroINIBLOQ: TDateField;
    QFiltroCentroFINBLOQ: TDateField;
    QFiltroCentroBLOQUEADO: TFloatField;
    QFiltroCentroCDIARIO: TIntegerField;
    QFiltroCentroRAZONBLOQ: TStringField;
    QFiltroCentroDV: TStringField;
    QFiltroCentroTOPE_CONSUMO: TFloatField;
    QConveniosID_CONVENIO: TIntegerField;
    QWorkID_CONVENIO: TIntegerField;
    TConvenioID_CONVENIO: TIntegerField;
    TClientesid_cliente: TIntegerField;
    TClientesRUT: TStringField;
    TClientesNOMBRE: TStringField;
    TClientesAPELLIDOS: TStringField;
    TClientesACTIVIDAD: TStringField;
    TClientesDIRECCION: TStringField;
    TClientesCOMUNA: TStringField;
    TClientesCIUDAD: TStringField;
    TClientesTELEFONO_CASA: TStringField;
    TClientesTELEFONO_OF: TStringField;
    TClientesOBSERVACIONES: TStringField;
    TClientesFECHA_INGRESO: TDateField;
    TClientesFECHA_MODIFICACION: TDateField;
    TClientesTOPE_CREDITO: TFloatField;
    TClientesID_CONVENIO: TIntegerField;
    TClientesID_PADRE: TIntegerField;
    TClientesTIPO: TStringField;
    TClientesID_CENTROCOSTO: TIntegerField;
    TClientesNROTARJETA: TStringField;
    TClientesINIBLOQ: TDateField;
    TClientesFINBLOQ: TDateField;
    TClientesBLOQUEADO: TFloatField;
    TClientesCDIARIO: TIntegerField;
    TClientesRAZONBLOQ: TStringField;
    TClientesDV: TStringField;
    TClientesTOPE_CONSUMO: TFloatField;
    TClientesACTIVO: TIntegerField;
    TClientesUSA_DELIVERY: TIntegerField;
    TClientessobregiro: TIntegerField;
    TClientesCUMPLE: TDateField;
    TClientesTIPO_PUNTAJE: TIntegerField;
    TClientesPUNTAJE: TIntegerField;
    TClientesEMAIL: TStringField;
    TClientesCREDITO_RESTRINGIDO: TIntegerField;
    TClientesCREDITO_LIBRE: TIntegerField;
    TClientessocio: TIntegerField;
    TClientesid_operador: TIntegerField;
    TClientesH_INI_BLOQUEO: TTimeField;
    TClientesH_FIN_BLOQUEO: TTimeField;
    FiltroConvenio: TComboBox;
    ds_Conv: TDataSource;
    qConv: TQuery;
    GroupBox5: TGroupBox;
    GroupBox6: TGroupBox;
    cbx_Conv: TDBLookupComboBox;
    chk_todos_conv: TCheckBox;
    chk_sin_conv: TCheckBox;
    GroupBox7: TGroupBox;
    ds_centro_costo: TDataSource;
    cbx_centro_costo: TDBLookupComboBox;
    qCentroCosto: TQuery;
    chk_todos_CC: TCheckBox;
    chk_sin_CC: TCheckBox;
    Txt_BuscaNombre: TEdit;
    procedure CancelaClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure AsignaConvenioClick(Sender: TObject);
    procedure ModificaCodigoConvenio(CodCliente,CodConvenio:String);
    procedure ModificaCodigoCentro(CodCliente,CodCentro:String);
    procedure DesAsiganConvenioClick(Sender: TObject);
    procedure AsignaCentroClick(Sender: TObject);
    procedure DesAsignaCentroClick(Sender: TObject);
    procedure FiltroConvenioChange(Sender: TObject);
    procedure FiltroCentroChange(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure GrabaClick(Sender: TObject);
    procedure AgregaListaConvenio(var i,j:Integer);
    procedure AsigTCClick(Sender: TObject);
    procedure TConsumoExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure chk_todos_convClick(Sender: TObject);
    procedure chk_sin_convClick(Sender: TObject);
    procedure cbx_ConvClick(Sender: TObject);
    procedure chk_sin_CCClick(Sender: TObject);
    procedure chk_todos_CCClick(Sender: TObject);
    procedure cbx_centro_costoClick(Sender: TObject);
    procedure LlenaGrilla(convenio,centro_costo:string);
    procedure Txt_BuscaNombreChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Sw1,Sw2:Boolean;
    Fila:TStringList;
    Clie:String;
    SwOk:Boolean;
    Indice:Integer;
  end;

type
  Empleado=Record
     Id_Cliente,Rut,Nombre,Id_Centro,Id_Convenio,Tope_Consumo:String;
  end;
  Arreglo=Array[1..10000] of Empleado;    //#200 empleados Máx por Empresa

var
  FrmIngConvenioEmpresa: TFrmIngConvenioEmpresa;
  Funcionario:Arreglo;

implementation

uses UFrmMConvenio,UFrmIngresarConvenio,UFrmMCentroCosto, DmBD;

{$R *.DFM}

procedure TFrmIngConvenioEmpresa.AgregaListaConvenio(var i,j:Integer);
var
  SwL,SwBus:Boolean;
begin
     SwL:=True;
     Fila:=TStringList.Create;
     with Fila do
      begin
         Add(Funcionario[j].Id_Cliente);
         Add(Funcionario[j].Rut);
         Add(Funcionario[j].Nombre);

         TCentro.Open;
         SwBus:=True;
         while (Not TCentro.Eof) and (SwBus) do
         begin
           if TCentroId_CentroCosto.AsString = Funcionario[j].Id_Centro then begin
             Add(TCentroNombre.AsString);
             SwBus:=False;
           end
           else
             TCentro.Next;
         end;

         TCentro.Close;

         if SwBus=True then Add('');

         SwBus:=True;

         TConvenio.Open;
         TConvenio.First;
         while (Not TConvenio.Eof) And (SwBus) do begin
           if TConvenioId_Convenio.AsString = Funcionario[j].Id_Convenio then begin
             Add(TConvenioNombre.AsString);
             SwBus:=False;
           end
           else
             TConvenio.Next;
         end;
         if SwBus=True then Add('');

         TConvenio.Close;

         Add(Funcionario[j].tope_consumo);

      end;//with Fila
      SgridF.Rows[i]:=Fila;
      Fila.Free;
      if SwL then
      i:=i+1;
     j:=j+1;
     SgridF.RowCount:=SgridF.RowCount+1;
end;

procedure TFrmIngConvenioEmpresa.ModificaCodigoConvenio(CodCliente,CodConvenio:String);
var
 i:Integer;
 SwBus:Boolean;
begin
   SwBus:=True;
   i:=1;
   while (i<=Indice) and (SwBus) do
    begin
      if Funcionario[i].Id_Cliente=CodCliente then
       begin
         Funcionario[i].Id_Convenio:=CodConvenio;
         SwBus:=False;
       end;
      Inc(i);
    end;
end;

procedure TFrmIngConvenioEmpresa.ModificaCodigoCentro(CodCliente,CodCentro:String);
var
 i:Integer;
 SwBus:Boolean;
begin
   SwBus:=True;
   i:=1;
   while (i<=Indice) and (SwBus) do
    begin
      if Funcionario[i].Id_Cliente=CodCliente then
       begin
         Funcionario[i].Id_Centro:=CodCentro;
         SwBus:=False;
       end
      else
        Inc(i);
    end;
end;

procedure TFrmIngConvenioEmpresa.CancelaClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmIngConvenioEmpresa.cbx_centro_costoClick(Sender: TObject);
begin
    if cbx_centro_costo.KeyValue <> -1 then begin
        chk_todos_CC.Checked:=False;
        chk_sin_CC.Checked:=False;
        chk_todos_conv.Checked:=False;
        chk_sin_conv.Checked:=False;
        cbx_conv.KeyValue:=-1;

        LlenaGrilla('',IntToStr(cbx_centro_costo.KeyValue));
    end;
end;

procedure TFrmIngConvenioEmpresa.cbx_ConvClick(Sender: TObject);
begin
    if cbx_conv.KeyValue <> -1 then begin
        chk_todos_conv.Checked:=False;
        chk_sin_conv.Checked:=False;
        chk_todos_cc.Checked:=False;
        chk_sin_cc.Checked:=False;
        cbx_centro_costo.KeyValue:=-1;

        LlenaGrilla(IntToStr(cbx_conv.KeyValue),'');
    end;
end;

procedure TFrmIngConvenioEmpresa.chk_sin_CCClick(Sender: TObject);
begin
    if chk_sin_CC.Checked then begin
        chk_todos_CC.Checked:=False;
        chk_todos_conv.Checked:=False;
        chk_sin_conv.Checked:=False;
        cbx_conv.KeyValue:=-1;
        cbx_centro_costo.KeyValue:=-1;

        LlenaGrilla('','SIN_CC');
    end;
end;

procedure TFrmIngConvenioEmpresa.chk_sin_convClick(Sender: TObject);
begin
    if chk_sin_conv.Checked then begin
        chk_todos_conv.Checked:=False;
        chk_todos_cc.Checked:=False;
        chk_sin_cc.Checked:=False;
        cbx_centro_costo.KeyValue:=-1;
        cbx_conv.KeyValue:=-1;

        LlenaGrilla('SIN_CONVENIO','');
    end;
end;

procedure TFrmIngConvenioEmpresa.chk_todos_CCClick(Sender: TObject);
begin
    if chk_todos_CC.Checked then begin
        chk_sin_CC.Checked:=False;
        chk_todos_conv.Checked:=False;
        chk_sin_conv.Checked:=False;
        cbx_conv.KeyValue:=-1;
        cbx_centro_costo.KeyValue:=-1;

        LlenaGrilla('','TODOS');
    end;
end;

procedure TFrmIngConvenioEmpresa.chk_todos_convClick(Sender: TObject);
begin
    if chk_todos_conv.Checked then begin
        chk_sin_conv.Checked:=False;
        chk_todos_cc.Checked:=False;
        chk_sin_cc.Checked:=False;
        cbx_centro_costo.KeyValue:=-1;
        cbx_conv.KeyValue:=-1;

        LlenaGrilla('TODOS','');
    end;
end;

procedure TFrmIngConvenioEmpresa.LlenaGrilla(convenio: string; centro_costo: string);
var
  i:integer;
  s:string;
  FiltroConvenio,FiltroCentroCosto:string;
begin
  if (convenio='TODOS') or (convenio='') then
     FiltroConvenio:=''
  else
     if convenio='SIN_CONVENIO' then
        FiltroConvenio:=' and (id_convenio is NULL or id_convenio=0) '
     else
        FiltroConvenio:=' and id_convenio='+convenio;

  if (centro_costo='TODOS') or (centro_costo='') then
     FiltroCentroCosto:=''
  else
     if centro_costo='SIN_CC' then
        FiltroCentroCosto:=' and id_centrocosto=""'
     else
        FiltroCentroCosto:=' and id_centrocosto="'+centro_costo+'"';

  for i:=1 to SgridF.RowCount-1 do
    SgridF.Rows[i].Clear;
  SgridF.RowCount :=2;

  i:=1;
  Indice:=i;
  s:='select id_cliente,nombre,id_centrocosto,rut,tope_consumo,id_convenio from Clientes where id_padre='+(FrmIngresarConvenio.CodClie.Text)
            +' and activo=1 '
            +FiltroConvenio
            +FiltroCentroCosto
            +' order by nombre';
  PQuery(ModuloBD.qvacia,s,'o','');
  while Not ModuloBD.qvacia.Eof do begin
     Fila := TStringList.Create;
     with Fila do begin
        Add(ModuloBD.qvacia.Fieldbyname('Id_Cliente').AsString);
        Add(ModuloBD.qvacia.Fieldbyname('rut').AsString);
        Add(ModuloBD.qvacia.Fieldbyname('Nombre').AsString);
        if ModuloBD.qvacia.Fieldbyname('Id_CentroCosto').AsString<>'' then begin
             s:='select nombre from Centro_Costo Where Id_CentroCosto='+ModuloBD.qvacia.Fieldbyname('Id_CentroCosto').AsString;
             PQuery(ModuloBD.qVacia2,s,'o','');
             Add(ModuloBD.qVacia2.FieldByName('nombre').AsString);
        end
        else
           Add('');

        if ModuloBD.qvacia.Fieldbyname('Id_Convenio').AsString<>'' then begin
             s:='select nombre from Convenio Where Id_Convenio='+ModuloBD.qvacia.Fieldbyname('Id_Convenio').AsString;
             PQuery(ModuloBD.qVacia2,s,'o','');
             Add(ModuloBD.qVacia2.fieldbyname('Nombre').AsString);
        end
        else
           Add('');

        Add(ModuloBD.qvacia.Fieldbyname('Tope_consumo').AsString);
     end;
     SgridF.Rows[i]:=Fila;
     Indice:=i;

     //Llenado Arreglo de Funcionarios
     with Funcionario[Indice] do begin
            Id_Cliente:=ModuloBD.qvacia.Fieldbyname('Id_Cliente').AsString;
            Rut:=ModuloBD.qvacia.Fieldbyname('Rut').AsString;
            Nombre:=ModuloBD.qvacia.Fieldbyname('Nombre').AsString;
            Id_Centro:=ModuloBD.qvacia.Fieldbyname('Id_CentroCosto').AsString;
            Id_Convenio:=ModuloBD.qvacia.Fieldbyname('Id_Convenio').AsString;
            Tope_Consumo:=ModuloBD.qvacia.Fieldbyname('Tope_Consumo').AsString;
     end;
     Fila.Free;
     i:=i+1;
     SgridF.RowCount:=SgridF.RowCount+1;

     ModuloBD.qvacia.next;
  end;

end;

procedure TFrmIngConvenioEmpresa.FormActivate(Sender: TObject);
var
 i:Integer;
 squery,s:string;
begin
  //Llenando StringGrid de Funcionarios
  i:=1;
  Indice:=i;
  squery:='select id_cliente,nombre,id_centrocosto,rut,tope_consumo,id_convenio from Clientes where id_padre='+(FrmIngresarConvenio.CodClie.Text)
            +' and activo=1 order by nombre';
  PQuery(ModuloBD.qvacia,squery,'o','FrmIngConvenioEmpresa:Seleccionando funcionarios por convenio');
  while Not ModuloBD.qvacia.Eof do begin
     If ModuloBD.qvacia.Fieldbyname('Id_Cliente').AsString='27' then
       squery:='';

     Fila := TStringList.Create;
     with Fila do begin
        Add(ModuloBD.qvacia.Fieldbyname('Id_Cliente').AsString);
        Add(ModuloBD.qvacia.Fieldbyname('rut').AsString);
        Add(ModuloBD.qvacia.Fieldbyname('Nombre').AsString);
        if ModuloBD.qvacia.Fieldbyname('Id_CentroCosto').AsString<>'' then begin
             s:='select nombre from Centro_Costo Where Id_CentroCosto='+ModuloBD.qvacia.Fieldbyname('Id_CentroCosto').AsString;
             PQuery(ModuloBD.qVacia2,s,'o','');
             Add(ModuloBD.qVacia2.FieldByName('nombre').AsString);
        end
        else
           Add('');

        if ModuloBD.qvacia.Fieldbyname('Id_Convenio').AsString<>'' then begin
             s:='select nombre from Convenio Where Id_Convenio='+ModuloBD.qvacia.Fieldbyname('Id_Convenio').AsString;
             PQuery(ModuloBD.qVacia2,s,'o','');
             Add(ModuloBD.qVacia2.fieldbyname('Nombre').AsString);
        end
        else
           Add('');

        Add(ModuloBD.qvacia.Fieldbyname('Tope_consumo').AsString);
     end;
     SgridF.Rows[i]:=Fila;
     Indice:=i;

     //Llenado Arreglo de Funcionarios
     with Funcionario[Indice] do begin
            Id_Cliente:=ModuloBD.qvacia.Fieldbyname('Id_Cliente').AsString;
            Rut:=ModuloBD.qvacia.Fieldbyname('Rut').AsString;
            Nombre:=ModuloBD.qvacia.Fieldbyname('Nombre').AsString;
            Id_Centro:=ModuloBD.qvacia.Fieldbyname('Id_CentroCosto').AsString;
            Id_Convenio:=ModuloBD.qvacia.Fieldbyname('Id_Convenio').AsString;
            Tope_Consumo:=ModuloBD.qvacia.Fieldbyname('Tope_Consumo').AsString;
     end;
     Fila.Free;
     i:=i+1;
     SgridF.RowCount:=SgridF.RowCount+1;

     ModuloBD.qvacia.next;
  end;
  if SgridF.RowCount > 2 then
      SgridF.RowCount:=SgridF.RowCount-1;

  {Lleno los Combobox de los filtros}
  qConv.Close;
  qConv.SQL.Clear;
  s:='select id_convenio, nombre from convenio where id_cliente='+FrmIngresarConvenio.CodClie.Text
       +' order by nombre';
  qConv.SQL.Add(s);
  qConv.Open;
  Convenios.Clear;
  Convenios.Items.Add('Sin Convenio');
  while Not(qConv.Eof) do begin
      Convenios.Items.Add(qConv.FieldByName('nombre').AsString);
      qConv.Next;
  end;

  qCentroCosto.Close;
  qCentroCosto.SQL.Clear;
  s:='select id_centrocosto, nombre from centro_costo where id_cliente='+FrmIngresarConvenio.CodClie.Text
       +' order by nombre';
  qCentroCosto.SQL.Add(s);
  qCentroCosto.Open;
  Centros.Clear;
  centros.Items.Add('Sin Centro de Costo');
  while Not(qCentroCosto.Eof) do begin
     Centros.Items.Add(qCentroCosto.FieldByName('nombre').AsString);
     qCentroCosto.Next;
  end;

  cbx_centro_costo.KeyValue:=-1;
  cbx_conv.KeyValue:=-1;
  chk_todos_conv.Checked:=False;
  chk_sin_conv.Checked:=False;
  chk_todos_cc.Checked:=False;
  chk_sin_cc.Checked:=False;
  Txt_BuscaNombre.Text:='';

    if ESCONDE_RUT then
   begin
     SgridF.ColWidths[1]:=-1;
   end;


end;

procedure TFrmIngConvenioEmpresa.FormCreate(Sender: TObject);
begin
    SgridF.Rows[1].Strings[0]:='';
    SgridF.Rows[1].Strings[1]:='';
    SgridF.Rows[1].Strings[2]:='';
    SgridF.Rows[1].Strings[3]:='';
    SgridF.Rows[1].Strings[4]:='';
    Fila := TStringList.Create;
    with Fila do
     begin
         Add('Id_Cliente     ');
         Add('Rut            ');
         Add('Nombre         ');
         Add('Nombre Centro  ');
         Add('Nombre Convenio');
         Add('Consumo');
     end;
  if ESCONDE_RUT then
   begin
     SgridF.ColWidths[1]:=-1;
   end;

    SgridF.Rows[0]:=Fila;
    Fila.Free;
end;

procedure TFrmIngConvenioEmpresa.AsignaConvenioClick(Sender: TObject);
var
  SwCo:Boolean;
  M:Integer;
begin
   if Convenios.Text='' then begin
     ShowMessage('No ha Seleccionado Convenio');
     exit;
   end;

   If Convenios.Text='Sin Convenio' then begin
      for M:=SgridF.Selection.Top to SgridF.Selection.Bottom do
        if (SgridF.Rows[M].Strings[0]<>'') then begin
           SgridF.Rows[M].Strings[4]:='';
           ModificaCodigoConvenio(SgridF.Rows[M].Strings[0],'');
        end;
      exit;
   end;

   SwCo:=True;
   TConvenio.Open;
   TConvenio.First;

   while (Not TConvenio.Eof) And (SwCo) do begin
     if TConvenioNombre.AsString=Convenios.Text then begin
        for M:=SgridF.Selection.Top to SgridF.Selection.Bottom do
           if (SgridF.Rows[M].Strings[0]<>'') then begin
               SgridF.Rows[M].Strings[4]:=Convenios.Text;
               ModificaCodigoConvenio(SgridF.Rows[M].Strings[0],TConvenioId_Convenio.AsString);
           end;

           SwCo:=False;
     end
     else
       TConvenio.Next;
   end;

   TConvenio.Close;

end;

procedure TFrmIngConvenioEmpresa.DesAsiganConvenioClick(Sender: TObject);
var
 M:Integer;
begin
    for M:=SgridF.Selection.Top to SgridF.Selection.Bottom do
     begin
        ModificaCodigoConvenio(SgridF.Rows[M].Strings[0],'');
        SgridF.Rows[M].Strings[4]:='';
     end;
end;

procedure TFrmIngConvenioEmpresa.AsignaCentroClick(Sender: TObject);
var
  SwCo:Boolean;
  M:Integer;
begin
   if Centros.Text='' then
     ShowMessage('No ha Seleccionado Centro de Costo')
   else
    if Centros.Text =  'Sin Centro de Costo' then
     begin
        for M:=SgridF.Selection.Top to SgridF.Selection.Bottom do
         if (SgridF.Rows[M].Strings[0]<>'') then
           begin
             SgridF.Rows[M].Strings[3]:='';
             ModificaCodigoCentro(SgridF.Rows[M].Strings[0],'');
           end;
     end
    else
     begin
        SwCo:=True;
        TCentro.Open;
        TCentro.First;
        while (Not TCentro.Eof) And (SwCo) do
         begin
           if TCentroNombre.AsString=Centros.Text then
            begin
             for M:=SgridF.Selection.Top to SgridF.Selection.Bottom do
               if (SgridF.Rows[M].Strings[0]<>'') then
                 begin
                  SgridF.Rows[M].Strings[3]:=Centros.Text;
                  ModificaCodigoCentro(SgridF.Rows[M].Strings[0],TCentroId_CentroCosto.AsString);
                 end;
             SwCo:=False;
            end
           else
             TCentro.Next;
         end;
     end;
end;

procedure TFrmIngConvenioEmpresa.DesAsignaCentroClick(Sender: TObject);
var
 M:Integer;
begin
    for M:=SgridF.Selection.Top to SgridF.Selection.Bottom do
     begin
        ModificaCodigoCentro(SgridF.Rows[M].Strings[0],'');
        SgridF.Rows[M].Strings[3]:='';
     end;
end;

procedure TFrmIngConvenioEmpresa.FiltroConvenioChange(Sender: TObject);
var
  i,j:Integer;
  CodCon,CodCen,QueDiceCentro:String;
  SwBus,SwL:Boolean;
begin
  for i:=1 to SgridF.RowCount-1 do
    SgridF.Rows[i].Clear; //:=SgridF.Rows[SgridF.RowCount];
  SgridF.RowCount :=2;
{

}
    SwBus:=True;
    TConvenio.Open;
    TConvenio.First;
    while (Not TConvenio.Eof) and (SwBus)do
      if TConvenioNombre.AsString=FiltroConvenio.Text then
       begin
         CodCon:=TConvenioId_Convenio.AsString;
         SwBus:=False;
       end
      else
        TConvenio.Next;
    TConvenio.Close;

    CodCen:='';
    if ((FiltroCentro.Text<>'') and (FiltroCentro.Text<>'Todos los Centros'))
      and (FiltroCentro.Text<>'Sin Centro de Costo') then
       begin
          SwBus:=True;
          TCentro.Open;
          TCentro.First;
          while (Not TCentro.Eof) and (SwBus)do
            if TCentroNombre.AsString=FiltroCentro.Text then
             begin
               CodCen:=TCentroId_CentroCosto.AsString;
               SwBus:=False;
             end
            else
              TCentro.Next;
          TCentro.Close;
          QueDiceCentro:='Otro';
       end;
    if FiltroCentro.Text='' then
      QueDiceCentro:='Nada';
    if FiltroCentro.Text='Todos los Centro' then
       QueDiceCentro:='Todos';
    if FiltroCentro.Text='Sin Centro de Costo' then
      QueDiceCentro:='Sin';
    i:=1;
    j:=i;
    if (FiltroConvenio.Text<>'Todos los Convenios') and (FiltroConvenio.Text<>'Sin Convenio')then
     begin
         j:=1;
         while j<=Indice do
          begin
            SwL:=False;
            if (QueDiceCentro='Otro') then
             begin
                if (Funcionario[j].Id_Convenio=CodCon) and (Funcionario[j].Id_Centro=CodCen) then
                   AgregaListaConvenio(i,j)
                else
                  j:=j+1;
             end
            else
              if (QueDiceCentro='Todos') then
                begin
                  if (Funcionario[j].Id_Convenio=CodCon) then
                     AgregaListaConvenio(i,j)
                  else
                    j:=j+1;
                end
              else
                 if (QueDiceCentro='Sin') then
                  begin
                    if (Funcionario[j].Id_Convenio=CodCon) and (Funcionario[j].Id_Centro='') then
                       AgregaListaConvenio(i,j)
                    else
                      j:=j+1;
                  end
                 else
                   if (QueDiceCentro='Nada') or (QueDiceCentro='') then
                    begin
                      if (Funcionario[j].Id_Convenio=CodCon) then
                         AgregaListaConvenio(i,j)
                      else
                        j:=j+1;
                    end
          end;//while i<=Indice do
     end
    else
      if (FiltroConvenio.Text='Todos los Convenios') then
       begin
           j:=1;
           while j<=Indice do
            begin
              SwL:=False;
              if (QueDiceCentro='Otro') then
               begin
                  if (Funcionario[j].Id_Centro=CodCen) then
                     AgregaListaConvenio(i,j)
                  else
                    j:=j+1;
               end
              else
                if (QueDiceCentro='Todos') then
                  AgregaListaConvenio(i,j)
                else
                   if (QueDiceCentro='Sin') then
                    begin
                      if (Funcionario[j].Id_Centro='') then
                         AgregaListaConvenio(i,j)
                      else
                        j:=j+1;
                    end
                   else
                     if (QueDiceCentro='Nada') or (QueDiceCentro='') then
                        AgregaListaConvenio(i,j);
            end;//while i<=Indice do
       end
      else
        if (FiltroConvenio.Text='Sin Convenio') then
         begin
             j:=1;
             while j<=Indice do
              begin
                SwL:=False;
                if (QueDiceCentro='Otro') then
                 begin
                    if (Funcionario[j].Id_Convenio='') and (Funcionario[j].Id_Centro=CodCen) then
                       AgregaListaConvenio(i,j)
                    else
                      j:=j+1;
                 end
                else
                  if (QueDiceCentro='Todos') then
                   begin
                     if (Funcionario[j].Id_Convenio='') then
                       AgregaListaConvenio(i,j)
                     else
                       J:=J+1;
                   end
                  else
                     if (QueDiceCentro='Sin') then
                      begin
                        if (Funcionario[j].Id_Convenio='') and (Funcionario[j].Id_Centro='') then
                           AgregaListaConvenio(i,j)
                        else
                          j:=j+1;
                      end
                     else
                       if (QueDiceCentro='Nada') or (QueDiceCentro='') then
                         begin
                           if (Funcionario[j].Id_Convenio='') then
                            AgregaListaConvenio(i,j)
                           else
                             J:=J+1;
                         end;
              end;//while i<=Indice do
         end;
    if SgridF.Rows[1].Strings[0]<>'' then
      SgridF.RowCount:=SgridF.RowCount-1;
end;

procedure TFrmIngConvenioEmpresa.FiltroCentroChange(Sender: TObject);
var
  i,j:Integer;
  SwBus:Boolean;
  CodCen,CodCon,QueDiceConvenio:String;
  SwL:Boolean;
begin
    for i:=1 to SgridF.RowCount-1 do
     SgridF.Rows[i]:=SgridF.Rows[SgridF.RowCount];
    i:=1;
    SgridF.RowCount :=2;
    SgridF.Rows[1].Strings[0]:='';
    SgridF.Rows[1].Strings[1]:='';
    SgridF.Rows[1].Strings[2]:='';
    SgridF.Rows[1].Strings[3]:='';
    SgridF.Rows[1].Strings[4]:='';
    Fila := TStringList.Create;
    with Fila do
     begin
         Add('Id_Cliente     ');
         Add('Rut            ');
         Add('Nombre         ');
         Add('Nombre Centro  ');
         Add('Nombre Convenio');
     end;
    SgridF.Rows[0]:=Fila;
    Fila.Free;
    SwBus:=True;
    TCentro.Open;
    TCentro.First;
    while (Not TCentro.Eof) and (SwBus)do
      if TCentroNombre.AsString=FiltroCentro.Text then
       begin
         CodCen:=TCentroId_CentroCosto.AsString;
         SwBus:=False;
       end
      else
        TCentro.Next;
    TCentro.Close;
    CodCon:='';
    if ((FiltroConvenio.Text<>'') and (FiltroConvenio.Text<>'Todos los Convenios'))
      and (FiltroConvenio.Text<>'Sin Convenio') then
       begin
          SwBus:=True;
          TConvenio.Open;
          TConvenio.First;
          while (Not TConvenio.Eof) and (SwBus)do
            if TConvenioNombre.AsString=FiltroConvenio.Text then
             begin
               CodCon:=TConvenioId_Convenio.AsString;
               SwBus:=False;
             end
            else
              TConvenio.Next;
          TConvenio.Close;
          QueDiceConvenio:='Otro';
       end;
    if FiltroConvenio.Text='' then
      QueDiceConvenio:='Nada';
    if FiltroConvenio.Text='Todos los Convenios' then
       QueDiceConvenio:='Todos';
    if FiltroConvenio.Text='Sin Convenio' then
      QueDiceConvenio:='Sin';
    i:=1;
    j:=i;
    if (FiltroCentro.Text<>'Todos los Centros') and (FiltroCentro.Text<>'Sin Centro de Costo')then
     begin
         j:=1;
         while j<=Indice do
          begin
            SwL:=False;
            if (QueDiceConvenio='Otro') then
             begin
                if (Funcionario[j].Id_Centro=CodCen) and (Funcionario[j].Id_Convenio=CodCon) then
                   AgregaListaConvenio(i,j)
                else
                  j:=j+1;
             end
            else
              if (QueDiceConvenio='Todos') then
                begin
                  if (Funcionario[j].Id_Centro=CodCen) then
                     AgregaListaConvenio(i,j)
                  else
                    j:=j+1;
                end
              else
                 if (QueDiceConvenio='Sin') then
                  begin
                    if (Funcionario[j].Id_Centro=CodCen) and (Funcionario[j].Id_Convenio='') then
                       AgregaListaConvenio(i,j)
                    else
                      j:=j+1;
                  end
                 else
                   if (QueDiceConvenio='Nada') or (QueDiceConvenio='') then
                    begin
                      if (Funcionario[j].Id_Centro=CodCen) then
                         AgregaListaConvenio(i,j)
                      else
                        j:=j+1;
                    end
          end;//while i<=Indice do
     end
    else
      if (FiltroCentro.Text='Todos los Centros') then
       begin
           j:=1;
           while j<=Indice do
            begin
              SwL:=False;
              if (QueDiceConvenio='Otro') then
               begin
                  if (Funcionario[j].Id_Convenio=CodCon) then
                     AgregaListaConvenio(i,j)
                  else
                    j:=j+1;
               end
              else
                if (QueDiceConvenio='Todos') then
                  AgregaListaConvenio(i,j)
                else
                   if (QueDiceConvenio='Sin') then
                    begin
                      if (Funcionario[j].Id_Convenio='') then
                         AgregaListaConvenio(i,j)
                      else
                        j:=j+1;
                    end
                   else
                     if (QueDiceConvenio='Nada') or (QueDiceConvenio='') then
                        AgregaListaConvenio(i,j)
            end;//while i<=Indice do
       end
      else
        if (FiltroConvenio.Text='Sin Centro de Costo') then
         begin
             j:=1;
             while j<=Indice do
              begin
                SwL:=False;
                if (QueDiceConvenio='Otro') then
                 begin
                    if (Funcionario[j].Id_Centro='') and (Funcionario[j].Id_Convenio=CodCon) then
                       AgregaListaConvenio(i,j)
                    else
                      j:=j+1;
                 end
                else
                  if (QueDiceConvenio='Todos') then
                   begin
                     if (Funcionario[j].Id_Centro='') then
                      AgregaListaConvenio(i,j)
                     else
                       J:=J+1;
                   end
                  else
                     if (QueDiceConvenio='Sin') then
                      begin
                        if (Funcionario[j].Id_Centro='') and (Funcionario[j].Id_Convenio='') then
                           AgregaListaConvenio(i,j)
                        else
                          j:=j+1;
                      end
                     else
                       if (QueDiceConvenio='Nada') or (QueDiceConvenio='') then
                         begin
                           if (Funcionario[j].Id_Centro='') then
                            AgregaListaConvenio(i,j)
                           else
                             J:=J+1;
                         end;
              end;//while i<=Indice do
         end;
    if SgridF.Rows[1].Strings[0]<>'' then
      SgridF.RowCount:=SgridF.RowCount-1;
end;

procedure TFrmIngConvenioEmpresa.Button2Click(Sender: TObject);
begin
   FrmMCentroCosto.QCentroCosto.Params[0].Text:=FrmIngresarConvenio.CodClie.Text;
   FrmMCentroCosto.ShowModal;
   FrmMCentroCosto.Destroy;
   Application.CreateForm(TFrmMCentroCosto, FrmMCentroCosto);
   Centros.Clear;
   FiltroCentro.Clear;
   Centros.Items.Add('Sin Centro de Costo');
   FiltroCentro.Items.Add('Sin Centro de Costo');
   FiltroCentro.Items.Add('Todos los Centros');
   QCentros.Close;
   QCentros.Sql.Clear;
   QCentros.Sql.Add('Select * From Centro_Costo Where Id_Cliente='+FrmIngresarConvenio.CodClie.Text);
   QCentros.Open;
   while Not QCentros.Eof do
    begin
     Centros.Items.Add(QCentrosNombre.Asstring);
     FiltroCentro.Items.Add(QCentrosNombre.Asstring);
     QCentros.Next;
    end;
   QCentros.Close;
end;

procedure TFrmIngConvenioEmpresa.GrabaClick(Sender: TObject);
var
 SwBus:Boolean;
 i:Integer;
 s,tmp1,tmp2:string;

begin
     TClientes.Open;
     i:=1;
     while (i<=Indice) do
      begin
        if Funcionario[i].Id_Cliente<>'' then
         begin
             tmp1:=Funcionario[i].Id_Centro;
             tmp2:=Funcionario[i].Id_Convenio;

             If trim(tmp1)='' then tmp1:='0';
             If trim(tmp2)='' then tmp2:='0';


             s:='update clientes set '
             +' id_centrocosto="'+tmp1+'",'
             +' id_convenio="'+tmp2+'"'
             +' where id_cliente='+Funcionario[i].Id_Cliente;

             PQuery(QWork,s,'e','INGCONVENIOEMPRESA:Actualizando id_convenio');
         end;
        i:=i+1;
      end;
     TClientes.Close;
     FrmIngConvenioEmpresa.Close;
end;

procedure TFrmIngConvenioEmpresa.AsigTCClick(Sender: TObject);
var
  i:Integer;
  s:string;
begin
   for i:=SgridF.Selection.Top to SgridF.Selection.Bottom do
     if (SgridF.Rows[i].Strings[0]<>'') then begin
        s:='update Clientes set tope_consumo='
         + TConsumo.text
         +' where id_cliente='
         +SgridF.Rows[i].Strings[0];
        PQuery(QWork,s,'e','INGCONVENIOEMPRESA:Actgualizando tope consumo cliente');
        SgridF.Rows[i].Strings[5]:=TConsumo.text;
     end;
end;

procedure TFrmIngConvenioEmpresa.TConsumoExit(Sender: TObject);
var code,i:Integer ;
begin
  Val(TConsumo.Text, I, Code);
  if Code<>0 then begin
    showmessage('Debe ingresar un valor mayor que cero como Tope para el consumo');
    TConsumo.text:='';
    Tconsumo.setfocus;
  end;
end;

procedure TFrmIngConvenioEmpresa.Txt_BuscaNombreChange(Sender: TObject);
var
  i,Indice:integer;
  s:string;
begin
  for i:=1 to SgridF.RowCount-1 do
    SgridF.Rows[i].Clear;
  SgridF.RowCount :=2;

  i:=1;
  Indice:=i;
  s:='select id_cliente,nombre,id_centrocosto,rut,tope_consumo,id_convenio from Clientes where id_padre='+(FrmIngresarConvenio.CodClie.Text)
            +' and activo=1 '
            +' and Upper(nombre) like "%'+Txt_BuscaNombre.Text+'%" '
            +' order by nombre';
  PQuery(ModuloBD.qvacia,s,'o','');
  while Not ModuloBD.qvacia.Eof do begin
     Fila := TStringList.Create;
     with Fila do begin
        Add(ModuloBD.qvacia.Fieldbyname('Id_Cliente').AsString);
        Add(ModuloBD.qvacia.Fieldbyname('rut').AsString);
        Add(ModuloBD.qvacia.Fieldbyname('Nombre').AsString);
        if ModuloBD.qvacia.Fieldbyname('Id_CentroCosto').AsString<>'' then begin
             s:='select nombre from Centro_Costo Where Id_CentroCosto='+ModuloBD.qvacia.Fieldbyname('Id_CentroCosto').AsString;
             PQuery(ModuloBD.qVacia2,s,'o','');
             Add(ModuloBD.qVacia2.FieldByName('nombre').AsString);
        end
        else
           Add('');

        if ModuloBD.qvacia.Fieldbyname('Id_Convenio').AsString<>'' then begin
             s:='select nombre from Convenio Where Id_Convenio='+ModuloBD.qvacia.Fieldbyname('Id_Convenio').AsString;
             PQuery(ModuloBD.qVacia2,s,'o','');
             Add(ModuloBD.qVacia2.fieldbyname('Nombre').AsString);
        end
        else
           Add('');

        Add(ModuloBD.qvacia.Fieldbyname('Tope_consumo').AsString);
     end;
     SgridF.Rows[i]:=Fila;
     Indice:=i;

     //Llenado Arreglo de Funcionarios
     with Funcionario[Indice] do begin
            Id_Cliente:=ModuloBD.qvacia.Fieldbyname('Id_Cliente').AsString;
            Rut:=ModuloBD.qvacia.Fieldbyname('Rut').AsString;
            Nombre:=ModuloBD.qvacia.Fieldbyname('Nombre').AsString;
            Id_Centro:=ModuloBD.qvacia.Fieldbyname('Id_CentroCosto').AsString;
            Id_Convenio:=ModuloBD.qvacia.Fieldbyname('Id_Convenio').AsString;
            Tope_Consumo:=ModuloBD.qvacia.Fieldbyname('Tope_Consumo').AsString;
     end;
     Fila.Free;
     i:=i+1;
     SgridF.RowCount:=SgridF.RowCount+1;

     ModuloBD.qvacia.next;
  end;

end;

end.
