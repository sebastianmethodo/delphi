object FrmFiltroDetTipoMesas: TFrmFiltroDetTipoMesas
  Left = 270
  Top = 169
  Caption = 'Filtro Detalle Tipo Mesas'
  ClientHeight = 292
  ClientWidth = 416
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
  object Panel1: TPanel
    Left = 8
    Top = 8
    Width = 401
    Height = 81
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 240
      Top = 20
      Width = 31
      Height = 13
      Caption = 'Desde'
    end
    object Label2: TLabel
      Left = 240
      Top = 53
      Width = 28
      Height = 13
      Caption = 'Hasta'
    end
    object Label3: TLabel
      Left = 16
      Top = 56
      Width = 150
      Height = 13
      Caption = 'Seleccione Fecha de inicio y fin'
    end
    object desde: TDateTimePicker
      Left = 280
      Top = 15
      Width = 97
      Height = 25
      Date = 41032.518047025470000000
      Time = 41032.518047025470000000
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 280
      Top = 48
      Width = 97
      Height = 25
      Date = 41032.518641006940000000
      Time = 41032.518641006940000000
      TabOrder = 1
    end
    object chk_fecha: TCheckBox
      Left = 16
      Top = 16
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
    Top = 96
    Width = 401
    Height = 65
    BevelInner = bvLowered
    TabOrder = 1
    object chk_turno: TCheckBox
      Left = 16
      Top = 16
      Width = 97
      Height = 17
      Caption = 'Por Turno'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_turnoClick
    end
    object cbx_turno: TDBLookupComboBox
      Left = 296
      Top = 16
      Width = 81
      Height = 21
      Enabled = False
      KeyField = 'id_turno'
      ListField = 'id_turno'
      ListSource = DataSource1
      TabOrder = 1
    end
  end
  object btnsalir: TButton
    Left = 232
    Top = 248
    Width = 89
    Height = 33
    Caption = 'Salir'
    TabOrder = 2
    OnClick = btnsalirClick
  end
  object btnprocesar: TButton
    Left = 88
    Top = 248
    Width = 89
    Height = 33
    Caption = 'Procesar'
    TabOrder = 3
    OnClick = btnprocesarClick
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 176
    Width = 401
    Height = 57
    Caption = 'Origen de los Datos'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 4
    object rdb_actuales: TRadioButton
      Left = 16
      Top = 24
      Width = 113
      Height = 17
      Caption = 'Actuales'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = rdb_actualesClick
    end
    object rdb_historicos: TRadioButton
      Left = 264
      Top = 24
      Width = 113
      Height = 17
      Caption = 'Hist'#243'ricos'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      TabStop = True
      OnClick = rdb_historicosClick
    end
  end
  object Qturno: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select id_turno from turno group by id_turno order by id_turno')
    Left = 104
    Top = 112
  end
  object DataSource1: TDataSource
    DataSet = Qturno
    Left = 136
    Top = 112
  end
  object Query1: TQuery
    DatabaseName = 'BDPos'
    Left = 8
    Top = 240
  end
end
