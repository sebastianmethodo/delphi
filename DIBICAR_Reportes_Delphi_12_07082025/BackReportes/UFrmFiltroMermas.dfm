object FrmFiltroMermas: TFrmFiltroMermas
  Left = 446
  Top = 189
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Reporte de Mermas'
  ClientHeight = 609
  ClientWidth = 427
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnActivate = FormActivate
  OnClose = FormClose
  TextHeight = 13
  object Panel3: TPanel
    Left = 3
    Top = 4
    Width = 414
    Height = 74
    BevelInner = bvLowered
    TabOrder = 0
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
      Top = 10
      Width = 137
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.462368981498002500
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 264
      Top = 40
      Width = 137
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.463322569397860200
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
    Top = 84
    Width = 414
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
      Width = 241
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
    Top = 156
    Width = 414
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
      Width = 257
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
    Top = 420
    Width = 414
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
    Left = 61
    Top = 551
    Width = 96
    Height = 35
    Caption = '&Procesar'
    TabOrder = 4
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 224
    Top = 551
    Width = 94
    Height = 35
    Caption = '&Salir'
    TabOrder = 5
    OnClick = Button2Click
  end
  object Panel4: TPanel
    Left = 4
    Top = 226
    Width = 414
    Height = 65
    BevelInner = bvLowered
    TabOrder = 6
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
      Left = 159
      Top = 32
      Width = 241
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
  object Panel9: TPanel
    Left = 3
    Top = 483
    Width = 414
    Height = 50
    BevelInner = bvLowered
    TabOrder = 7
    object chk_excel: TCheckBox
      Left = 12
      Top = 16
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
  object Panel7: TPanel
    Left = 3
    Top = 297
    Width = 414
    Height = 117
    BevelInner = bvLowered
    TabOrder = 8
    object Label9: TLabel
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
    object Label10: TLabel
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
      Left = 8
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
  object DataSource2: TDataSource
    DataSet = Q_Merma
    Left = 427
    Top = 170
  end
  object Darticulo: TDataSource
    DataSet = Qarticulo
    Left = 426
    Top = 95
  end
  object DataSource1: TDataSource
    DataSet = QBodega
    Left = 428
    Top = 250
  end
  object QRCompositeReport1: TQRCompositeReport
    OnAddReports = QRCompositeReport1AddReports
    Options = []
    PrinterSettings.Copies = 1
    PrinterSettings.OutputBin = Auto
    PrinterSettings.Duplex = False
    PrinterSettings.FirstPage = 0
    PrinterSettings.LastPage = 0
    PrinterSettings.UseStandardprinter = False
    PrinterSettings.UseCustomBinCode = False
    PrinterSettings.CustomBinCode = 0
    PrinterSettings.ExtendedDuplex = 0
    PrinterSettings.UseCustomPaperCode = False
    PrinterSettings.CustomPaperCode = 0
    PrinterSettings.PrintMetaFile = False
    PrinterSettings.MemoryLimit = 1000000
    PrinterSettings.PrintQuality = 0
    PrinterSettings.Collate = 0
    PrinterSettings.ColorOption = 0
    PrinterSettings.Orientation = poPortrait
    PrinterSettings.PaperSize = Letter
    PageCount = 0
    Left = 445
    Top = 490
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 358
    Top = 489
  end
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 317
    Top = 489
  end
  object Qarticulo: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select id_articulo,nombre from articulo where activo=1 order by ' +
        'nombre')
    Left = 472
    Top = 96
  end
  object Q_Merma: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_merma, descripcion from merma where activo = 1'
      'order by descripcion')
    Left = 472
    Top = 176
  end
  object QBodega: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select id_bodega, nombre from bodega where merma <> 1 order by n' +
        'ombre')
    Left = 464
    Top = 248
  end
  object qrc_RepMerma: TQRCompositeReport
    OnAddReports = qrc_RepMermaAddReports
    Options = []
    PrinterSettings.Copies = 1
    PrinterSettings.OutputBin = First
    PrinterSettings.Duplex = False
    PrinterSettings.FirstPage = 0
    PrinterSettings.LastPage = 0
    PrinterSettings.UseStandardprinter = False
    PrinterSettings.UseCustomBinCode = False
    PrinterSettings.CustomBinCode = 0
    PrinterSettings.ExtendedDuplex = 0
    PrinterSettings.UseCustomPaperCode = False
    PrinterSettings.CustomPaperCode = 0
    PrinterSettings.PrintMetaFile = False
    PrinterSettings.MemoryLimit = 1000000
    PrinterSettings.PrintQuality = 0
    PrinterSettings.Collate = 0
    PrinterSettings.ColorOption = 0
    PrinterSettings.Orientation = poPortrait
    PrinterSettings.PaperSize = Letter
    PageCount = 0
    Left = 434
    Top = 24
  end
  object dsPeriodo: TDataSource
    DataSet = qPeriodo
    Left = 464
    Top = 336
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
    Left = 424
    Top = 336
  end
end
