object FrmFiltroStockDiarioArt: TFrmFiltroStockDiarioArt
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Filtro Stock Diario de Art'#237'culos'
  ClientHeight = 431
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
    Left = 8
    Top = 4
    Width = 410
    Height = 60
    BevelInner = bvLowered
    TabOrder = 0
    object Label5: TLabel
      Left = 16
      Top = 23
      Width = 149
      Height = 13
      Caption = 'Seleccione la fecha a consultar'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Fecha: TDateTimePicker
      Left = 232
      Top = 18
      Width = 153
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.512032060199999300
      TabOrder = 0
    end
  end
  object Panel2: TPanel
    Left = 8
    Top = 70
    Width = 410
    Height = 60
    BevelInner = bvLowered
    TabOrder = 1
    object chk_articulo: TCheckBox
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
      OnClick = chk_articuloClick
    end
    object cbx_articulo: TDBLookupComboBox
      Left = 160
      Top = 20
      Width = 241
      Height = 21
      Enabled = False
      KeyField = 'id_articulo'
      ListField = 'nombre'
      ListSource = dsArt
      TabOrder = 1
    end
  end
  object Button2: TButton
    Left = 232
    Top = 340
    Width = 94
    Height = 35
    Caption = '&Salir'
    TabOrder = 2
    OnClick = Button2Click
  end
  object Button1: TButton
    Left = 92
    Top = 340
    Width = 96
    Height = 35
    Caption = '&Procesar'
    TabOrder = 3
    OnClick = Button1Click
  end
  object Panel5: TPanel
    Left = 8
    Top = 278
    Width = 410
    Height = 40
    BevelInner = bvLowered
    TabOrder = 4
    object chk_excel: TCheckBox
      Left = 8
      Top = 10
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
  object Panel1: TPanel
    Left = 8
    Top = 202
    Width = 410
    Height = 60
    BevelInner = bvLowered
    TabOrder = 5
    object cbx_bodega: TDBLookupComboBox
      Left = 160
      Top = 20
      Width = 241
      Height = 21
      DataField = 'Nombre'
      Enabled = False
      KeyField = 'id_bodega'
      ListField = 'nombre'
      ListSource = dsBod
      TabOrder = 0
    end
    object chk_bodega: TCheckBox
      Left = 8
      Top = 8
      Width = 128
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
  object Panel4: TPanel
    Left = 8
    Top = 136
    Width = 410
    Height = 60
    BevelInner = bvLowered
    TabOrder = 6
    object cbx_grupo: TDBLookupComboBox
      Left = 160
      Top = 20
      Width = 241
      Height = 21
      DataField = 'Nombre'
      Enabled = False
      KeyField = 'id_grupo'
      ListField = 'nombre'
      ListSource = dsGrpArt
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
  object StatusBar1: TStatusBar
    Left = 0
    Top = 395
    Width = 425
    Height = 17
    Panels = <>
    SimplePanel = True
    SizeGrip = False
  end
  object ProgressBar1: TProgressBar
    Left = 0
    Top = 412
    Width = 425
    Height = 19
    Align = alBottom
    Max = 250
    Step = 1
    TabOrder = 8
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 454
    Top = 287
  end
  object Q1: TADOQuery
    Parameters = <>
    Left = 424
    Top = 288
  end
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 445
    Top = 335
  end
  object dsArt: TDataSource
    DataSet = qArt
    Left = 464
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
    Left = 432
    Top = 86
  end
  object dsGrpArt: TDataSource
    DataSet = qGrpArt
    Left = 464
    Top = 152
  end
  object qGrpArt: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_grupo, nombre from grupo_articulos order by nombre ')
    Left = 432
    Top = 150
  end
  object dsBod: TDataSource
    DataSet = qBod
    Left = 464
    Top = 216
  end
  object qBod: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select id_bodega, nombre from bodega where merma<>1 order by nom' +
        'bre')
    Left = 432
    Top = 214
  end
end
