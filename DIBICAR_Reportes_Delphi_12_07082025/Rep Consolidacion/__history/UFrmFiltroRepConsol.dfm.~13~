object FrmFiltroRepConsol: TFrmFiltroRepConsol
  Left = 184
  Top = 169
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Reporte de Gesti'#243'n'
  ClientHeight = 220
  ClientWidth = 413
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
    Left = 3
    Top = 4
    Width = 401
    Height = 70
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 70
      Top = 35
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label2: TLabel
      Left = 214
      Top = 35
      Width = 31
      Height = 13
      Caption = 'Hasta:'
    end
    object Label5: TLabel
      Left = 10
      Top = 11
      Width = 139
      Height = 13
      Caption = 'Seleccione Fecha de Estudio'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object desde: TDateTimePicker
      Left = 112
      Top = 32
      Width = 81
      Height = 25
      Date = 36411.462368981500000000
      Time = 36411.462368981500000000
      TabOrder = 0
    end
    object Hasta: TDateTimePicker
      Left = 256
      Top = 32
      Width = 81
      Height = 25
      Date = 36411.463322569400000000
      Time = 36411.463322569400000000
      TabOrder = 1
      OnExit = HastaExit
    end
  end
  object BProcesa: TButton
    Left = 40
    Top = 161
    Width = 75
    Height = 28
    Caption = '&Procesar'
    Default = True
    TabOrder = 1
    OnClick = BProcesaClick
  end
  object Button2: TButton
    Left = 173
    Top = 161
    Width = 75
    Height = 28
    Caption = '&Salir'
    TabOrder = 2
    OnClick = Button2Click
  end
  object Hola: TButton
    Left = 304
    Top = 161
    Width = 75
    Height = 28
    Caption = 'Ayuda'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
  end
  object ProgressBar1: TProgressBar
    Left = 0
    Top = 204
    Width = 413
    Height = 16
    Align = alBottom
    Max = 200
    Step = 1
    TabOrder = 4
  end
  object RBResumen: TRadioButton
    Left = 296
    Top = 89
    Width = 105
    Height = 17
    Caption = 'Resumen'
    Checked = True
    TabOrder = 5
    TabStop = True
  end
  object RBGrafico: TRadioButton
    Left = 296
    Top = 128
    Width = 105
    Height = 17
    Caption = 'Gr'#225'ficos'
    TabOrder = 6
    Visible = False
  end
  object chk_xls: TCheckBox
    Left = 8
    Top = 96
    Width = 169
    Height = 17
    Caption = 'Exportar resultado a EXCEL'
    TabOrder = 7
  end
  object chk_pdf: TCheckBox
    Left = 8
    Top = 128
    Width = 169
    Height = 17
    Caption = 'Exportar resultado a PDF'
    TabOrder = 8
  end
  object Table1: TTable
    DatabaseName = 'BDPos'
    DefaultIndex = False
    TableName = 'Conf_Sistema'
    Left = 40
    Top = 40
    object Table1DiaFiscal: TDateField
      FieldName = 'DiaFiscal'
    end
  end
  object QVacia: TQuery
    DatabaseName = 'BDPos'
    Left = 424
    Top = 64
  end
  object QInserta: TQuery
    DatabaseName = 'BDPos'
    Left = 427
    Top = 12
  end
  object Query1: TQuery
    DatabaseName = 'BDPos'
    Left = 11
    Top = 36
  end
  object QRCompositeReport1: TQRCompositeReport
    OnAddReports = QRCompositeReport1AddReports
    Options = [FirstPageHeader, LastPageFooter]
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
    Left = 8
    Top = 200
  end
  object Query2: TQuery
    DatabaseName = 'BDPos'
    Left = 464
    Top = 64
  end
end
