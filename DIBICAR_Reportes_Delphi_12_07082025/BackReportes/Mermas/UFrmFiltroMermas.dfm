object FrmFiltroMermas: TFrmFiltroMermas
  Left = 446
  Top = 189
  Width = 445
  Height = 465
  Caption = 'Reporte de Mermas'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnActivate = FormActivate
  PixelsPerInch = 96
  TextHeight = 13
  object Panel3: TPanel
    Left = 3
    Top = 4
    Width = 401
    Height = 70
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 222
      Top = 19
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label2: TLabel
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
      Width = 81
      Height = 21
      Date = 36411.462368981500000000
      Time = 36411.462368981500000000
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 264
      Top = 40
      Width = 81
      Height = 21
      Date = 36411.463322569400000000
      Time = 36411.463322569400000000
      TabOrder = 1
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
  object Panel1: TPanel
    Left = 3
    Top = 79
    Width = 401
    Height = 65
    BevelInner = bvLowered
    TabOrder = 1
    object Label3: TLabel
      Left = 208
      Top = 16
      Width = 167
      Height = 13
      Caption = 'Seleccione el Art'#237'culo de su inter'#233's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Chk_articulo: TCheckBox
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
      OnClick = Chk_articuloClick
    end
    object cbarticulo: TDBLookupComboBox
      Left = 160
      Top = 32
      Width = 225
      Height = 21
      Enabled = False
      KeyField = 'id_articulo'
      ListField = 'nombre'
      ListSource = Darticulo
      TabOrder = 1
    end
  end
  object Panel2: TPanel
    Left = 3
    Top = 151
    Width = 401
    Height = 65
    BevelInner = bvLowered
    TabOrder = 2
    object Label4: TLabel
      Left = 191
      Top = 16
      Width = 178
      Height = 13
      Caption = 'Seleccione la raz'#243'n que desea utilizar'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Cbx_RazonMerma: TDBLookupComboBox
      Left = 144
      Top = 32
      Width = 233
      Height = 21
      Enabled = False
      KeyField = 'id_merma'
      ListField = 'descripcion'
      ListSource = DataSource2
      TabOrder = 0
    end
    object chk_merma: TCheckBox
      Left = 8
      Top = 8
      Width = 129
      Height = 17
      Caption = 'Raz'#243'n de Merma'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = chk_mermaClick
    end
  end
  object GroupBox1: TGroupBox
    Left = 3
    Top = 294
    Width = 401
    Height = 57
    Caption = 'Origen de los Datos'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
    object rbact: TRadioButton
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
    object rbhist: TRadioButton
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
  object Button1: TButton
    Left = 19
    Top = 363
    Width = 75
    Height = 28
    Caption = '&Procesar'
    TabOrder = 4
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 166
    Top = 363
    Width = 75
    Height = 28
    Caption = '&Salir'
    TabOrder = 5
    OnClick = Button2Click
  end
  object Hola: TButton
    Left = 313
    Top = 363
    Width = 75
    Height = 28
    Caption = 'Ayuda'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 6
  end
  object Panel4: TPanel
    Left = 4
    Top = 221
    Width = 401
    Height = 65
    BevelInner = bvLowered
    TabOrder = 7
    object Label6: TLabel
      Left = 191
      Top = 16
      Width = 176
      Height = 13
      Caption = 'Seleccione la bodega origen a utilizar'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Cbx_BOrigen: TDBLookupComboBox
      Left = 144
      Top = 32
      Width = 233
      Height = 21
      Enabled = False
      KeyField = 'ID_BODEGA'
      ListField = 'NOMBRE'
      ListSource = DataSource1
      TabOrder = 0
    end
    object Chk_BOrigen: TCheckBox
      Left = 8
      Top = 8
      Width = 129
      Height = 17
      Caption = 'Bodega Origen'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = Chk_BOrigenClick
    end
  end
  object DataSource2: TDataSource
    DataSet = Q_Merma
    Left = 75
    Top = 181
  end
  object Q_Merma: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select * from merma where activo = 1')
    Left = 32
    Top = 184
  end
  object Qarticulo: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'select id_articulo,nombre from articulo where activo=1 order by ' +
        'nombre')
    Left = 26
    Top = 106
  end
  object Darticulo: TDataSource
    DataSet = Qarticulo
    Left = 58
    Top = 106
  end
  object QBodega: TQuery
    Active = True
    DatabaseName = 'BDPOS'
    SQL.Strings = (
      'select * from bodega where merma <> 1 order by nombre')
    Left = 36
    Top = 253
  end
  object DataSource1: TDataSource
    DataSet = QBodega
    Left = 76
    Top = 253
  end
  object q1: TQuery
    DatabaseName = 'BDPOS'
    Left = 104
    Top = 360
  end
  object Q2: TQuery
    DatabaseName = 'BDPOS'
    Left = 136
    Top = 360
  end
  object QRCompositeReport1: TQRCompositeReport
    OnAddReports = QRCompositeReport1AddReports
    Options = []
    PrinterSettings.Copies = 1
    PrinterSettings.OutputBin = Auto
    PrinterSettings.Duplex = False
    PrinterSettings.FirstPage = 0
    PrinterSettings.LastPage = 0
    PrinterSettings.ExtendedDuplex = 0
    PrinterSettings.UseStandardprinter = False
    PrinterSettings.UseCustomBinCode = False
    PrinterSettings.CustomBinCode = 0
    PrinterSettings.UseCustomPaperCode = False
    PrinterSettings.CustomPaperCode = 0
    PrinterSettings.PrintMetaFile = False
    PrinterSettings.Orientation = poPortrait
    PrinterSettings.PaperSize = Letter
    Left = 256
    Top = 360
  end
  object Database1: TDatabase
    AliasName = 'bdpos'
    Connected = True
    DatabaseName = 'bdpos'
    LoginPrompt = False
    Params.Strings = (
      'USER=ODBC@localhost'
      'PASSWORD=zeus532meth')
    SessionName = 'Default'
    Left = 8
    Top = 320
  end
end
