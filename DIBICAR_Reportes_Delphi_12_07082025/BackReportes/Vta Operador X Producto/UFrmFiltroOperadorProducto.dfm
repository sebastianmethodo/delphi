object FrmFiltroOperadorProducto: TFrmFiltroOperadorProducto
  Left = 381
  Top = 189
  Caption = 'Reporte Venta Operador por Producto'
  ClientHeight = 416
  ClientWidth = 409
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Panel3: TPanel
    Left = 1
    Top = 1
    Width = 401
    Height = 88
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 222
      Top = 20
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label2: TLabel
      Left = 222
      Top = 52
      Width = 31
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
      Left = 259
      Top = 15
      Width = 110
      Height = 25
      Date = 36411.512032060190000000
      Time = 36411.512032060190000000
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 259
      Top = 47
      Width = 110
      Height = 25
      Date = 36411.512065046300000000
      Time = 36411.512065046300000000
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
  object Panel2: TPanel
    Left = 1
    Top = 95
    Width = 401
    Height = 64
    BevelInner = bvLowered
    TabOrder = 1
    object Label4: TLabel
      Left = 200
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
      Left = 16
      Top = 8
      Width = 97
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
    object operador: TDBLookupComboBox
      Left = 232
      Top = 32
      Width = 145
      Height = 21
      Enabled = False
      KeyField = 'id_operador'
      ListField = 'nombre'
      ListSource = DataSource1
      TabOrder = 1
    end
  end
  object Panel1: TPanel
    Left = 1
    Top = 162
    Width = 401
    Height = 141
    BevelInner = bvLowered
    TabOrder = 2
    object Label3: TLabel
      Left = 200
      Top = 16
      Width = 172
      Height = 13
      Caption = 'Seleccione el producto de su inter'#233's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_producto: TCheckBox
      Left = 16
      Top = 8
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
    object cbx_producto: TDBLookupComboBox
      Left = 232
      Top = 32
      Width = 145
      Height = 21
      Enabled = False
      KeyField = 'id_producto'
      ListField = 'descripcion'
      ListSource = DataSource2
      TabOrder = 1
    end
    object chk_inactivos: TCheckBox
      Left = 232
      Top = 64
      Width = 97
      Height = 17
      Caption = 'Incluir inactivos'
      TabOrder = 2
      OnClick = chk_inactivosClick
    end
    object rdb_texto: TRadioButton
      Left = 184
      Top = 112
      Width = 81
      Height = 17
      Caption = 'Modo texto'
      Checked = True
      Enabled = False
      TabOrder = 3
      TabStop = True
    end
    object rdb_grafico: TRadioButton
      Left = 280
      Top = 112
      Width = 97
      Height = 17
      Caption = 'Modo Gr'#225'fico'
      Enabled = False
      TabOrder = 4
    end
  end
  object bt_procesar: TButton
    Left = 32
    Top = 366
    Width = 89
    Height = 33
    Caption = 'Procesar'
    TabOrder = 3
    OnClick = bt_procesarClick
  end
  object bt_salir: TButton
    Left = 152
    Top = 366
    Width = 89
    Height = 33
    Caption = 'Salir'
    TabOrder = 4
    OnClick = bt_salirClick
  end
  object bt_ayuda: TButton
    Left = 272
    Top = 366
    Width = 89
    Height = 33
    Caption = 'Ayuda'
    TabOrder = 5
    OnClick = bt_ayudaClick
  end
  object Panel9: TPanel
    Left = 1
    Top = 309
    Width = 401
    Height = 37
    BevelInner = bvLowered
    TabOrder = 6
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
  object DataSource1: TDataSource
    DataSet = Query1
    Left = 114
    Top = 119
  end
  object Query1: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select id_operador,nombre from operador order by nombre')
    Left = 146
    Top = 119
  end
  object DataSource2: TDataSource
    DataSet = Query2
    Left = 121
    Top = 178
  end
  object Query2: TQuery
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'select id_producto, descripcion from producto where activo=1 ord' +
        'er by descripcion')
    Left = 153
    Top = 178
  end
  object Excel2: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 290
    Top = 315
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 330
    Top = 315
  end
  object Q1: TQuery
    DatabaseName = 'bdpos'
    Left = 370
    Top = 315
  end
end
