object FrmAdmin: TFrmAdmin
  Left = 420
  Top = 207
  AutoSize = True
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'FrmAdmin'
  ClientHeight = 326
  ClientWidth = 313
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 96
  TextHeight = 13
  object sgrid: TDBGrid
    Left = 2
    Top = 0
    Width = 310
    Height = 134
    Hint = 'Haga doble Click para Rescatar C'#243'digo de Producto'
    DataSource = DataSource
    Options = [dgTitles, dgIndicator, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentShowHint = False
    ReadOnly = True
    ShowHint = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = SConvenioDblClick
    OnKeyDown = sgridKeyDown
    Columns = <
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'id_cliente'
        Title.Caption = 'C'#243'digo de Cliente  '
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'RUT'
        Title.Caption = 'Rut  '
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NOMBRE'
        Title.Caption = 'Nombre  '
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'APELLIDOS'
        Title.Caption = 'Apellidos  '
        Visible = True
      end
      item
        Alignment = taLeftJustify
        Expanded = False
        FieldName = 'TOPE_CREDITO'
        Title.Caption = 'Tope de Credito  '
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'ID_CONVENIO'
        Title.Caption = 'C'#243'digo de Convenio  '
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'ID_PADRE'
        Title.Caption = 'C'#243'digo de Padre  '
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TIPO'
        Title.Caption = 'Tipo de Cliente  '
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'ID_CENTROCOSTO'
        Title.Caption = 'C'#243'digo de Centro de Costo  '
        Visible = True
      end>
  end
  object GroupBox1: TGroupBox
    Left = 0
    Top = 209
    Width = 169
    Height = 117
    Caption = 'Encontrar'
    TabOrder = 1
  end
  object EPatron: TEdit
    Left = 11
    Top = 234
    Width = 145
    Height = 21
    TabOrder = 2
    OnChange = EPatronChange
    OnExit = EPatronExit
    OnKeyDown = EPatronKeyDown
  end
  object GroupBox2: TGroupBox
    Left = 170
    Top = 209
    Width = 143
    Height = 117
    Caption = 'Ordenar Por'
    TabOrder = 3
    object RadioButton1: TRadioButton
      Left = 60
      Top = 22
      Width = 80
      Height = 17
      Hint = 'Haga Click aqu'#237' para Ordenar por Nombre de Cliente'
      Caption = 'Nombre'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = RadioButton1Click
    end
    object RadioButton2: TRadioButton
      Left = 5
      Top = 22
      Width = 57
      Height = 16
      Hint = 'Haga Click aqu'#237' para Ordenar por C'#243'digo de Cliente'
      Caption = 'C'#243'digo'
      Checked = True
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      TabStop = True
      OnClick = RadioButton2Click
    end
  end
  object SConvenio: TDBGrid
    Left = 2
    Top = 0
    Width = 310
    Height = 206
    Hint = 'Haga doble Click para Consulta de  Detalle de Tipos de Convenio'
    DataSource = DataSource
    Options = [dgTitles, dgIndicator, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentShowHint = False
    ReadOnly = True
    ShowHint = True
    TabOrder = 4
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = SConvenioDblClick
    OnKeyDown = sgridKeyDown
    Columns = <
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'Id_Tipo_Convenio'
        Title.Caption = 'C'#243'digo Composici'#243'n  '
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NOMBRE'
        Title.Caption = 'Nombre de Composici'#243'n'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Descripcion'
        Title.Caption = 'Descripci'#243'n de Composici'#243'n'
        Visible = True
      end>
  end
  object Button1: TButton
    Left = 31
    Top = 264
    Width = 113
    Height = 33
    Caption = 'Cancelar'
    TabOrder = 5
    OnClick = Button1Click
  end
  object Query: TQuery
    DatabaseName = 'BDPos'
    FilterOptions = [foCaseInsensitive]
    SQL.Strings = (
      'Select * From Clientes '
      'Where Tipo='#39'Persona'#39
      'Order By Id_Cliente')
    Left = 192
    Top = 88
    object Queryid_cliente: TIntegerField
      FieldName = 'id_cliente'
      Origin = 'BDPOS.clientes.id_cliente'
    end
    object QueryRUT: TStringField
      FieldName = 'RUT'
      Origin = 'BDPOS.clientes.RUT'
      Size = 9
    end
    object QueryNOMBRE: TStringField
      FieldName = 'NOMBRE'
      Origin = 'BDPOS.clientes.NOMBRE'
      Size = 40
    end
    object QueryAPELLIDOS: TStringField
      FieldName = 'APELLIDOS'
      Origin = 'BDPOS.clientes.APELLIDOS'
      Size = 18
    end
    object QueryACTIVIDAD: TStringField
      FieldName = 'ACTIVIDAD'
      Origin = 'BDPOS.clientes.ACTIVIDAD'
    end
    object QueryDIRECCION: TStringField
      FieldName = 'DIRECCION'
      Origin = 'BDPOS.clientes.DIRECCION'
      Size = 30
    end
    object QueryCOMUNA: TStringField
      FieldName = 'COMUNA'
      Origin = 'BDPOS.clientes.COMUNA'
      Size = 15
    end
    object QueryCIUDAD: TStringField
      FieldName = 'CIUDAD'
      Origin = 'BDPOS.clientes.CIUDAD'
      Size = 15
    end
    object QueryTELEFONO_CASA: TStringField
      FieldName = 'TELEFONO_CASA'
      Origin = 'BDPOS.clientes.TELEFONO_CASA'
    end
    object QueryTELEFONO_OF: TStringField
      FieldName = 'TELEFONO_OF'
      Origin = 'BDPOS.clientes.TELEFONO_OF'
    end
    object QueryOBSERVACIONES: TStringField
      FieldName = 'OBSERVACIONES'
      Origin = 'BDPOS.clientes.OBSERVACIONES'
      Size = 100
    end
    object QueryFECHA_INGRESO: TDateField
      FieldName = 'FECHA_INGRESO'
      Origin = 'BDPOS.clientes.FECHA_INGRESO'
    end
    object QueryFECHA_MODIFICACION: TDateField
      FieldName = 'FECHA_MODIFICACION'
      Origin = 'BDPOS.clientes.FECHA_MODIFICACION'
    end
    object QueryTOPE_CREDITO: TFloatField
      FieldName = 'TOPE_CREDITO'
      Origin = 'BDPOS.clientes.TOPE_CREDITO'
    end
    object QueryID_CONVENIO: TIntegerField
      FieldName = 'ID_CONVENIO'
      Origin = 'BDPOS.clientes.ID_CONVENIO'
    end
    object QueryID_PADRE: TIntegerField
      FieldName = 'ID_PADRE'
      Origin = 'BDPOS.clientes.ID_PADRE'
    end
    object QueryTIPO: TStringField
      FieldName = 'TIPO'
      Origin = 'BDPOS.clientes.TIPO'
      Size = 10
    end
    object QueryID_CENTROCOSTO: TIntegerField
      FieldName = 'ID_CENTROCOSTO'
      Origin = 'BDPOS.clientes.ID_CENTROCOSTO'
    end
    object QueryNROTARJETA: TStringField
      FieldName = 'NROTARJETA'
      Origin = 'BDPOS.clientes.NROTARJETA'
      Size = 50
    end
    object QueryINIBLOQ: TDateField
      FieldName = 'INIBLOQ'
      Origin = 'BDPOS.clientes.INIBLOQ'
    end
    object QueryFINBLOQ: TDateField
      FieldName = 'FINBLOQ'
      Origin = 'BDPOS.clientes.FINBLOQ'
    end
    object QueryBLOQUEADO: TFloatField
      FieldName = 'BLOQUEADO'
      Origin = 'BDPOS.clientes.BLOQUEADO'
    end
    object QueryCDIARIO: TIntegerField
      FieldName = 'CDIARIO'
      Origin = 'BDPOS.clientes.CDIARIO'
    end
    object QueryRAZONBLOQ: TStringField
      FieldName = 'RAZONBLOQ'
      Origin = 'BDPOS.clientes.RAZONBLOQ'
      Size = 100
    end
    object QueryDV: TStringField
      FieldName = 'DV'
      Origin = 'BDPOS.clientes.DV'
      FixedChar = True
      Size = 1
    end
    object QueryTOPE_CONSUMO: TFloatField
      FieldName = 'TOPE_CONSUMO'
      Origin = 'BDPOS.clientes.TOPE_CONSUMO'
    end
    object QueryACTIVO: TIntegerField
      FieldName = 'ACTIVO'
      Origin = 'BDPOS.clientes.ACTIVO'
    end
    object QueryUSA_DELIVERY: TIntegerField
      FieldName = 'USA_DELIVERY'
      Origin = 'BDPOS.clientes.USA_DELIVERY'
    end
    object Querysobregiro: TIntegerField
      FieldName = 'sobregiro'
      Origin = 'BDPOS.clientes.sobregiro'
    end
    object QueryCUMPLE: TDateField
      FieldName = 'CUMPLE'
      Origin = 'BDPOS.clientes.CUMPLE'
    end
    object QueryTIPO_PUNTAJE: TIntegerField
      FieldName = 'TIPO_PUNTAJE'
      Origin = 'BDPOS.clientes.TIPO_PUNTAJE'
    end
    object QueryPUNTAJE: TIntegerField
      FieldName = 'PUNTAJE'
      Origin = 'BDPOS.clientes.PUNTAJE'
    end
    object QueryEMAIL: TStringField
      FieldName = 'EMAIL'
      Origin = 'BDPOS.clientes.EMAIL'
      Size = 100
    end
    object QueryCREDITO_RESTRINGIDO: TIntegerField
      FieldName = 'CREDITO_RESTRINGIDO'
      Origin = 'BDPOS.clientes.CREDITO_RESTRINGIDO'
    end
    object QueryCREDITO_LIBRE: TIntegerField
      FieldName = 'CREDITO_LIBRE'
      Origin = 'BDPOS.clientes.CREDITO_LIBRE'
    end
    object Querysocio: TIntegerField
      FieldName = 'socio'
      Origin = 'BDPOS.clientes.socio'
    end
    object Queryid_operador: TIntegerField
      FieldName = 'id_operador'
      Origin = 'BDPOS.clientes.id_operador'
    end
    object QueryH_INI_BLOQUEO: TTimeField
      FieldName = 'H_INI_BLOQUEO'
      Origin = 'BDPOS.clientes.H_INI_BLOQUEO'
    end
    object QueryH_FIN_BLOQUEO: TTimeField
      FieldName = 'H_FIN_BLOQUEO'
      Origin = 'BDPOS.clientes.H_FIN_BLOQUEO'
    end
  end
  object DataSource: TDataSource
    DataSet = Query
    Left = 152
    Top = 88
  end
  object QTipo: TQuery
    DatabaseName = 'BDPos'
    FilterOptions = [foCaseInsensitive]
    SQL.Strings = (
      'Select * From Tipo_Convenio Order By Id_Tipo_Convenio')
    Left = 72
    Top = 88
    object QTipoId_Tipo_Convenio: TIntegerField
      FieldName = 'Id_Tipo_Convenio'
      Origin = 'BDPOS."Tipo_Convenio.DB".Id_Tipo_Convenio'
    end
    object QTipoNombre: TStringField
      FieldName = 'Nombre'
      Origin = 'BDPOS."Tipo_Convenio.DB".Nombre'
      Size = 30
    end
    object QTipoDescripcion: TStringField
      FieldName = 'Descripcion'
      Origin = 'BDPOS."Tipo_Convenio.DB".Descripcion'
      Size = 100
    end
  end
  object QCliente: TQuery
    DatabaseName = 'BDPos'
    FilterOptions = [foCaseInsensitive]
    SQL.Strings = (
      'Select *'
      'From Clientes'
      'Where Tipo='#39'Empresa'#39
      'Order By Id_Cliente')
    Left = 232
    Top = 88
    object QClienteid_cliente: TIntegerField
      FieldName = 'id_cliente'
      Origin = 'BDPOS.clientes.id_cliente'
    end
    object QClienteRUT: TStringField
      FieldName = 'RUT'
      Origin = 'BDPOS.clientes.RUT'
      Size = 9
    end
    object QClienteNOMBRE: TStringField
      FieldName = 'NOMBRE'
      Origin = 'BDPOS.clientes.NOMBRE'
      Size = 40
    end
    object QClienteAPELLIDOS: TStringField
      FieldName = 'APELLIDOS'
      Origin = 'BDPOS.clientes.APELLIDOS'
      Size = 18
    end
    object QClienteACTIVIDAD: TStringField
      FieldName = 'ACTIVIDAD'
      Origin = 'BDPOS.clientes.ACTIVIDAD'
    end
    object QClienteDIRECCION: TStringField
      FieldName = 'DIRECCION'
      Origin = 'BDPOS.clientes.DIRECCION'
      Size = 30
    end
    object QClienteCOMUNA: TStringField
      FieldName = 'COMUNA'
      Origin = 'BDPOS.clientes.COMUNA'
      Size = 15
    end
    object QClienteCIUDAD: TStringField
      FieldName = 'CIUDAD'
      Origin = 'BDPOS.clientes.CIUDAD'
      Size = 15
    end
    object QClienteTELEFONO_CASA: TStringField
      FieldName = 'TELEFONO_CASA'
      Origin = 'BDPOS.clientes.TELEFONO_CASA'
    end
    object QClienteTELEFONO_OF: TStringField
      FieldName = 'TELEFONO_OF'
      Origin = 'BDPOS.clientes.TELEFONO_OF'
    end
    object QClienteOBSERVACIONES: TStringField
      FieldName = 'OBSERVACIONES'
      Origin = 'BDPOS.clientes.OBSERVACIONES'
      Size = 100
    end
    object QClienteFECHA_INGRESO: TDateField
      FieldName = 'FECHA_INGRESO'
      Origin = 'BDPOS.clientes.FECHA_INGRESO'
    end
    object QClienteFECHA_MODIFICACION: TDateField
      FieldName = 'FECHA_MODIFICACION'
      Origin = 'BDPOS.clientes.FECHA_MODIFICACION'
    end
    object QClienteTOPE_CREDITO: TFloatField
      FieldName = 'TOPE_CREDITO'
      Origin = 'BDPOS.clientes.TOPE_CREDITO'
    end
    object QClienteID_CONVENIO: TIntegerField
      FieldName = 'ID_CONVENIO'
      Origin = 'BDPOS.clientes.ID_CONVENIO'
    end
    object QClienteID_PADRE: TIntegerField
      FieldName = 'ID_PADRE'
      Origin = 'BDPOS.clientes.ID_PADRE'
    end
    object QClienteTIPO: TStringField
      FieldName = 'TIPO'
      Origin = 'BDPOS.clientes.TIPO'
      Size = 10
    end
    object QClienteID_CENTROCOSTO: TIntegerField
      FieldName = 'ID_CENTROCOSTO'
      Origin = 'BDPOS.clientes.ID_CENTROCOSTO'
    end
    object QClienteNROTARJETA: TStringField
      FieldName = 'NROTARJETA'
      Origin = 'BDPOS.clientes.NROTARJETA'
      Size = 50
    end
    object QClienteINIBLOQ: TDateField
      FieldName = 'INIBLOQ'
      Origin = 'BDPOS.clientes.INIBLOQ'
    end
    object QClienteFINBLOQ: TDateField
      FieldName = 'FINBLOQ'
      Origin = 'BDPOS.clientes.FINBLOQ'
    end
    object QClienteBLOQUEADO: TFloatField
      FieldName = 'BLOQUEADO'
      Origin = 'BDPOS.clientes.BLOQUEADO'
    end
    object QClienteCDIARIO: TIntegerField
      FieldName = 'CDIARIO'
      Origin = 'BDPOS.clientes.CDIARIO'
    end
    object QClienteRAZONBLOQ: TStringField
      FieldName = 'RAZONBLOQ'
      Origin = 'BDPOS.clientes.RAZONBLOQ'
      Size = 100
    end
    object QClienteDV: TStringField
      FieldName = 'DV'
      Origin = 'BDPOS.clientes.DV'
      FixedChar = True
      Size = 1
    end
    object QClienteTOPE_CONSUMO: TFloatField
      FieldName = 'TOPE_CONSUMO'
      Origin = 'BDPOS.clientes.TOPE_CONSUMO'
    end
    object QClienteACTIVO: TIntegerField
      FieldName = 'ACTIVO'
      Origin = 'BDPOS.clientes.ACTIVO'
    end
    object QClienteUSA_DELIVERY: TIntegerField
      FieldName = 'USA_DELIVERY'
      Origin = 'BDPOS.clientes.USA_DELIVERY'
    end
    object QClientesobregiro: TIntegerField
      FieldName = 'sobregiro'
      Origin = 'BDPOS.clientes.sobregiro'
    end
    object QClienteCUMPLE: TDateField
      FieldName = 'CUMPLE'
      Origin = 'BDPOS.clientes.CUMPLE'
    end
    object QClienteTIPO_PUNTAJE: TIntegerField
      FieldName = 'TIPO_PUNTAJE'
      Origin = 'BDPOS.clientes.TIPO_PUNTAJE'
    end
    object QClientePUNTAJE: TIntegerField
      FieldName = 'PUNTAJE'
      Origin = 'BDPOS.clientes.PUNTAJE'
    end
    object QClienteEMAIL: TStringField
      FieldName = 'EMAIL'
      Origin = 'BDPOS.clientes.EMAIL'
      Size = 100
    end
    object QClienteCREDITO_RESTRINGIDO: TIntegerField
      FieldName = 'CREDITO_RESTRINGIDO'
      Origin = 'BDPOS.clientes.CREDITO_RESTRINGIDO'
    end
    object QClienteCREDITO_LIBRE: TIntegerField
      FieldName = 'CREDITO_LIBRE'
      Origin = 'BDPOS.clientes.CREDITO_LIBRE'
    end
    object QClientesocio: TIntegerField
      FieldName = 'socio'
      Origin = 'BDPOS.clientes.socio'
    end
    object QClienteid_operador: TIntegerField
      FieldName = 'id_operador'
      Origin = 'BDPOS.clientes.id_operador'
    end
    object QClienteH_INI_BLOQUEO: TTimeField
      FieldName = 'H_INI_BLOQUEO'
      Origin = 'BDPOS.clientes.H_INI_BLOQUEO'
    end
    object QClienteH_FIN_BLOQUEO: TTimeField
      FieldName = 'H_FIN_BLOQUEO'
      Origin = 'BDPOS.clientes.H_FIN_BLOQUEO'
    end
  end
  object TClie: TTable
    DatabaseName = 'BDPos'
    FilterOptions = [foCaseInsensitive]
    TableName = 'clientes'
    Left = 272
    Top = 88
  end
end
