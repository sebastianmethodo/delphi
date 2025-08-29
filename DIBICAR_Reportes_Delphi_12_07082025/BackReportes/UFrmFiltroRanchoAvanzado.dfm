object FrmFiltroRanchoAvanzado: TFrmFiltroRanchoAvanzado
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Filltros reporte Ranchos avanzados'
  ClientHeight = 436
  ClientWidth = 429
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnActivate = FormActivate
  OnClose = FormClose
  TextHeight = 13
  object Button1: TButton
    Left = 75
    Top = 389
    Width = 96
    Height = 35
    Caption = '&Procesar'
    TabOrder = 0
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 242
    Top = 389
    Width = 94
    Height = 35
    Caption = '&Salir'
    TabOrder = 1
    OnClick = Button2Click
  end
  object Panel5: TPanel
    Left = 3
    Top = 318
    Width = 414
    Height = 50
    BevelInner = bvLowered
    TabOrder = 2
    object chk_excel: TCheckBox
      Left = 9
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
  object Panel2: TPanel
    Left = 3
    Top = 82
    Width = 414
    Height = 74
    BevelInner = bvLowered
    TabOrder = 3
    object cbx_funcionario: TDBLookupComboBox
      Left = 136
      Top = 24
      Width = 273
      Height = 21
      DataField = 'Nombre'
      Enabled = False
      KeyField = 'id_cliente'
      ListField = 'nombre'
      ListSource = DS_Funcionario
      TabOrder = 0
    end
    object ChkFuncionario: TCheckBox
      Left = 8
      Top = 8
      Width = 113
      Height = 17
      Caption = 'Por Funcionario'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = ChkFuncionarioClick
    end
  end
  object Panel1: TPanel
    Left = 3
    Top = 162
    Width = 414
    Height = 74
    BevelInner = bvLowered
    TabOrder = 4
    object ChkDepto: TCheckBox
      Left = 8
      Top = 8
      Width = 122
      Height = 17
      Caption = 'Por Departamento'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = ChkDeptoClick
    end
    object cbx_depto: TDBLookupComboBox
      Left = 136
      Top = 24
      Width = 273
      Height = 21
      Enabled = False
      KeyField = 'id_centrocosto'
      ListField = 'nombre'
      ListSource = DS_depto
      TabOrder = 1
    end
  end
  object Panel3: TPanel
    Left = 3
    Top = 4
    Width = 414
    Height = 74
    BevelInner = bvLowered
    TabOrder = 5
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
      OnExit = hastaExit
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
  object Panel6: TPanel
    Left = 3
    Top = 242
    Width = 414
    Height = 70
    BevelInner = bvLowered
    TabOrder = 6
    object Label8: TLabel
      Left = 8
      Top = 8
      Width = 94
      Height = 13
      Caption = 'Vista del reporte'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object rdb_detalle: TRadioButton
      Left = 37
      Top = 32
      Width = 113
      Height = 17
      Caption = 'Detallado'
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
    object rdb_resumen: TRadioButton
      Left = 288
      Top = 32
      Width = 113
      Height = 17
      Caption = 'Resumido'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
  end
  object qSS: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 480
    Top = 344
  end
  object DS_depto: TDataSource
    DataSet = qDepto
    Left = 434
    Top = 175
  end
  object qDepto: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_centrocosto, nombre from centro_costo;')
    Left = 504
    Top = 176
  end
  object DS_Funcionario: TDataSource
    DataSet = qFuncionario
    Left = 434
    Top = 87
  end
  object qFuncionario: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select id_cliente, nombre from clientes where tipo='#39'Empleado'#39' an' +
        'd upper(nombre)<>'#39'CARGO HABITACION'#39';')
    Left = 504
    Top = 88
  end
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 368
    Top = 334
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 323
    Top = 331
  end
end
