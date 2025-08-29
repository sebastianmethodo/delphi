object FrmIngConvenioEmpresa: TFrmIngConvenioEmpresa
  Left = 205
  Top = 136
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Convenios/Centros de Costo por Funcionarios'
  ClientHeight = 389
  ClientWidth = 863
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnActivate = FormActivate
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Cancela: TButton
    Left = 360
    Top = 332
    Width = 105
    Height = 25
    Hint = 'Haga click aqu'#237' para Cerrar la Ventana sin Guardar los Datos'
    Caption = '&Cancelar'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 8
    OnClick = CancelaClick
  end
  object GroupBox2: TGroupBox
    Left = 0
    Top = 8
    Width = 634
    Height = 217
    Caption = 'Funcionarios '
    TabOrder = 4
    object SgridF: TStringGrid
      Left = 9
      Top = 24
      Width = 616
      Height = 177
      ColCount = 6
      DefaultColWidth = 90
      FixedCols = 0
      RowCount = 2
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goRowSelect]
      ParentShowHint = False
      ScrollBars = ssVertical
      ShowHint = False
      TabOrder = 0
      ColWidths = (
        2
        79
        197
        115
        136
        57)
    end
  end
  object DesAsiganConvenio: TButton
    Left = 640
    Top = 49
    Width = 33
    Height = 34
    Hint = 'Haga click para DesAsociar Convenio a Funcionario'
    Caption = '>>'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 0
    OnClick = DesAsiganConvenioClick
  end
  object AsignaConvenio: TButton
    Left = 640
    Top = 16
    Width = 33
    Height = 33
    Hint = 'Haga click para Asociar Convenio a Funcionario'
    Caption = '<<'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
    OnClick = AsignaConvenioClick
  end
  object DesAsignaCentro: TButton
    Left = 640
    Top = 128
    Width = 33
    Height = 33
    Hint = 'Haga click para DesAsociar Centro de Costo a Funcionario'
    Caption = '>>'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 2
    OnClick = DesAsignaCentroClick
  end
  object AsignaCentro: TButton
    Left = 640
    Top = 96
    Width = 33
    Height = 33
    Hint = 'Haga click para Asociar Centro de Costo a Funcionario'
    Caption = '<<'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 3
    OnClick = AsignaCentroClick
  end
  object GroupBox3: TGroupBox
    Left = 677
    Top = 8
    Width = 178
    Height = 75
    Caption = 'Convenios'
    TabOrder = 5
    object Convenios: TComboBox
      Left = 8
      Top = 29
      Width = 161
      Height = 21
      Hint = 'Haga click para Seleccionar Convenio'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
    end
  end
  object GroupBox4: TGroupBox
    Left = 679
    Top = 88
    Width = 176
    Height = 73
    Caption = 'Centros de  Costo'
    TabOrder = 6
    object Centros: TComboBox
      Left = 8
      Top = 16
      Width = 161
      Height = 21
      Hint = 'Haga click para Seleccionar Centro de Costo'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
    end
    object Button2: TButton
      Left = 24
      Top = 43
      Width = 129
      Height = 25
      Hint = 'Haga click para Llamar al Administrador de Centro de Costo'
      Caption = 'A&dministrador'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = Button2Click
    end
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 352
    Width = 209
    Height = 29
    Caption = 'Filtrar Funcionario por '
    TabOrder = 9
    Visible = False
    object Label1: TLabel
      Left = 16
      Top = 22
      Width = 50
      Height = 13
      Caption = 'Convenios'
    end
    object Label2: TLabel
      Left = 33
      Top = 73
      Width = 81
      Height = 13
      Caption = 'Centros de Costo'
    end
    object FiltroCentro: TComboBox
      Left = 33
      Top = 92
      Width = 185
      Height = 21
      Hint = 'Haga click para Filtrar por Centro de Costo'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnChange = FiltroCentroChange
    end
    object FiltroConvenio: TComboBox
      Left = 16
      Top = 41
      Width = 177
      Height = 21
      Hint = 'Haga click para Filtrar por Convenio'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      Visible = False
      OnChange = FiltroConvenioChange
    end
  end
  object AsigTC: TBitBtn
    Left = 640
    Top = 176
    Width = 33
    Height = 33
    Caption = '<<'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 10
    OnClick = AsigTCClick
  end
  object PTC: TGroupBox
    Left = 677
    Top = 168
    Width = 178
    Height = 57
    Caption = 'Tope Consumo'
    TabOrder = 11
    object TConsumo: TEdit
      Left = 9
      Top = 18
      Width = 126
      Height = 21
      TabOrder = 0
      Text = '0'
      OnExit = TConsumoExit
    end
  end
  object GroupBox5: TGroupBox
    Left = 0
    Top = 231
    Width = 265
    Height = 74
    Caption = ' Filtrar por CONVENIO '
    TabOrder = 12
    object cbx_Conv: TDBLookupComboBox
      Left = 16
      Top = 20
      Width = 240
      Height = 21
      KeyField = 'id_convenio'
      ListField = 'nombre'
      ListSource = ds_Conv
      TabOrder = 0
      OnClick = cbx_ConvClick
    end
    object chk_todos_conv: TCheckBox
      Left = 16
      Top = 47
      Width = 97
      Height = 17
      Caption = 'Todos'
      TabOrder = 1
      OnClick = chk_todos_convClick
    end
    object chk_sin_conv: TCheckBox
      Left = 159
      Top = 47
      Width = 97
      Height = 17
      Caption = 'Sin Convenio'
      TabOrder = 2
      OnClick = chk_sin_convClick
    end
  end
  object GroupBox6: TGroupBox
    Left = 271
    Top = 231
    Width = 265
    Height = 74
    Caption = ' Filtrar por CENTRO DE COSTO '
    TabOrder = 13
    object cbx_centro_costo: TDBLookupComboBox
      Left = 16
      Top = 20
      Width = 240
      Height = 21
      KeyField = 'id_centrocosto'
      ListField = 'nombre'
      ListSource = ds_centro_costo
      TabOrder = 0
      OnClick = cbx_centro_costoClick
    end
    object chk_todos_CC: TCheckBox
      Left = 16
      Top = 47
      Width = 97
      Height = 17
      Caption = 'Todos'
      TabOrder = 1
      OnClick = chk_todos_CCClick
    end
    object chk_sin_CC: TCheckBox
      Left = 151
      Top = 47
      Width = 106
      Height = 17
      Caption = 'Sin Centro Costo'
      TabOrder = 2
      OnClick = chk_sin_CCClick
    end
  end
  object GroupBox7: TGroupBox
    Left = 542
    Top = 231
    Width = 211
    Height = 74
    Caption = ' Filtrar por NOMBRE Funcionario'
    TabOrder = 14
    object Txt_BuscaNombre: TEdit
      Left = 16
      Top = 24
      Width = 185
      Height = 21
      TabOrder = 0
      OnChange = Txt_BuscaNombreChange
    end
  end
  object Graba: TButton
    Left = 249
    Top = 332
    Width = 105
    Height = 25
    Hint = 'Haga click aqu'#237' para Grabar Convenio '
    Caption = '&Aceptar'
    Default = True
    ParentShowHint = False
    ShowHint = True
    TabOrder = 7
    OnClick = GrabaClick
  end
  object TClientes: TTable
    DatabaseName = 'BDPos'
    TableName = 'clientes'
    Left = 640
    Top = 256
    object TClientesid_cliente: TIntegerField
      FieldName = 'id_cliente'
    end
    object TClientesRUT: TStringField
      FieldName = 'RUT'
      Size = 9
    end
    object TClientesNOMBRE: TStringField
      FieldName = 'NOMBRE'
      Size = 40
    end
    object TClientesAPELLIDOS: TStringField
      FieldName = 'APELLIDOS'
      Size = 18
    end
    object TClientesACTIVIDAD: TStringField
      FieldName = 'ACTIVIDAD'
    end
    object TClientesDIRECCION: TStringField
      FieldName = 'DIRECCION'
      Size = 30
    end
    object TClientesCOMUNA: TStringField
      FieldName = 'COMUNA'
      Size = 15
    end
    object TClientesCIUDAD: TStringField
      FieldName = 'CIUDAD'
      Size = 15
    end
    object TClientesTELEFONO_CASA: TStringField
      FieldName = 'TELEFONO_CASA'
    end
    object TClientesTELEFONO_OF: TStringField
      FieldName = 'TELEFONO_OF'
    end
    object TClientesOBSERVACIONES: TStringField
      FieldName = 'OBSERVACIONES'
      Size = 100
    end
    object TClientesFECHA_INGRESO: TDateField
      FieldName = 'FECHA_INGRESO'
    end
    object TClientesFECHA_MODIFICACION: TDateField
      FieldName = 'FECHA_MODIFICACION'
    end
    object TClientesTOPE_CREDITO: TFloatField
      FieldName = 'TOPE_CREDITO'
    end
    object TClientesID_CONVENIO: TIntegerField
      FieldName = 'ID_CONVENIO'
    end
    object TClientesID_PADRE: TIntegerField
      FieldName = 'ID_PADRE'
    end
    object TClientesTIPO: TStringField
      FieldName = 'TIPO'
      Size = 10
    end
    object TClientesID_CENTROCOSTO: TIntegerField
      FieldName = 'ID_CENTROCOSTO'
    end
    object TClientesNROTARJETA: TStringField
      FieldName = 'NROTARJETA'
      Size = 50
    end
    object TClientesINIBLOQ: TDateField
      FieldName = 'INIBLOQ'
    end
    object TClientesFINBLOQ: TDateField
      FieldName = 'FINBLOQ'
    end
    object TClientesBLOQUEADO: TFloatField
      FieldName = 'BLOQUEADO'
    end
    object TClientesCDIARIO: TIntegerField
      FieldName = 'CDIARIO'
    end
    object TClientesRAZONBLOQ: TStringField
      FieldName = 'RAZONBLOQ'
      Size = 100
    end
    object TClientesDV: TStringField
      FieldName = 'DV'
      FixedChar = True
      Size = 1
    end
    object TClientesTOPE_CONSUMO: TFloatField
      FieldName = 'TOPE_CONSUMO'
    end
    object TClientesACTIVO: TIntegerField
      FieldName = 'ACTIVO'
    end
    object TClientesUSA_DELIVERY: TIntegerField
      FieldName = 'USA_DELIVERY'
    end
    object TClientessobregiro: TIntegerField
      FieldName = 'sobregiro'
    end
    object TClientesCUMPLE: TDateField
      FieldName = 'CUMPLE'
    end
    object TClientesTIPO_PUNTAJE: TIntegerField
      FieldName = 'TIPO_PUNTAJE'
    end
    object TClientesPUNTAJE: TIntegerField
      FieldName = 'PUNTAJE'
    end
    object TClientesEMAIL: TStringField
      FieldName = 'EMAIL'
      Size = 100
    end
    object TClientesCREDITO_RESTRINGIDO: TIntegerField
      FieldName = 'CREDITO_RESTRINGIDO'
    end
    object TClientesCREDITO_LIBRE: TIntegerField
      FieldName = 'CREDITO_LIBRE'
    end
    object TClientessocio: TIntegerField
      FieldName = 'socio'
    end
    object TClientesid_operador: TIntegerField
      FieldName = 'id_operador'
    end
    object TClientesH_INI_BLOQUEO: TTimeField
      FieldName = 'H_INI_BLOQUEO'
    end
    object TClientesH_FIN_BLOQUEO: TTimeField
      FieldName = 'H_FIN_BLOQUEO'
    end
  end
  object QCentros: TQuery
    DatabaseName = 'BDPos'
    Left = 744
    Top = 360
    object QCentrosID_CENTROCOSTO: TIntegerField
      FieldName = 'ID_CENTROCOSTO'
      Origin = 'BDPOS.centro_costo.ID_CENTROCOSTO'
    end
    object QCentrosID_CLIENTE: TIntegerField
      FieldName = 'ID_CLIENTE'
      Origin = 'BDPOS.centro_costo.ID_CLIENTE'
    end
    object QCentrosNOMBRE: TStringField
      FieldName = 'NOMBRE'
      Origin = 'BDPOS.centro_costo.NOMBRE'
      Size = 50
    end
  end
  object QConvenios: TQuery
    DatabaseName = 'BDPos'
    SQL.Strings = (
      'Select *'
      'From Convenio'
      'Where Id_Cliente=:CodClie')
    Left = 584
    Top = 264
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CodClie'
        ParamType = ptUnknown
      end>
    object QConveniosID_CONVENIO: TIntegerField
      FieldName = 'ID_CONVENIO'
      Origin = 'BDPOS.convenio.ID_CONVENIO'
    end
    object QConveniosID_CLIENTE: TIntegerField
      FieldName = 'ID_CLIENTE'
      Origin = 'BDPOS.convenio.ID_CLIENTE'
    end
    object QConveniosID_TIPO_CONVENIO: TIntegerField
      FieldName = 'ID_TIPO_CONVENIO'
      Origin = 'BDPOS.convenio.ID_TIPO_CONVENIO'
    end
    object QConveniosINICIO: TDateField
      FieldName = 'INICIO'
      Origin = 'BDPOS.convenio.INICIO'
    end
    object QConveniosFIN: TDateField
      FieldName = 'FIN'
      Origin = 'BDPOS.convenio.FIN'
    end
    object QConveniosNOMBRE: TStringField
      FieldName = 'NOMBRE'
      Origin = 'BDPOS.convenio.NOMBRE'
      Size = 30
    end
    object QConveniosDESCRIPCION: TStringField
      FieldName = 'DESCRIPCION'
      Origin = 'BDPOS.convenio.DESCRIPCION'
      Size = 70
    end
    object QConveniosINICIOBLOQUEO: TDateField
      FieldName = 'INICIOBLOQUEO'
      Origin = 'BDPOS.convenio.INICIOBLOQUEO'
    end
    object QConveniosTERMBLOQUEO: TDateField
      FieldName = 'TERMBLOQUEO'
      Origin = 'BDPOS.convenio.TERMBLOQUEO'
    end
    object QConveniosDIA_PAGO: TFloatField
      FieldName = 'DIA_PAGO'
      Origin = 'BDPOS.convenio.DIA_PAGO'
    end
    object QConveniosOBSERVACION: TStringField
      FieldName = 'OBSERVACION'
      Origin = 'BDPOS.convenio.OBSERVACION'
      Size = 50
    end
    object QConveniosBLOQUEADO: TFloatField
      FieldName = 'BLOQUEADO'
      Origin = 'BDPOS.convenio.BLOQUEADO'
    end
  end
  object QWork: TQuery
    DatabaseName = 'BDPos'
    SQL.Strings = (
      'Select * From Convenio')
    Left = 552
    Top = 216
    object QWorkID_CONVENIO: TIntegerField
      FieldName = 'ID_CONVENIO'
      Origin = 'BDPOS.convenio.ID_CONVENIO'
    end
    object QWorkID_CLIENTE: TIntegerField
      FieldName = 'ID_CLIENTE'
      Origin = 'BDPOS.convenio.ID_CLIENTE'
    end
    object QWorkID_TIPO_CONVENIO: TIntegerField
      FieldName = 'ID_TIPO_CONVENIO'
      Origin = 'BDPOS.convenio.ID_TIPO_CONVENIO'
    end
    object QWorkINICIO: TDateField
      FieldName = 'INICIO'
      Origin = 'BDPOS.convenio.INICIO'
    end
    object QWorkFIN: TDateField
      FieldName = 'FIN'
      Origin = 'BDPOS.convenio.FIN'
    end
    object QWorkNOMBRE: TStringField
      FieldName = 'NOMBRE'
      Origin = 'BDPOS.convenio.NOMBRE'
      Size = 30
    end
    object QWorkDESCRIPCION: TStringField
      FieldName = 'DESCRIPCION'
      Origin = 'BDPOS.convenio.DESCRIPCION'
      Size = 70
    end
    object QWorkINICIOBLOQUEO: TDateField
      FieldName = 'INICIOBLOQUEO'
      Origin = 'BDPOS.convenio.INICIOBLOQUEO'
    end
    object QWorkTERMBLOQUEO: TDateField
      FieldName = 'TERMBLOQUEO'
      Origin = 'BDPOS.convenio.TERMBLOQUEO'
    end
    object QWorkDIA_PAGO: TFloatField
      FieldName = 'DIA_PAGO'
      Origin = 'BDPOS.convenio.DIA_PAGO'
    end
    object QWorkOBSERVACION: TStringField
      FieldName = 'OBSERVACION'
      Origin = 'BDPOS.convenio.OBSERVACION'
      Size = 50
    end
    object QWorkBLOQUEADO: TFloatField
      FieldName = 'BLOQUEADO'
      Origin = 'BDPOS.convenio.BLOQUEADO'
    end
  end
  object TConvenio: TTable
    DatabaseName = 'BDPos'
    TableName = 'Convenio'
    Left = 640
    Top = 352
    object TConvenioID_CONVENIO: TIntegerField
      FieldName = 'ID_CONVENIO'
    end
    object TConvenioID_CLIENTE: TIntegerField
      FieldName = 'ID_CLIENTE'
    end
    object TConvenioID_TIPO_CONVENIO: TIntegerField
      FieldName = 'ID_TIPO_CONVENIO'
    end
    object TConvenioINICIO: TDateField
      FieldName = 'INICIO'
    end
    object TConvenioFIN: TDateField
      FieldName = 'FIN'
    end
    object TConvenioNOMBRE: TStringField
      FieldName = 'NOMBRE'
      Size = 30
    end
    object TConvenioDESCRIPCION: TStringField
      FieldName = 'DESCRIPCION'
      Size = 70
    end
    object TConvenioINICIOBLOQUEO: TDateField
      FieldName = 'INICIOBLOQUEO'
    end
    object TConvenioTERMBLOQUEO: TDateField
      FieldName = 'TERMBLOQUEO'
    end
    object TConvenioDIA_PAGO: TFloatField
      FieldName = 'DIA_PAGO'
    end
    object TConvenioOBSERVACION: TStringField
      FieldName = 'OBSERVACION'
      Size = 50
    end
    object TConvenioBLOQUEADO: TFloatField
      FieldName = 'BLOQUEADO'
      Required = True
    end
  end
  object TCentro: TTable
    DatabaseName = 'BDPos'
    TableName = 'Centro_Costo'
    Left = 664
    Top = 368
    object TCentroID_CENTROCOSTO: TIntegerField
      FieldName = 'ID_CENTROCOSTO'
    end
    object TCentroID_CLIENTE: TIntegerField
      FieldName = 'ID_CLIENTE'
    end
    object TCentroNOMBRE: TStringField
      FieldName = 'NOMBRE'
      Size = 50
    end
  end
  object QFiltroConvenio: TQuery
    DatabaseName = 'BDPos'
    SQL.Strings = (
      'Select *'
      'From Convenio C, Clientes L'
      
        'Where C.Id_Convenio=:Cod And C.Id_Cliente=L.Id_Cliente And L.Id_' +
        'Padre=:Padre'
      'Order By L.Nombre')
    Left = 456
    Top = 192
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Cod'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Padre'
        ParamType = ptUnknown
      end>
    object QFiltroConvenioID_CONVENIO: TFloatField
      FieldName = 'ID_CONVENIO'
      Origin = 'BDPOS.convenio.ID_CONVENIO'
    end
    object QFiltroConvenioID_CLIENTE: TIntegerField
      FieldName = 'ID_CLIENTE'
      Origin = 'BDPOS.convenio.ID_CLIENTE'
    end
    object QFiltroConvenioID_TIPO_CONVENIO: TIntegerField
      FieldName = 'ID_TIPO_CONVENIO'
      Origin = 'BDPOS.convenio.ID_TIPO_CONVENIO'
    end
    object QFiltroConvenioINICIO: TDateField
      FieldName = 'INICIO'
      Origin = 'BDPOS.convenio.INICIO'
    end
    object QFiltroConvenioFIN: TDateField
      FieldName = 'FIN'
      Origin = 'BDPOS.convenio.FIN'
    end
    object QFiltroConvenioNOMBRE: TStringField
      FieldName = 'NOMBRE'
      Origin = 'BDPOS.convenio.NOMBRE'
      Size = 30
    end
    object QFiltroConvenioDESCRIPCION: TStringField
      FieldName = 'DESCRIPCION'
      Origin = 'BDPOS.convenio.DESCRIPCION'
      Size = 70
    end
    object QFiltroConvenioINICIOBLOQUEO: TDateField
      FieldName = 'INICIOBLOQUEO'
      Origin = 'BDPOS.convenio.INICIOBLOQUEO'
    end
    object QFiltroConvenioTERMBLOQUEO: TDateField
      FieldName = 'TERMBLOQUEO'
      Origin = 'BDPOS.convenio.TERMBLOQUEO'
    end
    object QFiltroConvenioDIA_PAGO: TFloatField
      FieldName = 'DIA_PAGO'
      Origin = 'BDPOS.convenio.DIA_PAGO'
    end
    object QFiltroConvenioOBSERVACION: TStringField
      FieldName = 'OBSERVACION'
      Origin = 'BDPOS.convenio.OBSERVACION'
      Size = 50
    end
    object QFiltroConvenioBLOQUEADO: TFloatField
      FieldName = 'BLOQUEADO'
      Origin = 'BDPOS.convenio.BLOQUEADO'
    end
    object QFiltroConvenioID_CLIENTE_1: TIntegerField
      FieldName = 'ID_CLIENTE_1'
      Origin = 'BDPOS.convenio.BLOQUEADO'
    end
    object QFiltroConvenioRUT: TStringField
      FieldName = 'RUT'
      Origin = 'BDPOS.convenio.BLOQUEADO'
      Size = 9
    end
    object QFiltroConvenioNOMBRE_1: TStringField
      FieldName = 'NOMBRE_1'
      Origin = 'BDPOS.convenio.BLOQUEADO'
      Size = 40
    end
    object QFiltroConvenioAPELLIDOS: TStringField
      FieldName = 'APELLIDOS'
      Origin = 'BDPOS.convenio.BLOQUEADO'
      Size = 18
    end
    object QFiltroConvenioACTIVIDAD: TStringField
      FieldName = 'ACTIVIDAD'
      Origin = 'BDPOS.convenio.BLOQUEADO'
    end
    object QFiltroConvenioDIRECCION: TStringField
      FieldName = 'DIRECCION'
      Origin = 'BDPOS.convenio.BLOQUEADO'
      Size = 30
    end
    object QFiltroConvenioCOMUNA: TStringField
      FieldName = 'COMUNA'
      Origin = 'BDPOS.convenio.BLOQUEADO'
      Size = 15
    end
    object QFiltroConvenioCIUDAD: TStringField
      FieldName = 'CIUDAD'
      Origin = 'BDPOS.convenio.BLOQUEADO'
      Size = 15
    end
    object QFiltroConvenioTELEFONO_CASA: TStringField
      FieldName = 'TELEFONO_CASA'
      Origin = 'BDPOS.convenio.BLOQUEADO'
    end
    object QFiltroConvenioTELEFONO_OF: TStringField
      FieldName = 'TELEFONO_OF'
      Origin = 'BDPOS.convenio.BLOQUEADO'
    end
    object QFiltroConvenioOBSERVACIONES: TStringField
      FieldName = 'OBSERVACIONES'
      Origin = 'BDPOS.convenio.BLOQUEADO'
      Size = 100
    end
    object QFiltroConvenioFECHA_INGRESO: TStringField
      FieldName = 'FECHA_INGRESO'
      Origin = 'BDPOS.convenio.BLOQUEADO'
      Size = 10
    end
    object QFiltroConvenioFECHA_MODIFICACION: TDateField
      FieldName = 'FECHA_MODIFICACION'
      Origin = 'BDPOS.convenio.BLOQUEADO'
    end
    object QFiltroConvenioTOPE_CREDITO: TFloatField
      FieldName = 'TOPE_CREDITO'
      Origin = 'BDPOS.convenio.BLOQUEADO'
    end
    object QFiltroConvenioID_CONVENIO_1: TIntegerField
      FieldName = 'ID_CONVENIO_1'
      Origin = 'BDPOS.convenio.BLOQUEADO'
    end
    object QFiltroConvenioID_PADRE: TIntegerField
      FieldName = 'ID_PADRE'
      Origin = 'BDPOS.convenio.BLOQUEADO'
    end
    object QFiltroConvenioTIPO: TStringField
      FieldName = 'TIPO'
      Origin = 'BDPOS.convenio.BLOQUEADO'
      Size = 10
    end
    object QFiltroConvenioID_CENTROCOSTO: TIntegerField
      FieldName = 'ID_CENTROCOSTO'
      Origin = 'BDPOS.convenio.BLOQUEADO'
    end
    object QFiltroConvenioNROTARJETA: TStringField
      FieldName = 'NROTARJETA'
      Origin = 'BDPOS.convenio.BLOQUEADO'
      Size = 50
    end
    object QFiltroConvenioINIBLOQ: TDateField
      FieldName = 'INIBLOQ'
      Origin = 'BDPOS.convenio.BLOQUEADO'
    end
    object QFiltroConvenioFINBLOQ: TDateField
      FieldName = 'FINBLOQ'
      Origin = 'BDPOS.convenio.BLOQUEADO'
    end
    object QFiltroConvenioBLOQUEADO_1: TFloatField
      FieldName = 'BLOQUEADO_1'
      Origin = 'BDPOS.convenio.BLOQUEADO'
    end
    object QFiltroConvenioCDIARIO: TIntegerField
      FieldName = 'CDIARIO'
      Origin = 'BDPOS.convenio.BLOQUEADO'
    end
    object QFiltroConvenioRAZONBLOQ: TStringField
      FieldName = 'RAZONBLOQ'
      Origin = 'BDPOS.convenio.BLOQUEADO'
    end
    object QFiltroConvenioDV: TStringField
      FieldName = 'DV'
      Origin = 'BDPOS.convenio.BLOQUEADO'
      FixedChar = True
      Size = 1
    end
    object QFiltroConvenioTOPE_CONSUMO: TFloatField
      FieldName = 'TOPE_CONSUMO'
      Origin = 'BDPOS.convenio.BLOQUEADO'
    end
  end
  object QFiltroCentro: TQuery
    DatabaseName = 'BDPos'
    SQL.Strings = (
      'Select *'
      'From Centro_Costo C, Clientes L'
      
        'Where C.Id_CentroCosto=:Cod And C.Id_Cliente=L.Id_Cliente And L.' +
        'Id_Padre=:Padre'
      'Order By L.Nombre')
    Left = 712
    Top = 360
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Cod'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Padre'
        ParamType = ptUnknown
      end>
    object QFiltroCentroID_CENTROCOSTO: TIntegerField
      FieldName = 'ID_CENTROCOSTO'
      Origin = 'BDPOS.centro_costo.ID_CENTROCOSTO'
    end
    object QFiltroCentroID_CLIENTE: TIntegerField
      FieldName = 'ID_CLIENTE'
      Origin = 'BDPOS.centro_costo.ID_CLIENTE'
    end
    object QFiltroCentroNOMBRE: TStringField
      FieldName = 'NOMBRE'
      Origin = 'BDPOS.centro_costo.NOMBRE'
      Size = 50
    end
    object QFiltroCentroID_CLIENTE_1: TIntegerField
      FieldName = 'ID_CLIENTE_1'
      Origin = 'BDPOS.centro_costo.NOMBRE'
    end
    object QFiltroCentroRUT: TStringField
      FieldName = 'RUT'
      Origin = 'BDPOS.centro_costo.NOMBRE'
      Size = 9
    end
    object QFiltroCentroNOMBRE_1: TStringField
      FieldName = 'NOMBRE_1'
      Origin = 'BDPOS.centro_costo.NOMBRE'
      Size = 40
    end
    object QFiltroCentroAPELLIDOS: TStringField
      FieldName = 'APELLIDOS'
      Origin = 'BDPOS.centro_costo.NOMBRE'
      Size = 18
    end
    object QFiltroCentroACTIVIDAD: TStringField
      FieldName = 'ACTIVIDAD'
      Origin = 'BDPOS.centro_costo.NOMBRE'
    end
    object QFiltroCentroDIRECCION: TStringField
      FieldName = 'DIRECCION'
      Origin = 'BDPOS.centro_costo.NOMBRE'
      Size = 30
    end
    object QFiltroCentroCOMUNA: TStringField
      FieldName = 'COMUNA'
      Origin = 'BDPOS.centro_costo.NOMBRE'
      Size = 15
    end
    object QFiltroCentroCIUDAD: TStringField
      FieldName = 'CIUDAD'
      Origin = 'BDPOS.centro_costo.NOMBRE'
      Size = 15
    end
    object QFiltroCentroTELEFONO_CASA: TStringField
      FieldName = 'TELEFONO_CASA'
      Origin = 'BDPOS.centro_costo.NOMBRE'
    end
    object QFiltroCentroTELEFONO_OF: TStringField
      FieldName = 'TELEFONO_OF'
      Origin = 'BDPOS.centro_costo.NOMBRE'
    end
    object QFiltroCentroOBSERVACIONES: TStringField
      FieldName = 'OBSERVACIONES'
      Origin = 'BDPOS.centro_costo.NOMBRE'
      Size = 100
    end
    object QFiltroCentroFECHA_INGRESO: TStringField
      FieldName = 'FECHA_INGRESO'
      Origin = 'BDPOS.centro_costo.NOMBRE'
      Size = 10
    end
    object QFiltroCentroFECHA_MODIFICACION: TDateField
      FieldName = 'FECHA_MODIFICACION'
      Origin = 'BDPOS.centro_costo.NOMBRE'
    end
    object QFiltroCentroTOPE_CREDITO: TFloatField
      FieldName = 'TOPE_CREDITO'
      Origin = 'BDPOS.centro_costo.NOMBRE'
    end
    object QFiltroCentroID_CONVENIO: TIntegerField
      FieldName = 'ID_CONVENIO'
      Origin = 'BDPOS.centro_costo.NOMBRE'
    end
    object QFiltroCentroID_PADRE: TIntegerField
      FieldName = 'ID_PADRE'
      Origin = 'BDPOS.centro_costo.NOMBRE'
    end
    object QFiltroCentroTIPO: TStringField
      FieldName = 'TIPO'
      Origin = 'BDPOS.centro_costo.NOMBRE'
      Size = 10
    end
    object QFiltroCentroID_CENTROCOSTO_1: TIntegerField
      FieldName = 'ID_CENTROCOSTO_1'
      Origin = 'BDPOS.centro_costo.NOMBRE'
    end
    object QFiltroCentroNROTARJETA: TStringField
      FieldName = 'NROTARJETA'
      Origin = 'BDPOS.centro_costo.NOMBRE'
      Size = 50
    end
    object QFiltroCentroINIBLOQ: TDateField
      FieldName = 'INIBLOQ'
      Origin = 'BDPOS.centro_costo.NOMBRE'
    end
    object QFiltroCentroFINBLOQ: TDateField
      FieldName = 'FINBLOQ'
      Origin = 'BDPOS.centro_costo.NOMBRE'
    end
    object QFiltroCentroBLOQUEADO: TFloatField
      FieldName = 'BLOQUEADO'
      Origin = 'BDPOS.centro_costo.NOMBRE'
    end
    object QFiltroCentroCDIARIO: TIntegerField
      FieldName = 'CDIARIO'
      Origin = 'BDPOS.centro_costo.NOMBRE'
    end
    object QFiltroCentroRAZONBLOQ: TStringField
      FieldName = 'RAZONBLOQ'
      Origin = 'BDPOS.centro_costo.NOMBRE'
    end
    object QFiltroCentroDV: TStringField
      FieldName = 'DV'
      Origin = 'BDPOS.centro_costo.NOMBRE'
      FixedChar = True
      Size = 1
    end
    object QFiltroCentroTOPE_CONSUMO: TFloatField
      FieldName = 'TOPE_CONSUMO'
      Origin = 'BDPOS.centro_costo.NOMBRE'
    end
  end
  object ds_Conv: TDataSource
    DataSet = qConv
    Left = 8
    Top = 304
  end
  object qConv: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select id_convenio, nombre from convenio order by nombre')
    Left = 40
    Top = 304
  end
  object ds_centro_costo: TDataSource
    DataSet = qCentroCosto
    Left = 463
    Top = 295
  end
  object qCentroCosto: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select id_centrocosto, nombre from centro_costo'
      'order by nombre')
    Left = 495
    Top = 295
  end
end
