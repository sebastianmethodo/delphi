object FrmFiltroUltimosConsumos: TFrmFiltroUltimosConsumos
  Left = 412
  Top = 272
  Caption = 'Filtro Reporte Ultimos Consumos'
  ClientHeight = 344
  ClientWidth = 435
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
    Left = 2
    Top = 3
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
    end
    object chk_fecha: TCheckBox
      Left = 16
      Top = 8
      Width = 137
      Height = 17
      Caption = 'Por Fecha Creaci'#243'n'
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
  object Panel8: TPanel
    Left = 2
    Top = 146
    Width = 428
    Height = 60
    BevelInner = bvLowered
    TabOrder = 1
    object Label3: TLabel
      Left = 18
      Top = 27
      Width = 106
      Height = 13
      Caption = 'Seleccione la Comuna'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_comuna: TCheckBox
      Left = 16
      Top = 11
      Width = 137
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
      Left = 184
      Top = 20
      Width = 233
      Height = 21
      Enabled = False
      KeyField = 'ciu_sec_codigo'
      ListField = 'ciu_sec_nombre'
      ListSource = DataSource1
      TabOrder = 1
    end
  end
  object Panel1: TPanel
    Left = 2
    Top = 83
    Width = 428
    Height = 60
    BevelInner = bvLowered
    TabOrder = 2
    object Label4: TLabel
      Left = 18
      Top = 27
      Width = 99
      Height = 13
      Caption = 'Seleccione el Cliente'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object chk_nombre: TCheckBox
      Left = 16
      Top = 11
      Width = 137
      Height = 17
      Caption = 'Por Cliente'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_nombreClick
    end
    object cbx_nombre: TDBLookupComboBox
      Left = 160
      Top = 20
      Width = 257
      Height = 21
      Enabled = False
      KeyField = 'id_cliente'
      ListField = 'nombre'
      ListSource = DataSource2
      TabOrder = 1
    end
  end
  object Button1: TButton
    Left = 88
    Top = 289
    Width = 113
    Height = 33
    Caption = 'Procesar'
    TabOrder = 3
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 240
    Top = 289
    Width = 113
    Height = 33
    Caption = 'Salir'
    TabOrder = 4
    OnClick = Button2Click
  end
  object Panel2: TPanel
    Left = 2
    Top = 209
    Width = 428
    Height = 60
    BevelInner = bvLowered
    TabOrder = 5
    object Label6: TLabel
      Left = 18
      Top = 33
      Width = 351
      Height = 22
      AutoSize = False
      Caption = 
        'Genera el listado de todos los registros disponibles en la base ' +
        'de datos.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object chk_todos: TCheckBox
      Left = 16
      Top = 17
      Width = 137
      Height = 17
      Caption = 'Todos'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_todosClick
    end
  end
  object DataSource1: TDataSource
    DataSet = Query1
    Left = 122
    Top = 155
  end
  object Query1: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'select ciu_sec_codigo, ciu_sec_nombre from ciudad order by ciu_s' +
        'ec_nombre')
    Left = 154
    Top = 155
  end
  object Query2: TQuery
    DatabaseName = 'bdpos'
    Left = 8
    Top = 289
  end
  object Query3: TQuery
    DatabaseName = 'bdpos'
    Left = 48
    Top = 289
  end
  object DataSource2: TDataSource
    DataSet = Query4
    Left = 106
    Top = 106
  end
  object Query4: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select id_cliente, nombre from clientes order by nombre')
    Left = 138
    Top = 106
  end
  object Query5: TQuery
    DatabaseName = 'bdpos'
    Left = 368
    Top = 289
  end
end
