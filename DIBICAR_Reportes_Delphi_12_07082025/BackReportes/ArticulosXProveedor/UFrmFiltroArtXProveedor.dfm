object FrmFiltroArtXProveedor: TFrmFiltroArtXProveedor
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Filtro Compras Art'#237'culos/Proveedor'
  ClientHeight = 498
  ClientWidth = 435
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnCreate = FormCreate
  TextHeight = 13
  object GroupBox2: TGroupBox
    Left = 8
    Top = 297
    Width = 425
    Height = 65
    Caption = 'Fuente de Datos'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    object rbHistoricos: TRadioButton
      Left = 16
      Top = 28
      Width = 171
      Height = 17
      Caption = 'Periodo de Inventario Hist'#243'ricos'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object rbOnline: TRadioButton
      Left = 234
      Top = 28
      Width = 175
      Height = 17
      Caption = 'Periodo de Inventario en L'#237'nea'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      TabStop = True
    end
  end
  object Panel1: TPanel
    Left = 8
    Top = 226
    Width = 425
    Height = 65
    BevelInner = bvLowered
    TabOrder = 1
    object Label3: TLabel
      Left = 202
      Top = 16
      Width = 175
      Height = 13
      Caption = 'Selecione el Grupo Art. de su inter'#233's'
    end
    object chk_grpart: TCheckBox
      Left = 16
      Top = 8
      Width = 137
      Height = 17
      Caption = 'Por Grupo Art'#237'culos'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_grpartClick
    end
    object cbx_grupoart: TDBLookupComboBox
      Left = 135
      Top = 31
      Width = 274
      Height = 21
      Enabled = False
      KeyField = 'id_grupo'
      ListField = 'nombre'
      ListSource = DSGrupo
      TabOrder = 1
    end
  end
  object Panel5: TPanel
    Left = 8
    Top = 82
    Width = 425
    Height = 65
    BevelInner = bvLowered
    TabOrder = 2
    object Label7: TLabel
      Left = 203
      Top = 16
      Width = 174
      Height = 13
      Caption = 'Selecione el Proveedor de su inter'#233's'
    end
    object chk_proveedor: TCheckBox
      Left = 16
      Top = 8
      Width = 113
      Height = 17
      Caption = 'Por Proveedor'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_proveedorClick
    end
    object cbx_proveedor: TDBLookupComboBox
      Left = 135
      Top = 31
      Width = 274
      Height = 21
      Enabled = False
      KeyField = 'id_proveedor'
      ListField = 'nombre'
      ListSource = Dprov
      TabOrder = 1
    end
  end
  object Button2: TButton
    Left = 230
    Top = 449
    Width = 90
    Height = 30
    Cancel = True
    Caption = '&Salir'
    TabOrder = 3
    OnClick = Button2Click
  end
  object Button1: TButton
    Left = 86
    Top = 449
    Width = 90
    Height = 30
    Caption = '&Procesar'
    Default = True
    TabOrder = 4
    OnClick = Button1Click
  end
  object Panel3: TPanel
    Left = 8
    Top = 2
    Width = 425
    Height = 74
    BevelInner = bvLowered
    TabOrder = 5
    object Label1: TLabel
      Left = 252
      Top = 15
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label2: TLabel
      Left = 252
      Top = 45
      Width = 32
      Height = 13
      Caption = 'Hasta:'
    end
    object Label5: TLabel
      Left = 10
      Top = 43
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
    object Desde: TDateTimePicker
      Left = 289
      Top = 10
      Width = 122
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.512032060199999300
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 289
      Top = 40
      Width = 122
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.512065046299540000
      TabOrder = 1
    end
    object chk_fecha: TCheckBox
      Left = 16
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
    end
  end
  object Panel2: TPanel
    Left = 8
    Top = 154
    Width = 425
    Height = 65
    BevelInner = bvLowered
    TabOrder = 6
    object Label4: TLabel
      Left = 202
      Top = 16
      Width = 160
      Height = 13
      Caption = 'Selecione el Art'#237'culo de su inter'#233's'
    end
    object chk_articulos: TCheckBox
      Left = 16
      Top = 8
      Width = 137
      Height = 17
      Caption = 'Por Art'#237'culo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_articulosClick
    end
    object cbx_articulos: TDBLookupComboBox
      Left = 135
      Top = 31
      Width = 274
      Height = 21
      Enabled = False
      KeyField = 'id_articulo'
      ListField = 'nombre'
      ListSource = DSArt
      TabOrder = 1
    end
  end
  object Panel4: TPanel
    Left = 8
    Top = 368
    Width = 425
    Height = 50
    BevelInner = bvLowered
    TabOrder = 7
    object chk_excel: TCheckBox
      Left = 9
      Top = 16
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
  object AdvClipboardRibbonToolBar1: TAdvClipboardRibbonToolBar
    Left = 568
    Top = 166
    Width = 104
    Height = 85
    UIStyle = tsOffice2019White
    AllowFloating = True
    AutoSize = False
    Caption = 'Clipboard'
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWindowText
    CaptionFont.Height = -15
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = []
    CaptionPosition = cpBottom
    CaptionAlignment = taCenter
    CompactImageIndex = -1
    ShowCaption = True
    ShowRightHandle = False
    TextAutoOptionMenu = 'Add or Remove Buttons'
    TextOptionMenu = 'Options'
    ParentStyler = False
    ParentOptionPicture = True
    ToolBarIndex = -1
  end
  object DSGrupo: TDataSource
    DataSet = qGrupo
    Left = 448
    Top = 232
  end
  object Dprov: TDataSource
    DataSet = Qprov
    Left = 444
    Top = 92
  end
  object DSArt: TDataSource
    DataSet = qArt
    Left = 448
    Top = 162
  end
  object Qprov: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_proveedor,nombre from proveedor order by nombre')
    Left = 496
    Top = 88
  end
  object qArt: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select id_articulo, nombre from articulo where activo=1 order by' +
        ' nombre')
    Left = 496
    Top = 160
  end
  object qGrupo: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_grupo, nombre from grupo_articulos order by nombre')
    Left = 496
    Top = 232
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 480
    Top = 294
  end
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 549
    Top = 329
  end
  object qSS: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 448
    Top = 432
  end
end
