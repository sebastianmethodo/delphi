object Filtronotapedido: TFiltronotapedido
  Left = 0
  Top = 0
  Caption = 'Nota pedido'
  ClientHeight = 502
  ClientWidth = 596
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Scaled = False
  OnActivate = FormActivate
  OnCreate = FormCreate
  TextHeight = 15
  object Panel1: TPanel
    Left = 8
    Top = 0
    Width = 321
    Height = 65
    TabOrder = 0
    object Label1: TLabel
      Left = 131
      Top = 6
      Width = 38
      Height = 15
      Caption = 'Desde:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 133
      Top = 34
      Width = 34
      Height = 15
      Caption = 'Hasta:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object chk_fecha: TCheckBox
      Left = 8
      Top = 5
      Width = 97
      Height = 17
      Caption = 'Por Fecha'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      State = cbChecked
      TabOrder = 0
    end
    object desde: TDateTimePicker
      Left = 175
      Top = 3
      Width = 130
      Height = 23
      Date = 45870.000000000000000000
      Time = 0.447964166669407900
      TabOrder = 1
    end
    object hasta: TDateTimePicker
      Left = 175
      Top = 32
      Width = 130
      Height = 23
      Date = 45897.000000000000000000
      Time = 0.448040370371018100
      TabOrder = 2
    end
  end
  object Panel2: TPanel
    Left = 8
    Top = 71
    Width = 321
    Height = 74
    TabOrder = 1
    object chk_bodega: TCheckBox
      Left = 8
      Top = 5
      Width = 113
      Height = 17
      Caption = 'Bodega por'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_bodegaClick
    end
    object bodega_origen: TDBLookupComboBox
      Left = 164
      Top = 29
      Width = 141
      Height = 23
      Enabled = False
      KeyField = 'id_bodega'
      ListField = 'nombre'
      ListSource = DBodegas
      TabOrder = 1
    end
    object origen: TRadioButton
      Left = 45
      Top = 23
      Width = 113
      Height = 17
      Caption = 'origen'
      TabOrder = 2
      OnClick = origenClick
    end
    object destino: TRadioButton
      Left = 45
      Top = 46
      Width = 113
      Height = 17
      Caption = 'destino'
      TabOrder = 3
      OnClick = destinoClick
    end
  end
  object grp_orden: TGroupBox
    Left = 8
    Top = 146
    Width = 321
    Height = 154
    TabOrder = 2
    object chk_articulos: TCheckBox
      Left = 8
      Top = 5
      Width = 137
      Height = 17
      Caption = 'Por Articulo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_articulosClick
    end
    object rb_articulo_unico: TRadioButton
      Left = 45
      Top = 27
      Width = 113
      Height = 17
      Caption = 'unico'
      TabOrder = 1
      OnClick = rb_articulo_unicoClick
    end
    object rb_articulos_multiples: TRadioButton
      Left = 45
      Top = 59
      Width = 113
      Height = 17
      Caption = 'Multiples'
      TabOrder = 2
      OnClick = rb_articulos_multiplesClick
    end
    object articulo_unico: TDBLookupComboBox
      Left = 164
      Top = 30
      Width = 141
      Height = 23
      Enabled = False
      KeyField = 'id_articulo'
      ListField = 'nombre'
      ListSource = DArticulos
      TabOrder = 3
    end
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 359
    Width = 321
    Height = 58
    Caption = 'Ordenar por'
    TabOrder = 3
    object rb_orden1: TRadioButton
      Left = 16
      Top = 24
      Width = 113
      Height = 17
      Caption = 'N'#176'nota'
      Checked = True
      TabOrder = 0
      TabStop = True
    end
    object rb_orden2: TRadioButton
      Left = 111
      Top = 24
      Width = 113
      Height = 17
      Caption = 'ID_Articulo'
      TabOrder = 1
    end
    object rb_orden3: TRadioButton
      Left = 221
      Top = 24
      Width = 113
      Height = 17
      Caption = 'Deficit'
      TabOrder = 2
    end
  end
  object GroupBox2: TGroupBox
    Left = 8
    Top = 420
    Width = 321
    Height = 79
    TabOrder = 4
    object Button1: TButton
      Left = 70
      Top = 46
      Width = 75
      Height = 25
      Caption = 'Aceptar'
      TabOrder = 0
      OnClick = Button1Click
    end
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
      TabOrder = 1
    end
    object Button2: TButton
      Left = 202
      Top = 46
      Width = 75
      Height = 25
      Caption = 'Salir'
      TabOrder = 2
      OnClick = Button2Click
    end
  end
  object articulos_lista: TCheckListBox
    Left = 173
    Top = 206
    Width = 140
    Height = 83
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    TabOrder = 5
  end
  object Panel3: TPanel
    Left = 8
    Top = 303
    Width = 321
    Height = 55
    TabOrder = 6
    object chk_grupo_articulos: TCheckBox
      Left = 8
      Top = 5
      Width = 121
      Height = 17
      Caption = 'Por grupo Articulo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_grupo_articulosClick
    end
    object grupo_articulos: TDBLookupComboBox
      Left = 164
      Top = 20
      Width = 141
      Height = 23
      Enabled = False
      KeyField = 'id_grupo'
      ListField = 'nombre'
      ListSource = DGrupoArticulos
      TabOrder = 1
      OnClick = grupo_articulosClick
    end
  end
  object DBodegas: TDataSource
    DataSet = QBodegas
    Left = 408
    Top = 96
  end
  object QBodegas: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'Select id_bodega, nombre From Bodega Order by nombre')
    Left = 488
    Top = 96
  end
  object QArticulos: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT id_articulo, nombre FROM articulo Order by nombre;')
    Left = 488
    Top = 160
  end
  object DArticulos: TDataSource
    DataSet = QArticulos
    Left = 408
    Top = 160
  end
  object Excel: TExcelApplication
    AutoConnect = True
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 498
    Top = 384
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 427
    Top = 384
  end
  object QArticulosCompletos: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT id_articulo, nombre FROM articulo ORDER BY nombre;')
    Left = 496
    Top = 224
  end
  object QGrupoArticulos: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT id_grupo, descripcion FROM grupo_articulos order by descr' +
        'ipcion;')
    Left = 496
    Top = 304
  end
  object DArticulosCompletos: TDataSource
    DataSet = QArticulosCompletos
    Left = 416
    Top = 232
  end
  object DGrupoArticulos: TDataSource
    DataSet = QGrupoArticulos
    Left = 416
    Top = 312
  end
end
