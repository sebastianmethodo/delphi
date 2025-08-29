object FrmControlStockHistoria: TFrmControlStockHistoria
  Left = 0
  Top = 0
  Caption = 'Filtro Control Stock Hist'#243'ricos'
  ClientHeight = 494
  ClientWidth = 425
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
    Left = 3
    Top = 4
    Width = 414
    Height = 74
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 222
      Top = 15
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
      Width = 145
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.462368981498002500
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 264
      Top = 40
      Width = 145
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.463322569397860200
      TabOrder = 1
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
    end
  end
  object Panel5: TPanel
    Left = 3
    Top = 378
    Width = 414
    Height = 50
    BevelInner = bvLowered
    TabOrder = 1
    object chk_excel: TCheckBox
      Left = 8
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
  object Button2: TButton
    Left = 242
    Top = 448
    Width = 94
    Height = 35
    Caption = '&Salir'
    TabOrder = 2
    OnClick = Button2Click
  end
  object Button1: TButton
    Left = 86
    Top = 448
    Width = 96
    Height = 35
    Caption = '&Procesar'
    TabOrder = 3
    OnClick = Button1Click
  end
  object Panel2: TPanel
    Left = 3
    Top = 82
    Width = 414
    Height = 74
    BevelInner = bvLowered
    TabOrder = 4
    object cbx_bodega: TDBLookupComboBox
      Left = 136
      Top = 24
      Width = 273
      Height = 21
      DataField = 'Nombre'
      Enabled = False
      KeyField = 'id_bodega'
      ListField = 'nombre'
      ListSource = DS_Bodega
      TabOrder = 0
    end
    object chk_bodega: TCheckBox
      Left = 8
      Top = 8
      Width = 113
      Height = 17
      Caption = 'Por Bodega'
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
  object Panel1: TPanel
    Left = 3
    Top = 162
    Width = 414
    Height = 74
    BevelInner = bvLowered
    TabOrder = 5
    object cbx_articulo: TDBLookupComboBox
      Left = 136
      Top = 24
      Width = 273
      Height = 21
      DataField = 'Nombre'
      Enabled = False
      KeyField = 'id_articulo'
      ListField = 'nombre'
      ListSource = DS_Articulo
      TabOrder = 0
    end
    object chk_articulo: TCheckBox
      Left = 8
      Top = 8
      Width = 113
      Height = 17
      Caption = 'Por Art'#237'culo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = chk_articuloClick
    end
  end
  object GroupBox1: TGroupBox
    Left = 448
    Top = 322
    Width = 189
    Height = 50
    Caption = 'Origen de los Datos'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 6
    Visible = False
    object rd_actual: TRadioButton
      Left = 43
      Top = 21
      Width = 113
      Height = 17
      Caption = 'D'#237'a actual'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = rd_actualClick
    end
    object rd_historico: TRadioButton
      Left = 248
      Top = 21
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
      TabOrder = 1
      TabStop = True
      OnClick = rd_historicoClick
    end
  end
  object GroupBox2: TGroupBox
    Left = 3
    Top = 322
    Width = 414
    Height = 50
    Caption = 'Ordenado Por'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 7
    object rdb_nombre: TRadioButton
      Left = 43
      Top = 21
      Width = 113
      Height = 17
      Caption = 'Nombre Art'#237'culo'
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
    object rdb_codigo: TRadioButton
      Left = 248
      Top = 21
      Width = 113
      Height = 17
      Caption = 'C'#243'digo Art'#237'culo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
  end
  object Panel4: TPanel
    Left = 3
    Top = 242
    Width = 414
    Height = 74
    BevelInner = bvLowered
    TabOrder = 8
    object cbx_grupo: TDBLookupComboBox
      Left = 136
      Top = 24
      Width = 273
      Height = 21
      DataField = 'Nombre'
      Enabled = False
      KeyField = 'id_grupo'
      ListField = 'nombre'
      ListSource = ds_GrupoArticulo
      TabOrder = 0
    end
    object chk_grupo: TCheckBox
      Left = 8
      Top = 8
      Width = 128
      Height = 17
      Caption = 'Por Grupo Art'#237'culo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = chk_grupoClick
    end
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 323
    Top = 377
  end
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 368
    Top = 380
  end
  object qSS: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 368
    Top = 434
  end
  object qBodega: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_bodega, nombre from bodega where merma <> 1'
      'order by nombre')
    Left = 504
    Top = 88
  end
  object DS_Bodega: TDataSource
    DataSet = qBodega
    Left = 434
    Top = 87
  end
  object qArticulo: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_articulo, nombre from articulo order by nombre')
    Left = 504
    Top = 168
  end
  object DS_Articulo: TDataSource
    DataSet = qArticulo
    Left = 434
    Top = 167
  end
  object ds_GrupoArticulo: TDataSource
    DataSet = qGrupoArticulo
    Left = 448
    Top = 256
  end
  object qGrupoArticulo: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_grupo, nombre from grupo_articulos order by nombre')
    Left = 520
    Top = 256
  end
end
