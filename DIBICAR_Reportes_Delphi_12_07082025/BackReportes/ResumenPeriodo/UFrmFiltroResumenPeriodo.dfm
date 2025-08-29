object FrmFiltroResumenPeriodo: TFrmFiltroResumenPeriodo
  Left = 0
  Top = 0
  Caption = 'Filtros Resumen Consolidado Cierres de Periodo'
  ClientHeight = 345
  ClientWidth = 448
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Panel9: TPanel
    Left = 2
    Top = 228
    Width = 438
    Height = 37
    BevelInner = bvLowered
    TabOrder = 0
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
  object Panel3: TPanel
    Left = 3
    Top = 4
    Width = 438
    Height = 70
    BevelInner = bvLowered
    TabOrder = 1
    object Label5: TLabel
      Left = 10
      Top = 51
      Width = 155
      Height = 13
      Caption = 'Seleccione el periodo a consutar'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_periodo: TCheckBox
      Left = 8
      Top = 8
      Width = 161
      Height = 17
      Caption = 'Por cierres de periodo'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      State = cbChecked
      TabOrder = 0
      OnClick = chk_periodoClick
    end
    object cbx_periodo: TDBLookupComboBox
      Left = 190
      Top = 16
      Width = 233
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      KeyField = 'id_periodo'
      ListField = 'texto'
      ListSource = DataSource1
      ParentFont = False
      TabOrder = 1
    end
    object chk_periodoactual: TCheckBox
      Left = 190
      Top = 43
      Width = 137
      Height = 17
      Caption = 'Periodo en curso'
      TabOrder = 2
    end
  end
  object Button2: TButton
    Left = 239
    Top = 279
    Width = 75
    Height = 28
    Caption = '&Salir'
    TabOrder = 2
    OnClick = Button2Click
  end
  object Button1: TButton
    Left = 106
    Top = 279
    Width = 75
    Height = 28
    Caption = '&Procesar'
    TabOrder = 3
    OnClick = Button1Click
  end
  object Panel1: TPanel
    Left = 2
    Top = 76
    Width = 438
    Height = 70
    BevelInner = bvLowered
    TabOrder = 4
    object Label1: TLabel
      Left = 11
      Top = 49
      Width = 166
      Height = 13
      Caption = 'Seleccione el art'#237'culo de su inter'#233's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chkarticulo: TCheckBox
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
      OnClick = chkarticuloClick
    end
    object cbarticulo: TDBLookupComboBox
      Left = 153
      Top = 19
      Width = 270
      Height = 21
      Enabled = False
      KeyField = 'id_articulo'
      ListField = 'nombre'
      ListSource = Darticulo
      TabOrder = 1
    end
  end
  object Panel4: TPanel
    Left = 2
    Top = 152
    Width = 438
    Height = 70
    BevelInner = bvLowered
    TabOrder = 5
    object Label2: TLabel
      Left = 10
      Top = 49
      Width = 178
      Height = 13
      Caption = 'Seleccione el proveedor de su inter'#233's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chkProveedor: TCheckBox
      Left = 8
      Top = 8
      Width = 121
      Height = 17
      Caption = 'Por Proveedor'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chkProveedorClick
    end
    object cbProveedor: TDBLookupComboBox
      Left = 152
      Top = 16
      Width = 271
      Height = 21
      Enabled = False
      KeyField = 'id_proveedor'
      ListField = 'nombre'
      ListSource = Dprov
      TabOrder = 1
    end
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 455
    Top = 230
  end
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 494
    Top = 230
  end
  object Q1: TQuery
    DatabaseName = 'bdpos'
    Left = 498
    Top = 270
  end
  object DataSource1: TDataSource
    DataSet = Query1
    Left = 488
    Top = 16
  end
  object Query1: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'select id_periodo, CAST(CONCAT("PERIODO ",id_periodo, " ",finici' +
        'o, " - ",ftermino) as CHAR) AS  texto  from periodo')
    Left = 456
    Top = 16
  end
  object Qarticulo: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'select id_articulo,nombre from articulo where activo=1 order by ' +
        'nombre')
    Left = 480
    Top = 84
  end
  object Darticulo: TDataSource
    DataSet = Qarticulo
    Left = 448
    Top = 84
  end
  object Qprov: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select id_proveedor,nombre from proveedor order by nombre')
    Left = 483
    Top = 153
  end
  object Dprov: TDataSource
    DataSet = Qprov
    Left = 443
    Top = 153
  end
  object Q2: TQuery
    DatabaseName = 'bdpos'
    Left = 360
    Top = 272
  end
  object Q3: TQuery
    DatabaseName = 'bdpos'
    Left = 392
    Top = 272
  end
  object Q4: TQuery
    DatabaseName = 'bdpos'
    Left = 360
    Top = 328
  end
  object Q5: TQuery
    Left = 392
    Top = 328
  end
end
