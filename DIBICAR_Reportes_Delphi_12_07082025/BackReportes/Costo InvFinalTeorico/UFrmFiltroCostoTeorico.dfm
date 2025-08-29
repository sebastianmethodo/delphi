object FrmFiltroCostoTeorico: TFrmFiltroCostoTeorico
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Filtro Reporte Costo Inv Final Te'#243'rico'
  ClientHeight = 502
  ClientWidth = 426
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  TextHeight = 13
  object Panel3: TPanel
    Left = 3
    Top = 4
    Width = 414
    Height = 85
    BevelInner = bvLowered
    TabOrder = 0
    object Label5: TLabel
      Left = 8
      Top = 5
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
    object Label1: TLabel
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
  end
  object Panel5: TPanel
    Left = 3
    Top = 350
    Width = 414
    Height = 40
    BevelInner = bvLowered
    TabOrder = 1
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
  object Button1: TButton
    Left = 102
    Top = 412
    Width = 96
    Height = 35
    Caption = '&Procesar'
    TabOrder = 2
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 242
    Top = 412
    Width = 94
    Height = 35
    Caption = '&Salir'
    TabOrder = 3
    OnClick = Button2Click
  end
  object Panel4: TPanel
    Left = 3
    Top = 190
    Width = 414
    Height = 74
    BevelInner = bvLowered
    TabOrder = 4
    object cbx_grupo: TDBLookupComboBox
      Left = 128
      Top = 25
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
  object Panel1: TPanel
    Left = 3
    Top = 110
    Width = 414
    Height = 74
    BevelInner = bvLowered
    TabOrder = 5
    object cbx_articulo: TDBLookupComboBox
      Left = 128
      Top = 25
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
  object Panel2: TPanel
    Left = 3
    Top = 270
    Width = 414
    Height = 74
    BevelInner = bvLowered
    TabOrder = 6
    object cbx_grupomayor: TDBLookupComboBox
      Left = 128
      Top = 25
      Width = 273
      Height = 21
      DataField = 'Nombre'
      Enabled = False
      KeyField = 'id_grupomayor'
      ListField = 'nombre'
      ListSource = dsGrupoMayor
      TabOrder = 0
    end
    object chk_grupomayor: TCheckBox
      Left = 8
      Top = 8
      Width = 128
      Height = 17
      Caption = 'Por Grupo Mayor'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = chk_grupomayorClick
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 466
    Width = 426
    Height = 17
    Panels = <>
    SimplePanel = True
    SizeGrip = False
  end
  object ProgressBar1: TProgressBar
    Left = 0
    Top = 483
    Width = 426
    Height = 19
    Align = alBottom
    Max = 250
    Step = 1
    TabOrder = 8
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
    Top = 24
  end
  object dsPeriodo: TDataSource
    DataSet = qPeriodo
    Left = 480
    Top = 24
  end
  object qGrupoArticulo: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_grupo, nombre from grupo_articulos order by nombre')
    Left = 472
    Top = 212
  end
  object ds_GrupoArticulo: TDataSource
    DataSet = qGrupoArticulo
    Left = 432
    Top = 212
  end
  object qArticulo: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_articulo, nombre from articulo order by nombre')
    Left = 472
    Top = 116
  end
  object DS_Articulo: TDataSource
    DataSet = qArticulo
    Left = 434
    Top = 115
  end
  object qGrupoMayor: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select id_grupomayor, nombre from grupomayor where id_grupomayor' +
        '>0 order by nombre')
    Left = 472
    Top = 292
  end
  object dsGrupoMayor: TDataSource
    DataSet = qGrupoMayor
    Left = 432
    Top = 292
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 463
    Top = 359
  end
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 430
    Top = 359
  end
end
