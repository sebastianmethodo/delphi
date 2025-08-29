object FrmFiltroMixVtaTeorica: TFrmFiltroMixVtaTeorica
  Left = 404
  Top = 180
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Filtro Mix Venta Teorica'
  ClientHeight = 460
  ClientWidth = 488
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnCreate = FormCreate
  TextHeight = 13
  object Panel3: TPanel
    Left = 2
    Top = 3
    Width = 479
    Height = 70
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 310
      Top = 13
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label2: TLabel
      Left = 310
      Top = 44
      Width = 31
      Height = 13
      Caption = 'Hasta:'
    end
    object Label5: TLabel
      Left = 18
      Top = 27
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
      Left = 347
      Top = 8
      Width = 118
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.512032060192723300
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 347
      Top = 39
      Width = 118
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.512065046299540000
      TabOrder = 1
      OnExit = hastaExit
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
  object Panel1: TPanel
    Left = 2
    Top = 79
    Width = 479
    Height = 61
    BevelInner = bvLowered
    TabOrder = 1
    object chk_familia: TCheckBox
      Left = 16
      Top = 12
      Width = 97
      Height = 17
      Caption = 'Por Familia'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_familiaClick
    end
    object familia: TDBLookupComboBox
      Left = 191
      Top = 12
      Width = 273
      Height = 21
      Enabled = False
      KeyField = 'id_familia'
      ListField = 'descripcion'
      ListSource = SourceFamilia
      TabOrder = 1
    end
    object chk_subfamilia: TCheckBox
      Left = 191
      Top = 40
      Width = 177
      Height = 17
      Caption = 'Incluir sub-familia'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      Visible = False
    end
  end
  object Panel2: TPanel
    Left = 2
    Top = 146
    Width = 479
    Height = 50
    BevelInner = bvLowered
    TabOrder = 2
    object chk_producto: TCheckBox
      Left = 16
      Top = 12
      Width = 97
      Height = 17
      Caption = 'Por Producto'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_productoClick
    end
    object producto: TDBLookupComboBox
      Left = 191
      Top = 16
      Width = 273
      Height = 21
      Enabled = False
      KeyField = 'id_producto'
      ListField = 'descripcion'
      ListSource = SourceProducto
      TabOrder = 1
    end
  end
  object GroupBox2: TGroupBox
    Left = 2
    Top = 276
    Width = 479
    Height = 50
    Caption = 'Fuente de Datos'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
    object rbHistoricos: TRadioButton
      Left = 72
      Top = 22
      Width = 113
      Height = 17
      Caption = 'Hist'#243'ricos'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      TabStop = True
      OnClick = rbHistoricosClick
    end
    object rbOnline: TRadioButton
      Left = 328
      Top = 22
      Width = 113
      Height = 17
      Caption = 'En L'#237'nea'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      Visible = False
      OnClick = rbOnlineClick
    end
  end
  object Panel7: TPanel
    Left = 2
    Top = 202
    Width = 479
    Height = 68
    BevelInner = bvLowered
    TabOrder = 4
    object chk_operador: TCheckBox
      Left = 16
      Top = 10
      Width = 137
      Height = 17
      Caption = 'Por Operador'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_operadorClick
    end
    object cbOperador: TDBLookupComboBox
      Left = 192
      Top = 17
      Width = 273
      Height = 21
      Enabled = False
      KeyField = 'id_operador'
      ListField = 'nombre'
      ListSource = DSope
      TabOrder = 1
    end
    object ope_inactivos: TCheckBox
      Left = 32
      Top = 34
      Width = 145
      Height = 17
      Caption = 'Listar tambi'#233'n inactivos'
      TabOrder = 2
      OnClick = ope_inactivosClick
    end
  end
  object Button1: TButton
    Left = 124
    Top = 391
    Width = 94
    Height = 36
    Caption = '&Procesar'
    TabOrder = 5
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 252
    Top = 387
    Width = 94
    Height = 36
    Caption = '&Salir'
    TabOrder = 6
    OnClick = Button2Click
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 433
    Width = 488
    Height = 27
    Panels = <>
    SimplePanel = True
    ExplicitWidth = 485
  end
  object Panel9: TPanel
    Left = 2
    Top = 332
    Width = 479
    Height = 37
    BevelInner = bvLowered
    TabOrder = 8
    object chk_excel: TCheckBox
      Left = 16
      Top = 11
      Width = 121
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
  object SourceFamilia: TDataSource
    DataSet = QFamilia
    Left = 490
    Top = 94
  end
  object SourceProducto: TDataSource
    DataSet = QProducto
    Left = 490
    Top = 152
  end
  object DSope: TDataSource
    DataSet = Qope
    Left = 490
    Top = 216
  end
  object Excel2: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 186
    Top = 347
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 226
    Top = 347
  end
  object QFamilia: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT id_familia, descripcion FROM familia ORDER BY descripcion')
    Left = 552
    Top = 94
  end
  object QProducto: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT id_producto, descripcion FROM producto ORDER BY descripci' +
        'on')
    Left = 552
    Top = 150
  end
  object Qope: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select id_operador,nombre from operador where activo=1 order by ' +
        'nombre')
    Left = 552
    Top = 214
  end
end
