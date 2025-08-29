object FrmFiltroRptConsumoDirecto: TFrmFiltroRptConsumoDirecto
  Left = 378
  Top = 115
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Filtro Reporte Consumo Directo'
  ClientHeight = 593
  ClientWidth = 422
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnActivate = FormActivate
  TextHeight = 13
  object Button1: TButton
    Left = 81
    Top = 538
    Width = 103
    Height = 35
    Caption = '&Procesar'
    TabOrder = 0
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 224
    Top = 538
    Width = 103
    Height = 35
    Caption = '&Salir'
    TabOrder = 1
    OnClick = Button2Click
  end
  object Panel3: TPanel
    Left = 2
    Top = 82
    Width = 414
    Height = 65
    BevelInner = bvLowered
    TabOrder = 2
    object Label2: TLabel
      Left = 208
      Top = 16
      Width = 166
      Height = 13
      Caption = 'Seleccione la bodega de su inter'#233's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_bodega: TCheckBox
      Left = 10
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Bodega'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_bodegaClick
    end
    object cbx_bodega: TDBLookupComboBox
      Left = 160
      Top = 32
      Width = 241
      Height = 21
      Enabled = False
      KeyField = 'id_bodega'
      ListField = 'nombre'
      ListSource = DBodega
      TabOrder = 1
    end
  end
  object Panel1: TPanel
    Left = 2
    Top = 4
    Width = 414
    Height = 75
    BevelInner = bvLowered
    TabOrder = 3
    object Label1: TLabel
      Left = 222
      Top = 15
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label3: TLabel
      Left = 222
      Top = 45
      Width = 31
      Height = 13
      Caption = 'Hasta:'
    end
    object Label5: TLabel
      Left = 10
      Top = 51
      Width = 158
      Height = 13
      Caption = 'Seleccione la fecha de inicio y fin'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object desde: TDateTimePicker
      Left = 264
      Top = 10
      Width = 137
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.462368981498002500
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 264
      Top = 40
      Width = 137
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.463322569397860200
      TabOrder = 1
      OnExit = hastaExit
    end
    object Chk_Fecha: TCheckBox
      Left = 8
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Por Fecha'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      State = cbChecked
      TabOrder = 2
      OnClick = Chk_FechaClick
    end
  end
  object GroupBox1: TGroupBox
    Left = 2
    Top = 418
    Width = 414
    Height = 57
    Caption = 'Origen de los Datos'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 4
    object rd_actual: TRadioButton
      Left = 80
      Top = 24
      Width = 113
      Height = 17
      Caption = 'Actuales'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      TabStop = True
    end
    object rd_historico: TRadioButton
      Left = 248
      Top = 24
      Width = 113
      Height = 17
      Caption = 'Hist'#243'ricos'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
  end
  object Panel2: TPanel
    Left = 2
    Top = 153
    Width = 414
    Height = 65
    BevelInner = bvLowered
    TabOrder = 5
    object Label4: TLabel
      Left = 208
      Top = 16
      Width = 172
      Height = 13
      Caption = 'Seleccione el operador de su inter'#233's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_operador: TCheckBox
      Left = 8
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Operador'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_operadorClick
    end
    object cbx_operador: TDBLookupComboBox
      Left = 160
      Top = 32
      Width = 241
      Height = 21
      Enabled = False
      KeyField = 'id_operador'
      ListField = 'nombre'
      ListSource = DOperador
      TabOrder = 1
    end
  end
  object Panel4: TPanel
    Left = 432
    Top = 8
    Width = 147
    Height = 65
    BevelInner = bvLowered
    TabOrder = 6
    Visible = False
    object Label6: TLabel
      Left = 168
      Top = 16
      Width = 212
      Height = 13
      Caption = 'Seleccione el centro de ingreso de su inter'#233's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_centroingreso: TCheckBox
      Left = 8
      Top = 8
      Width = 121
      Height = 17
      Caption = 'Centro Ingreso'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_centroingresoClick
    end
    object cbx_centroingreso: TDBLookupComboBox
      Left = 160
      Top = 32
      Width = 225
      Height = 21
      Enabled = False
      KeyField = 'id_centroingreso'
      ListField = 'nombre'
      ListSource = DCentroIngreso
      TabOrder = 1
    end
  end
  object Panel5: TPanel
    Left = 2
    Top = 481
    Width = 414
    Height = 35
    BevelInner = bvLowered
    TabOrder = 7
    object chk_excel: TCheckBox
      Left = 10
      Top = 8
      Width = 128
      Height = 17
      Caption = 'Exportar a Excel'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
  end
  object Panel6: TPanel
    Left = 2
    Top = 224
    Width = 414
    Height = 65
    BevelInner = bvLowered
    TabOrder = 8
    object Label7: TLabel
      Left = 168
      Top = 16
      Width = 204
      Height = 13
      Caption = 'Seleccione el centro de gasto de su inter'#233's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_centrogasto: TCheckBox
      Left = 8
      Top = 8
      Width = 121
      Height = 17
      Caption = 'Centro gasto'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_centrogastoClick
    end
    object cbx_centrogasto: TDBLookupComboBox
      Left = 160
      Top = 32
      Width = 241
      Height = 21
      Enabled = False
      KeyField = 'id'
      ListField = 'nombre'
      ListSource = ds_centrogasto
      TabOrder = 1
    end
  end
  object Panel7: TPanel
    Left = 2
    Top = 295
    Width = 414
    Height = 117
    BevelInner = bvLowered
    TabOrder = 9
    object Label8: TLabel
      Left = 8
      Top = 93
      Width = 282
      Height = 13
      Caption = 'Seleccione el rango de fechas del periodo que corresponde'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label9: TLabel
      Left = 44
      Top = 54
      Width = 78
      Height = 13
      Caption = 'N'#250'mero periodo:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object cbx_periodo: TDBLookupComboBox
      Left = 128
      Top = 25
      Width = 273
      Height = 21
      Enabled = False
      KeyField = 'id_periodo'
      ListField = 'rango'
      ListSource = dsPeriodo
      TabOrder = 0
      OnClick = cbx_periodoClick
    end
    object Txt_NumPeriodo: TEdit
      Left = 128
      Top = 52
      Width = 81
      Height = 21
      ReadOnly = True
      TabOrder = 1
    end
    object chk_periodo: TCheckBox
      Left = 8
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Por Periodo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = chk_periodoClick
    end
  end
  object DBodega: TDataSource
    DataSet = QBodega
    Left = 458
    Top = 89
  end
  object DOperador: TDataSource
    DataSet = QOperador
    Left = 458
    Top = 169
  end
  object DCentroIngreso: TDataSource
    DataSet = QCentroIngreso
    Left = 482
    Top = 33
  end
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 496
    Top = 487
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 459
    Top = 484
  end
  object QBodega: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select id_bodega, nombre from bodega where merma <> 1 order by n' +
        'ombre')
    Left = 504
    Top = 88
  end
  object QOperador: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select nombre, id_operador from operador where activo=1')
    Left = 504
    Top = 168
  end
  object QCentroIngreso: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select nombre, id_centroingreso from centro_ingreso'
      '')
    Left = 528
    Top = 32
  end
  object ds_centrogasto: TDataSource
    DataSet = qCentroGasto
    Left = 466
    Top = 241
  end
  object qCentroGasto: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select nombre, id from centro_gasto order by nombre')
    Left = 504
    Top = 240
  end
  object qPeriodo: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_periodo, concat(finicio,'#39' - '#39',ftermino) as rango'
      
        'from periodo where (finicio is not null) and (ftermino is not nu' +
        'll) and (estado is null or estado='#39'T'#39') order by id_periodo desc')
    Left = 440
    Top = 352
  end
  object dsPeriodo: TDataSource
    DataSet = qPeriodo
    Left = 488
    Top = 352
  end
end
