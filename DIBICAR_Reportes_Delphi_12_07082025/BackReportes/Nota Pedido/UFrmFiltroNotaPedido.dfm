object FrmFiltroNotaPedido: TFrmFiltroNotaPedido
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Filtro Reporte Notas de Pedido'
  ClientHeight = 438
  ClientWidth = 435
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
    Left = 3
    Top = 4
    Width = 422
    Height = 70
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 222
      Top = 14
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
      Width = 146
      Height = 13
      Caption = 'Seleccione la fecha de ingreso'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object desde: TDateTimePicker
      Left = 264
      Top = 9
      Width = 136
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.462368981498002500
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 264
      Top = 40
      Width = 136
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.463322569397860200
      TabOrder = 1
      OnExit = hastaExit
    end
    object chk_fecha: TCheckBox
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
  object Button2: TButton
    Left = 240
    Top = 387
    Width = 87
    Height = 35
    Caption = '&Salir'
    TabOrder = 1
    OnClick = Button2Click
  end
  object Button1: TButton
    Left = 87
    Top = 387
    Width = 87
    Height = 35
    Caption = '&Procesar'
    TabOrder = 2
    OnClick = Button1Click
  end
  object Panel1: TPanel
    Left = 2
    Top = 80
    Width = 423
    Height = 70
    BevelInner = bvLowered
    TabOrder = 3
    object Label3: TLabel
      Left = 11
      Top = 49
      Width = 173
      Height = 13
      Caption = 'Ingrese el n'#250'mero de nota de pedido'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_notapedido: TCheckBox
      Left = 11
      Top = 8
      Width = 161
      Height = 17
      Caption = 'Por N'#250'mero de Nota'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_notapedidoClick
    end
    object Txt_NumeroNota: TEdit
      Left = 272
      Top = 24
      Width = 129
      Height = 21
      Enabled = False
      TabOrder = 1
      OnKeyPress = Txt_NumeroNotaKeyPress
    end
  end
  object Panel2: TPanel
    Left = 2
    Top = 156
    Width = 423
    Height = 70
    BevelInner = bvLowered
    TabOrder = 4
    object Label4: TLabel
      Left = 11
      Top = 49
      Width = 198
      Height = 13
      Caption = 'Seleccione la bodega de origen su inter'#233's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object cbx_BodOrigen: TDBLookupComboBox
      Left = 200
      Top = 19
      Width = 201
      Height = 21
      Enabled = False
      KeyField = 'id_bodega'
      ListField = 'nombre'
      ListSource = DataSource2
      TabOrder = 0
    end
    object chk_bodega: TCheckBox
      Left = 8
      Top = 8
      Width = 137
      Height = 17
      Caption = 'Por Bodega Origen'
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
  object Panel5: TPanel
    Left = 2
    Top = 232
    Width = 423
    Height = 80
    BevelInner = bvLowered
    TabOrder = 5
    object Label7: TLabel
      Left = 26
      Top = 33
      Width = 32
      Height = 13
      Caption = 'Origen'
    end
    object Label8: TLabel
      Left = 223
      Top = 33
      Width = 36
      Height = 13
      Caption = 'Destino'
    end
    object chk_EntreBodegas: TCheckBox
      Left = 8
      Top = 8
      Width = 121
      Height = 17
      Caption = 'Entre Bodegas'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_EntreBodegasClick
    end
    object cbx_BDestino: TDBLookupComboBox
      Left = 221
      Top = 48
      Width = 180
      Height = 21
      Enabled = False
      KeyField = 'id_bodega'
      ListField = 'nombre'
      ListSource = DataSource1
      TabOrder = 1
    end
    object cbx_Borigen: TDBLookupComboBox
      Left = 23
      Top = 48
      Width = 180
      Height = 21
      Enabled = False
      KeyField = 'id_bodega'
      ListField = 'nombre'
      ListSource = DataSource3
      TabOrder = 2
    end
  end
  object Panel9: TPanel
    Left = 2
    Top = 335
    Width = 423
    Height = 37
    BevelInner = bvLowered
    TabOrder = 6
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
  object Panel4: TPanel
    Left = 505
    Top = 366
    Width = 88
    Height = 35
    BevelInner = bvLowered
    TabOrder = 7
    Visible = False
    object Label6: TLabel
      Left = 17
      Top = 9
      Width = 248
      Height = 13
      Caption = 'Selecciones el cr'#237'terio de las notas de pedido a listar'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object rdb_solo_pendientes: TRadioButton
      Left = 16
      Top = 30
      Width = 113
      Height = 25
      Caption = 'S'#243'lo pendientes'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object rdb_solo_procesadas: TRadioButton
      Left = 160
      Top = 30
      Width = 113
      Height = 25
      Caption = 'S'#243'lo procesadas'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
    object rdb_todas: TRadioButton
      Left = 315
      Top = 30
      Width = 75
      Height = 25
      Caption = 'Todas'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      TabStop = True
    end
  end
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 301
    Top = 344
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 342
    Top = 344
  end
  object DataSource3: TDataSource
    DataSet = QBOrigen
    Left = 459
    Top = 243
  end
  object DataSource1: TDataSource
    DataSet = qBDestino
    Left = 464
    Top = 312
  end
  object DataSource2: TDataSource
    DataSet = qBodOrigen
    Left = 456
    Top = 176
  end
  object qBodOrigen: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_bodega, nombre from bodega where id_bodega>0')
    Left = 504
    Top = 172
  end
  object QBOrigen: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_bodega, nombre from bodega where id_bodega>0')
    Left = 504
    Top = 244
  end
  object qBDestino: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_bodega, nombre from bodega where id_bodega>0')
    Left = 512
    Top = 308
  end
end
