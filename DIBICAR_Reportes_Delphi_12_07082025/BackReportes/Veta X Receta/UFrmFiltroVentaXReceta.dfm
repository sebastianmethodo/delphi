object FrmFiltroVentaXReceta: TFrmFiltroVentaXReceta
  Left = 368
  Top = 165
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Rebaje Ventas por Receta'
  ClientHeight = 530
  ClientWidth = 512
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnActivate = FormActivate
  OnCreate = FormCreate
  TextHeight = 13
  object Panel3: TPanel
    Left = 8
    Top = 4
    Width = 402
    Height = 85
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
      Top = 51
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
      Width = 118
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.512032060199999300
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 259
      Top = 46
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
  object Panel2: TPanel
    Left = 8
    Top = 95
    Width = 401
    Height = 58
    BevelInner = bvLowered
    TabOrder = 1
    object Label3: TLabel
      Left = 208
      Top = 8
      Width = 156
      Height = 13
      Caption = 'Seleccione Art'#237'culo de su inter'#233's'
    end
    object chk_articulo: TCheckBox
      Left = 16
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Por Articulo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_articuloClick
    end
    object articulo: TDBLookupComboBox
      Left = 192
      Top = 24
      Width = 193
      Height = 21
      KeyField = 'id_articulo'
      ListField = 'nombre'
      ListSource = DSarticulo
      TabOrder = 1
    end
  end
  object Button1: TButton
    Left = 45
    Top = 461
    Width = 124
    Height = 35
    Caption = '&Procesar'
    TabOrder = 2
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 216
    Top = 461
    Width = 124
    Height = 35
    Caption = '&Salir'
    TabOrder = 3
    OnClick = Button2Click
  end
  object Panel1: TPanel
    Left = 8
    Top = 159
    Width = 401
    Height = 56
    BevelInner = bvLowered
    TabOrder = 4
    object Label4: TLabel
      Left = 208
      Top = 8
      Width = 117
      Height = 13
      Caption = 'Seleccione Grupo Mayor'
    end
    object chkgm: TCheckBox
      Left = 16
      Top = 8
      Width = 129
      Height = 17
      Caption = 'Por Grupo Mayor'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chkgmClick
    end
    object cbgm: TDBLookupComboBox
      Left = 192
      Top = 24
      Width = 193
      Height = 21
      KeyField = 'id_grupomayor'
      ListField = 'nombre'
      ListSource = DSgmayor
      TabOrder = 1
    end
  end
  object Panel4: TPanel
    Left = 8
    Top = 220
    Width = 401
    Height = 58
    BevelInner = bvLowered
    TabOrder = 5
    object Label6: TLabel
      Left = 208
      Top = 8
      Width = 134
      Height = 13
      Caption = 'Seleccione Subgrupo Mayor'
    end
    object chksgm: TCheckBox
      Left = 16
      Top = 8
      Width = 145
      Height = 17
      Caption = 'Por Subgrupo Mayor'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chksgmClick
    end
    object cbsgm: TDBLookupComboBox
      Left = 192
      Top = 24
      Width = 193
      Height = 21
      KeyField = 'id_gmayor_art'
      ListField = 'nombre'
      ListSource = DSgmayor_art
      TabOrder = 1
    end
  end
  object rdb_actuales: TRadioButton
    Left = 8
    Top = 356
    Width = 81
    Height = 16
    Caption = 'Actuales'
    TabOrder = 6
    OnClick = rdb_actualesClick
  end
  object Panel5: TPanel
    Left = 8
    Top = 284
    Width = 401
    Height = 58
    BevelInner = bvLowered
    TabOrder = 7
    object Label7: TLabel
      Left = 208
      Top = 8
      Width = 123
      Height = 13
      Caption = 'Seleccione Grupo Articulo'
    end
    object chk_gra: TCheckBox
      Left = 16
      Top = 8
      Width = 145
      Height = 17
      Caption = 'Por Grupo Articulo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_graClick
    end
    object cbga: TDBLookupComboBox
      Left = 192
      Top = 24
      Width = 193
      Height = 21
      KeyField = 'id_grupo'
      ListField = 'nombre'
      ListSource = DA_GA
      TabOrder = 1
    end
  end
  object rdb_hist: TRadioButton
    Left = 328
    Top = 356
    Width = 81
    Height = 16
    Caption = 'Historicos'
    Checked = True
    TabOrder = 8
    TabStop = True
    OnClick = rdb_histClick
  end
  object Panel9: TPanel
    Left = 6
    Top = 391
    Width = 401
    Height = 50
    BevelInner = bvLowered
    TabOrder = 9
    object chk_excel: TCheckBox
      Left = 16
      Top = 16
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
  object DSarticulo: TDataSource
    DataSet = Q1
    Left = 416
    Top = 97
  end
  object DSgmayor: TDataSource
    DataSet = Q2
    Left = 416
    Top = 163
  end
  object DSgmayor_art: TDataSource
    DataSet = Q3
    Left = 416
    Top = 220
  end
  object DA_GA: TDataSource
    DataSet = Q4
    Left = 416
    Top = 288
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 442
    Top = 395
  end
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 410
    Top = 395
  end
  object Q1: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select id_articulo,nombre from articulo where activo=1 order by ' +
        'nombre')
    Left = 460
    Top = 96
  end
  object Q2: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_grupomayor, nombre from grupomayor order by nombre')
    Left = 460
    Top = 160
  end
  object Q3: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_gmayor_art,nombre from gmayor_art order by nombre')
    Left = 460
    Top = 224
  end
  object Q4: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_grupo,nombre from grupo_articulos order by nombre')
    Left = 460
    Top = 288
  end
  object Q5: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    Left = 476
    Top = 368
  end
end
