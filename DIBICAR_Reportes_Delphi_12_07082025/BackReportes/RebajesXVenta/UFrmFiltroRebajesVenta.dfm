object FrmRebajesVenta: TFrmRebajesVenta
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Filtro Rebajes por Venta'
  ClientHeight = 474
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
      Left = 259
      Top = 15
      Width = 142
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.512032060199999300
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 259
      Top = 46
      Width = 142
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
      OnClick = chk_fechaClick
    end
  end
  object Panel2: TPanel
    Left = 8
    Top = 218
    Width = 414
    Height = 58
    BevelInner = bvLowered
    TabOrder = 1
    object Label3: TLabel
      Left = 192
      Top = 5
      Width = 154
      Height = 13
      Caption = 'Seleccione Art'#237'culo de su inter'#233's'
    end
    object chk_articulo: TCheckBox
      Left = 16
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
      Left = 184
      Top = 24
      Width = 217
      Height = 21
      Enabled = False
      KeyField = 'id_articulo'
      ListField = 'nombre'
      ListSource = DSarticulo
      TabOrder = 1
    end
  end
  object Button1: TButton
    Left = 71
    Top = 421
    Width = 124
    Height = 35
    Caption = '&Procesar'
    TabOrder = 2
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 230
    Top = 421
    Width = 124
    Height = 35
    Caption = '&Salir'
    TabOrder = 3
    OnClick = Button2Click
  end
  object Panel1: TPanel
    Left = 8
    Top = 282
    Width = 414
    Height = 56
    BevelInner = bvLowered
    TabOrder = 4
    object Label4: TLabel
      Left = 192
      Top = 5
      Width = 115
      Height = 13
      Caption = 'Seleccione Grupo Mayor'
    end
    object chk_bodega: TCheckBox
      Left = 16
      Top = 8
      Width = 129
      Height = 17
      Caption = 'Por Bodega'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_bodegaClick
    end
    object cbx_bodega: TDBLookupComboBox
      Left = 184
      Top = 24
      Width = 217
      Height = 21
      Enabled = False
      KeyField = 'id_bodega'
      ListField = 'nombre'
      ListSource = ds_Bodega
      TabOrder = 1
    end
  end
  object Panel9: TPanel
    Left = 8
    Top = 355
    Width = 414
    Height = 41
    BevelInner = bvLowered
    TabOrder = 5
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
  object Panel4: TPanel
    Left = 576
    Top = 8
    Width = 130
    Height = 41
    BevelInner = bvLowered
    TabOrder = 6
    Visible = False
    object chk_elaborados: TCheckBox
      Left = 16
      Top = 13
      Width = 209
      Height = 17
      Caption = 'No incluir art'#237'culos elaborados'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
  end
  object Panel5: TPanel
    Left = 8
    Top = 95
    Width = 414
    Height = 117
    BevelInner = bvLowered
    TabOrder = 7
    object Label6: TLabel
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
    object Label7: TLabel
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
      Left = 16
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
  object DSarticulo: TDataSource
    DataSet = Q1
    Left = 432
    Top = 233
  end
  object ds_Bodega: TDataSource
    DataSet = Q2
    Left = 432
    Top = 299
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 500
    Top = 355
  end
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 452
    Top = 363
  end
  object Q1: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select id_articulo,nombre from articulo where activo=1 order by ' +
        'nombre')
    Left = 476
    Top = 232
  end
  object Q2: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select id_bodega, nombre from bodega where merma <> 1 order by n' +
        'ombre')
    Left = 476
    Top = 296
  end
  object qSS: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    Left = 460
    Top = 416
  end
  object dsPeriodo: TDataSource
    DataSet = qPeriodo
    Left = 478
    Top = 111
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
    Left = 430
    Top = 111
  end
end
