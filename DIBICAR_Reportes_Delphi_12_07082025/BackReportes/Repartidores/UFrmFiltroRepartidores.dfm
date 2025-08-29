object FrmFiltroRepartidores: TFrmFiltroRepartidores
  Left = 351
  Top = 181
  Caption = 'Filtro Reporte Repartidores Delivery'
  ClientHeight = 343
  ClientWidth = 443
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
    Left = 8
    Top = 7
    Width = 428
    Height = 74
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 262
      Top = 15
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label2: TLabel
      Left = 262
      Top = 45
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
      Left = 304
      Top = 10
      Width = 113
      Height = 25
      Date = 36411.512032060190000000
      Time = 36411.512032060190000000
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 304
      Top = 40
      Width = 113
      Height = 25
      Date = 36411.512065046300000000
      Time = 36411.512065046300000000
      TabOrder = 1
      OnExit = hastaExit
    end
    object chk_fechas: TCheckBox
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
  object Panel7: TPanel
    Left = 8
    Top = 87
    Width = 428
    Height = 61
    BevelInner = bvLowered
    TabOrder = 1
    object Label9: TLabel
      Left = 16
      Top = 34
      Width = 100
      Height = 13
      Caption = 'Seleccione Operador'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_operador: TCheckBox
      Left = 16
      Top = 10
      Width = 105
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
    object cbx_operador: TDBLookupComboBox
      Left = 199
      Top = 20
      Width = 217
      Height = 21
      Enabled = False
      KeyField = 'id_operador'
      ListField = 'nombre'
      ListSource = DataSource1
      TabOrder = 1
    end
  end
  object Button1: TButton
    Left = 80
    Top = 288
    Width = 89
    Height = 33
    Caption = 'Procesar'
    TabOrder = 2
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 240
    Top = 288
    Width = 89
    Height = 33
    Caption = 'Salir'
    TabOrder = 3
    OnClick = Button2Click
  end
  object Panel1: TPanel
    Left = 8
    Top = 154
    Width = 428
    Height = 61
    BevelInner = bvLowered
    TabOrder = 4
    object Label3: TLabel
      Left = 16
      Top = 34
      Width = 95
      Height = 13
      Caption = 'Seleccione Comuna'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_comuna: TCheckBox
      Left = 16
      Top = 10
      Width = 105
      Height = 17
      Caption = 'Por Comuna'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_comunaClick
    end
    object cbx_comuna: TDBLookupComboBox
      Left = 199
      Top = 20
      Width = 217
      Height = 21
      Enabled = False
      KeyField = 'id'
      ListField = 'ciu_sec_nombre'
      ListSource = DataSource2
      TabOrder = 1
    end
  end
  object Panel9: TPanel
    Left = 8
    Top = 221
    Width = 428
    Height = 37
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
  object DataSource1: TDataSource
    DataSet = Query1
    Left = 488
    Top = 119
  end
  object Query1: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select id_operador, nombre from operador')
    Left = 456
    Top = 119
  end
  object Query2: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select id, ciu_sec_nombre from ciudad order by ciu_sec_codigo;')
    Left = 456
    Top = 184
  end
  object DataSource2: TDataSource
    DataSet = Query2
    Left = 488
    Top = 184
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 234
    Top = 230
  end
  object Excel2: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 194
    Top = 230
  end
  object Q1: TQuery
    DatabaseName = 'bdpos'
    Left = 274
    Top = 230
  end
end
