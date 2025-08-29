object FrmFiltroRptStockOnLine: TFrmFiltroRptStockOnLine
  Left = 317
  Top = 181
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Reporte Stock "On Line"'
  ClientHeight = 382
  ClientWidth = 407
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  TextHeight = 13
  object Button1: TButton
    Left = 18
    Top = 335
    Width = 75
    Height = 28
    Caption = '&Procesar'
    TabOrder = 0
    OnClick = Button1Click
  end
  object Panel2: TPanel
    Left = 2
    Top = 2
    Width = 401
    Height = 55
    BevelInner = bvLowered
    TabOrder = 1
    object bodega: TDBLookupComboBox
      Left = 152
      Top = 16
      Width = 225
      Height = 21
      DataField = 'Nombre'
      Enabled = False
      KeyField = 'Id_bodega'
      ListField = 'Nombre'
      ListSource = DataSource2
      TabOrder = 0
    end
    object Chk_Bodega: TCheckBox
      Left = 8
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Por Bodega'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = Chk_BodegaClick
    end
  end
  object Button2: TButton
    Left = 318
    Top = 335
    Width = 75
    Height = 28
    Caption = '&Salir'
    TabOrder = 2
    OnClick = Button2Click
  end
  object GroupBox1: TGroupBox
    Left = 1
    Top = 224
    Width = 402
    Height = 45
    Caption = 'Ordenado Por'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
    object orden_nombre: TRadioButton
      Left = 7
      Top = 21
      Width = 113
      Height = 17
      Caption = 'Nombre'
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
    object orden_codigo: TRadioButton
      Left = 279
      Top = 21
      Width = 113
      Height = 17
      Caption = 'C'#243'digo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
  end
  object Panel1: TPanel
    Left = 2
    Top = 58
    Width = 401
    Height = 55
    BevelInner = bvLowered
    TabOrder = 4
    object Chk_articulo: TCheckBox
      Left = 8
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Por Art'#237'culo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = Chk_articuloClick
    end
    object cbarticulo: TDBLookupComboBox
      Left = 152
      Top = 16
      Width = 225
      Height = 21
      Enabled = False
      KeyField = 'id_articulo'
      ListField = 'nombre'
      ListSource = Darticulo
      TabOrder = 1
    end
  end
  object Panel5: TPanel
    Left = 2
    Top = 116
    Width = 401
    Height = 54
    BevelInner = bvLowered
    TabOrder = 5
    object chk_grupo: TCheckBox
      Left = 8
      Top = 8
      Width = 121
      Height = 17
      Caption = 'Por Grupo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_grupoClick
    end
    object cbx_grupo: TDBLookupComboBox
      Left = 152
      Top = 16
      Width = 225
      Height = 21
      Enabled = False
      KeyField = 'id_grupo'
      ListField = 'nombre'
      ListSource = DS_Grupo
      TabOrder = 1
    end
  end
  object Button3: TButton
    Left = 112
    Top = 335
    Width = 185
    Height = 28
    Caption = 'Imprimir en Impresora de CUENTA'
    TabOrder = 6
    OnClick = Button3Click
  end
  object Panel3: TPanel
    Left = 2
    Top = 172
    Width = 401
    Height = 45
    BevelInner = bvLowered
    TabOrder = 7
    object chk_ArtNoStock: TCheckBox
      Left = 8
      Top = 16
      Width = 369
      Height = 17
      Caption = 'Incluir los art'#237'culos que NO TENGAN rebaje por venta'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_grupoClick
    end
  end
  object Panel9: TPanel
    Left = 2
    Top = 275
    Width = 401
    Height = 37
    BevelInner = bvLowered
    TabOrder = 8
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
  object DataSource2: TDataSource
    DataSet = qBodega
    Left = 402
    Top = 11
  end
  object Darticulo: TDataSource
    DataSet = qArt
    Left = 402
    Top = 66
  end
  object DS_Grupo: TDataSource
    DataSet = qGrupo
    Left = 397
    Top = 124
  end
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 318
    Top = 291
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 359
    Top = 291
  end
  object qBodega: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_bodega, nombre from bodega order by nombre ')
    Left = 448
    Top = 14
  end
  object qArt: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select id_articulo,nombre from articulo where activo=1 order by ' +
        'nombre')
    Left = 448
    Top = 70
  end
  object qGrupo: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT id_grupo, nombre FROM grupo_articulos')
    Left = 448
    Top = 126
  end
  object qSS1: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 416
    Top = 288
  end
  object qSS2: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 456
    Top = 288
  end
end
