object FrmFiltroBoletasD: TFrmFiltroBoletasD
  Left = 0
  Top = 0
  Caption = 'Reporte Detalle Boletas'
  ClientHeight = 443
  ClientWidth = 848
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poMainFormCenter
  Scaled = False
  OnActivate = FormActivate
  OnCreate = FormCreate
  TextHeight = 15
  object Panel1: TPanel
    Left = 8
    Top = 8
    Width = 369
    Height = 81
    TabOrder = 0
    object Label1: TLabel
      Left = 178
      Top = 21
      Width = 38
      Height = 15
      Caption = 'Desde:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 180
      Top = 47
      Width = 34
      Height = 15
      Caption = 'Hasta:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object chk_fecha: TCheckBox
      Left = 8
      Top = 21
      Width = 97
      Height = 17
      Caption = 'Por Fecha'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      State = cbChecked
      TabOrder = 0
    end
    object desde: TDateTimePicker
      Left = 222
      Top = 15
      Width = 130
      Height = 23
      Date = 45882.000000000000000000
      Time = 0.447964166669407900
      TabOrder = 1
    end
    object hasta: TDateTimePicker
      Left = 222
      Top = 44
      Width = 130
      Height = 23
      Date = 45882.000000000000000000
      Time = 0.448040370371018100
      TabOrder = 2
    end
  end
  object Panel2: TPanel
    Left = 8
    Top = 95
    Width = 369
    Height = 58
    TabOrder = 1
    object chk_proveedor: TCheckBox
      Left = 8
      Top = 16
      Width = 113
      Height = 17
      Caption = 'Por Proveedor'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_proveedorClick
    end
    object prove: TDBLookupComboBox
      Left = 161
      Top = 16
      Width = 192
      Height = 23
      Enabled = False
      KeyField = 'id_proveedor'
      ListField = 'nombre'
      ListSource = Dpro
      TabOrder = 1
    end
  end
  object Panel3: TPanel
    Left = 8
    Top = 159
    Width = 370
    Height = 58
    TabOrder = 2
    object chk_clasificacion: TCheckBox
      Left = 8
      Top = 17
      Width = 137
      Height = 17
      Caption = 'Por Clasificaci'#243'n'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_clasificacionClick
    end
    object cali: TDBLookupComboBox
      Left = 160
      Top = 16
      Width = 193
      Height = 23
      Enabled = False
      KeyField = 'id_clasificacioncompra'
      ListField = 'descripcion'
      ListSource = Dcali
      TabOrder = 1
    end
  end
  object grp_orden: TGroupBox
    Left = 8
    Top = 223
    Width = 369
    Height = 50
    Caption = 'Origen de los Datos'
    TabOrder = 3
    object rb_hist1: TRadioButton
      Left = 54
      Top = 24
      Width = 113
      Height = 17
      Caption = 'Historicos'
      Checked = True
      TabOrder = 0
      TabStop = True
    end
    object rb_Act2: TRadioButton
      Left = 198
      Top = 24
      Width = 113
      Height = 17
      Caption = 'Actuales'
      TabOrder = 1
    end
  end
  object ProgressBar1: TProgressBar
    Left = 0
    Top = 424
    Width = 848
    Height = 19
    Align = alBottom
    Step = 1
    TabOrder = 4
  end
  object GroupBox1: TGroupBox
    Left = 7
    Top = 279
    Width = 369
    Height = 58
    Caption = 'Ordenar por'
    TabOrder = 5
    object rb_orden1: TRadioButton
      Left = 24
      Top = 24
      Width = 113
      Height = 17
      Caption = 'N'#176'Boleta'
      Checked = True
      TabOrder = 0
      TabStop = True
    end
    object rb_orden2: TRadioButton
      Left = 119
      Top = 24
      Width = 113
      Height = 17
      Caption = 'Fecha Creaci'#243'n'
      TabOrder = 1
    end
    object rb_orden3: TRadioButton
      Left = 244
      Top = 24
      Width = 113
      Height = 17
      Caption = 'Proveedor'
      TabOrder = 2
    end
  end
  object GroupBox2: TGroupBox
    Left = 8
    Top = 343
    Width = 369
    Height = 79
    TabOrder = 6
    object Button1: TButton
      Left = 70
      Top = 46
      Width = 75
      Height = 25
      Caption = 'Aceptar'
      TabOrder = 0
      OnClick = Button1Click
    end
    object Button2: TButton
      Left = 198
      Top = 46
      Width = 75
      Height = 25
      Caption = 'Salir'
      TabOrder = 1
      OnClick = Button2Click
    end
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
      TabOrder = 2
    end
  end
  object QuickRep1: TQuickRep
    Left = 471
    Top = 322
    Width = 992
    Height = 1403
    Margins.Left = 4
    Margins.Top = 4
    Margins.Right = 4
    Margins.Bottom = 4
    ShowingPreview = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -21
    Font.Name = 'Arial'
    Font.Style = []
    Functions.Strings = (
      'PAGENUMBER'
      'COLUMNNUMBER'
      'REPORTTITLE')
    Functions.DATA = (
      '0'
      '0'
      #39#39)
    Options = [FirstPageHeader, LastPageFooter]
    Page.Columns = 1
    Page.Orientation = poPortrait
    Page.PaperSize = A4
    Page.Continuous = False
    Page.Values = (
      100.000000000000000000
      2970.000000000000000000
      100.000000000000000000
      2100.000000000000000000
      100.000000000000000000
      100.000000000000000000
      0.000000000000000000)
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
    PrintIfEmpty = True
    SnapToGrid = True
    Units = MM
    Zoom = 100
    PrevFormStyle = fsNormal
    PreviewInitialState = wsNormal
    PreviewWidth = 500
    PreviewHeight = 500
    PrevInitialZoom = qrZoomToFit
    PreviewDefaultSaveType = stPDF
    PreviewLeft = 0
    PreviewTop = 0
  end
  object Dpro: TDataSource
    DataSet = Qpro
    Left = 424
    Top = 96
  end
  object Qpro: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'Select id_proveedor,nombre From Proveedor Order by Nombre')
    Left = 464
    Top = 96
  end
  object Qcali: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT id_clasificacioncompra, descripcion FROM clasificacion_co' +
        'mpra;')
    Left = 464
    Top = 160
  end
  object Dcali: TDataSource
    DataSet = Qcali
    Left = 424
    Top = 160
  end
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 466
    Top = 224
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 427
    Top = 232
  end
  object QRPDFFilter1: TQRPDFFilter
    CompressionOn = False
    Fonthandling = False
    TextEncoding = AnsiEncoding
    Codepage = '1252'
    SuppressDateTime = False
    Left = 488
    Top = 345
  end
end
