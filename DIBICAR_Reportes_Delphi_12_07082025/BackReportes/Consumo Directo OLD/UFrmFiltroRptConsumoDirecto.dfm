object FrmFiltroRptConsumoDirecto: TFrmFiltroRptConsumoDirecto
  Left = 378
  Top = 115
  Caption = 'Filtro Reporte Consumo Directo'
  ClientHeight = 411
  ClientWidth = 411
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnActivate = FormActivate
  PixelsPerInch = 96
  TextHeight = 13
  object Hola: TButton
    Left = 291
    Top = 371
    Width = 75
    Height = 28
    Caption = 'Ayuda'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    OnClick = HolaClick
  end
  object Button1: TButton
    Left = 43
    Top = 371
    Width = 75
    Height = 28
    Caption = '&Procesar'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 166
    Top = 371
    Width = 75
    Height = 28
    Caption = '&Salir'
    TabOrder = 2
    OnClick = Button2Click
  end
  object Panel3: TPanel
    Left = 2
    Top = 80
    Width = 400
    Height = 65
    BevelInner = bvLowered
    TabOrder = 3
    object Label2: TLabel
      Left = 208
      Top = 16
      Width = 166
      Height = 13
      Caption = 'Seleccione la bodega de su inter'#233's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_bodega: TCheckBox
      Left = 8
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Bodega'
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
      Left = 160
      Top = 32
      Width = 225
      Height = 21
      Enabled = False
      KeyField = 'id_bodega'
      ListField = 'nombre'
      ListSource = DBodega
      TabOrder = 1
    end
  end
  object Panel1: TPanel
    Left = 2
    Top = 4
    Width = 400
    Height = 70
    BevelInner = bvLowered
    TabOrder = 4
    object Label1: TLabel
      Left = 222
      Top = 19
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label3: TLabel
      Left = 222
      Top = 43
      Width = 31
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
      Top = 16
      Width = 105
      Height = 21
      Date = 36411.462368981500000000
      Time = 36411.462368981500000000
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 264
      Top = 40
      Width = 105
      Height = 21
      Date = 36411.463322569400000000
      Time = 36411.463322569400000000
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
      OnClick = Chk_FechaClick
    end
  end
  object GroupBox1: TGroupBox
    Left = 2
    Top = 302
    Width = 400
    Height = 57
    Caption = 'Origen de los Datos'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 5
    object rd_actual: TRadioButton
      Left = 80
      Top = 24
      Width = 113
      Height = 17
      Caption = 'Actuales'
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
    object rd_historico: TRadioButton
      Left = 248
      Top = 24
      Width = 113
      Height = 17
      Caption = 'Hist'#243'ricos'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
  end
  object Panel2: TPanel
    Left = 2
    Top = 151
    Width = 400
    Height = 65
    BevelInner = bvLowered
    TabOrder = 6
    object Label4: TLabel
      Left = 208
      Top = 16
      Width = 172
      Height = 13
      Caption = 'Seleccione el operador de su inter'#233's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_operador: TCheckBox
      Left = 8
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Operador'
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
      Left = 160
      Top = 32
      Width = 225
      Height = 21
      Enabled = False
      KeyField = 'id_operador'
      ListField = 'nombre'
      ListSource = DOperador
      TabOrder = 1
    end
  end
  object Panel4: TPanel
    Left = 2
    Top = 222
    Width = 400
    Height = 65
    BevelInner = bvLowered
    TabOrder = 7
    object Label6: TLabel
      Left = 168
      Top = 16
      Width = 212
      Height = 13
      Caption = 'Seleccione el centro de ingreso de su inter'#233's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_centroingreso: TCheckBox
      Left = 8
      Top = 8
      Width = 121
      Height = 17
      Caption = 'Centro Ingreso'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_centroingresoClick
    end
    object cbx_centroingreso: TDBLookupComboBox
      Left = 160
      Top = 32
      Width = 225
      Height = 21
      Enabled = False
      KeyField = 'id_centroingreso'
      ListField = 'nombre'
      ListSource = DCentroIngreso
      TabOrder = 1
    end
  end
  object QBodega: TQuery
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'select id_bodega, nombre from bodega where merma <> 1 order by n' +
        'ombre')
    Left = 98
    Top = 103
  end
  object DBodega: TDataSource
    DataSet = QBodega
    Left = 130
    Top = 103
  end
  object QOperador: TQuery
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select nombre, id_operador from operador where activo=1')
    Left = 98
    Top = 175
  end
  object DOperador: TDataSource
    DataSet = QOperador
    Left = 130
    Top = 175
  end
  object QCentroIngreso: TQuery
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select nombre, id_centroingreso from centro_ingreso')
    Left = 98
    Top = 247
  end
  object DCentroIngreso: TDataSource
    DataSet = QCentroIngreso
    Left = 130
    Top = 247
  end
end
