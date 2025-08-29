object FrmFiltroNotasAjuste: TFrmFiltroNotasAjuste
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Filtro Notas de Ajuste'
  ClientHeight = 686
  ClientWidth = 431
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnCreate = FormCreate
  TextHeight = 13
  object Panel3: TPanel
    Left = 8
    Top = 4
    Width = 414
    Height = 70
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 222
      Top = 14
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label2: TLabel
      Left = 222
      Top = 45
      Width = 32
      Height = 13
      Caption = 'Hasta:'
    end
    object Label5: TLabel
      Left = 10
      Top = 51
      Width = 146
      Height = 13
      Caption = 'Seleccione la fecha de ingreso'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object desde: TDateTimePicker
      Left = 262
      Top = 9
      Width = 139
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.462368981498002500
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 262
      Top = 40
      Width = 139
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.463322569397860200
      TabOrder = 1
      OnExit = hastaExit
    end
    object chk_fecha: TCheckBox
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
      OnClick = chk_fechaClick
    end
  end
  object Button2: TButton
    Left = 237
    Top = 624
    Width = 139
    Height = 35
    Caption = '&Salir'
    TabOrder = 1
    OnClick = Button2Click
  end
  object Button1: TButton
    Left = 55
    Top = 624
    Width = 137
    Height = 35
    Caption = '&Procesar'
    TabOrder = 2
    OnClick = Button1Click
  end
  object Panel1: TPanel
    Left = 8
    Top = 156
    Width = 414
    Height = 70
    BevelInner = bvLowered
    TabOrder = 3
    object Label3: TLabel
      Left = 11
      Top = 49
      Width = 155
      Height = 13
      Caption = 'Ingrese el n'#250'mero de movimiento'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_idmov: TCheckBox
      Left = 11
      Top = 8
      Width = 173
      Height = 17
      Caption = 'Por N'#250'mero de Movimiento'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_idmovClick
    end
    object Txt_IdMov: TEdit
      Left = 272
      Top = 24
      Width = 129
      Height = 21
      Enabled = False
      TabOrder = 1
      OnKeyPress = Txt_IdMovKeyPress
    end
  end
  object Panel2: TPanel
    Left = 8
    Top = 80
    Width = 414
    Height = 70
    BevelInner = bvLowered
    TabOrder = 4
    object Label4: TLabel
      Left = 11
      Top = 49
      Width = 212
      Height = 13
      Caption = 'Seleccione la bodega de ajuste de su inter'#233's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object cbx_BodNotaAjuste: TDBLookupComboBox
      Left = 200
      Top = 19
      Width = 201
      Height = 21
      Enabled = False
      KeyField = 'id_bodega'
      ListField = 'nombre'
      ListSource = ds_Bodega
      TabOrder = 0
    end
    object chk_bodega: TCheckBox
      Left = 8
      Top = 8
      Width = 137
      Height = 17
      Caption = 'Por Bodega Ajuste'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = chk_bodegaClick
    end
  end
  object Panel5: TPanel
    Left = 8
    Top = 232
    Width = 414
    Height = 70
    BevelInner = bvLowered
    TabOrder = 5
    object Label6: TLabel
      Left = 19
      Top = 49
      Width = 157
      Height = 13
      Caption = 'Ingrese el n'#250'mero de Documento'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_ndocu: TCheckBox
      Left = 8
      Top = 8
      Width = 176
      Height = 17
      Caption = 'Por N'#250'mero de Documento'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_ndocuClick
    end
    object Txt_NumDoc: TEdit
      Left = 272
      Top = 24
      Width = 129
      Height = 21
      Enabled = False
      TabOrder = 1
      OnKeyPress = Txt_NumDocKeyPress
    end
  end
  object Panel9: TPanel
    Left = 8
    Top = 570
    Width = 414
    Height = 37
    BevelInner = bvLowered
    TabOrder = 6
    object chk_excel: TCheckBox
      Left = 12
      Top = 11
      Width = 118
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
    Left = 8
    Top = 308
    Width = 414
    Height = 70
    BevelInner = bvLowered
    TabOrder = 7
    object Label8: TLabel
      Left = 8
      Top = 8
      Width = 94
      Height = 13
      Caption = 'Vista del reporte'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object rdb_detalle: TRadioButton
      Left = 37
      Top = 32
      Width = 113
      Height = 17
      Caption = 'Detallado'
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
    object rdb_resumen: TRadioButton
      Left = 288
      Top = 32
      Width = 113
      Height = 17
      Caption = 'Resumido para B5'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
  end
  object Panel7: TPanel
    Left = 8
    Top = 384
    Width = 414
    Height = 117
    BevelInner = bvLowered
    TabOrder = 8
    object Label9: TLabel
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
    object Label10: TLabel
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
  object GroupBox1: TGroupBox
    Left = 8
    Top = 507
    Width = 414
    Height = 57
    Caption = 'Origen de los Datos'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 9
    object rdb_actuales: TRadioButton
      Left = 45
      Top = 24
      Width = 113
      Height = 17
      Caption = 'Actual'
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
    object rdb_historicos: TRadioButton
      Left = 288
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
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 470
    Top = 527
  end
  object ds_Bodega: TDataSource
    DataSet = qBodega
    Left = 472
    Top = 88
  end
  object qBodega: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select id_bodega, nombre from bodega where merma<>1 order by nom' +
        'bre')
    Left = 432
    Top = 86
  end
  object Q1: TADOQuery
    Parameters = <>
    Left = 432
    Top = 528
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
    Left = 432
    Top = 416
  end
  object dsPeriodo: TDataSource
    DataSet = qPeriodo
    Left = 480
    Top = 416
  end
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 488
    Top = 336
  end
end
