object FrmRptRanchosPagados: TFrmRptRanchosPagados
  Left = 137
  Top = 46
  Caption = 'FrmRptRanchosPagados'
  ClientHeight = 613
  ClientWidth = 799
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Scaled = False
  PixelsPerInch = 96
  TextHeight = 13
  object QuickRep1: TQuickRep
    Left = 88
    Top = 28
    Width = 653
    Height = 845
    DataSet = MemQryrenchospag
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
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
    Page.PaperSize = Letter
    Page.Continuous = False
    Page.Values = (
      100.000000000000000000
      2794.000000000000000000
      100.000000000000000000
      2159.000000000000000000
      100.000000000000000000
      100.000000000000000000
      0.000000000000000000)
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
    PrintIfEmpty = True
    ReportTitle = 'Reporte Notas de Ajuste'
    SnapToGrid = True
    Units = MM
    Zoom = 80
    PrevFormStyle = fsNormal
    PreviewInitialState = wsMaximized
    PrevInitialZoom = qrZoomToFit
    PreviewDefaultSaveType = stQRP
    PreviewLeft = 0
    PreviewTop = 0
    object QRBand1: TQRBand
      Left = 30
      Top = 30
      Width = 593
      Height = 97
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        320.807291666666700000
        1961.223958333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbTitle
      object QRLabel2: TQRLabel
        Left = 336
        Top = 4
        Width = 249
        Height = 24
        Size.Values = (
          79.375000000000000000
          1111.250000000000000000
          13.229166666666670000
          823.515625000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Reporte Ranchos'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 12
      end
      object QRDBImage1: TQRDBImage
        Left = 2
        Top = 2
        Width = 84
        Height = 66
        Size.Values = (
          218.281250000000000000
          6.614583333333330000
          6.614583333333330000
          277.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        DataField = 'Logo'
        DataSet = tSSTable1
        Stretch = True
      end
      object QRDBText6: TQRDBText
        Left = 102
        Top = 4
        Width = 228
        Height = 16
        Size.Values = (
          52.916666666666670000
          337.343750000000000000
          13.229166666666670000
          754.062500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = tSSTable1
        DataField = 'Nombre'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 12
      end
      object QRDBText7: TQRDBText
        Left = 102
        Top = 23
        Width = 42
        Height = 13
        Size.Values = (
          42.994791666666670000
          337.343750000000000000
          76.067708333333330000
          138.906250000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = tSSTable1
        DataField = 'Direccion'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 9
      end
      object QRDBText8: TQRDBText
        Left = 101
        Top = 36
        Width = 39
        Height = 13
        Size.Values = (
          42.994791666666670000
          334.036458333333300000
          119.062500000000000000
          128.984375000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = tSSTable1
        DataField = 'Telefono'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 9
      end
      object QRDBText9: TQRDBText
        Left = 174
        Top = 36
        Width = 16
        Height = 13
        Size.Values = (
          42.994791666666670000
          575.468750000000000000
          119.062500000000000000
          52.916666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = tSSTable1
        DataField = 'Fax'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 9
      end
      object QRLabel14: TQRLabel
        Left = 349
        Top = 62
        Width = 239
        Height = 15
        Size.Values = (
          49.609375000000000000
          1154.244791666667000000
          205.052083333333300000
          790.442708333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Operador'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
    end
    object QRBand3: TQRBand
      Left = 30
      Top = 226
      Width = 593
      Height = 19
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        62.838541666666670000
        1961.223958333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbDetail
      object QRDBText1: TQRDBText
        Left = 3
        Top = 3
        Width = 52
        Height = 14
        Size.Values = (
          46.302083333333330000
          9.921875000000000000
          9.921875000000000000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = MemQryrenchospag
        DataField = 'FECHA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 7
      end
      object QRDBText4: TQRDBText
        Left = 56
        Top = 3
        Width = 202
        Height = 14
        Size.Values = (
          46.302083333333330000
          185.208333333333300000
          9.921875000000000000
          668.072916666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = MemQryrenchospag
        DataField = 'NOMBRECLIENTE'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 7
      end
      object QRDBText5: TQRDBText
        Left = 258
        Top = 2
        Width = 25
        Height = 14
        Size.Values = (
          46.302083333333330000
          853.281250000000000000
          6.614583333333333000
          82.682291666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = MemQryrenchospag
        DataField = 'MONTO'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0.00'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 7
      end
      object QRDBText2: TQRDBText
        Left = 277
        Top = 3
        Width = 218
        Height = 14
        Size.Values = (
          46.302083333333330000
          916.119791666666700000
          9.921875000000000000
          720.989583333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = MemQryrenchospag
        DataField = 'CENTROCOSTO2'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 7
      end
      object QRDBText3: TQRDBText
        Left = 495
        Top = 3
        Width = 35
        Height = 14
        Size.Values = (
          46.302083333333330000
          1637.109375000000000000
          9.921875000000000000
          115.755208333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = MemQryrenchospag
        DataField = 'NUMERO_FOLIO'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 7
      end
      object QRDBText10: TQRDBText
        Left = 528
        Top = 3
        Width = 67
        Height = 14
        Size.Values = (
          46.302083333333330000
          1746.250000000000000000
          9.921875000000000000
          221.588541666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = MemQryrenchospag
        DataField = 'numero'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 7
      end
    end
    object QRBand4: TQRBand
      Left = 30
      Top = 245
      Width = 593
      Height = 60
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        198.437500000000000000
        1961.223958333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRLabel16: TQRLabel
        Left = 163
        Top = 24
        Width = 26
        Height = 13
        Size.Values = (
          42.994791666666670000
          539.088541666666700000
          79.375000000000000000
          85.989583333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Total'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRExpr1: TQRExpr
        Left = 195
        Top = 24
        Width = 84
        Height = 13
        Size.Values = (
          42.994791666666670000
          644.921875000000000000
          79.375000000000000000
          277.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        ResetAfterPrint = False
        Transparent = False
        Expression = 'sum(MemQryrenchospag.MONTO)'
        Mask = '#,0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
    end
    object QRGroup1: TQRGroup
      Left = 30
      Top = 154
      Width = 593
      Height = 72
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      Frame.Style = psInsideFrame
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        238.125000000000000000
        1961.223958333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'Query1.Id_transferencia'
      FooterBand = QRBand4
      Master = QuickRep1
      ReprintOnNewPage = False
      object QRLabel12: TQRLabel
        Left = 5
        Top = 54
        Width = 28
        Height = 13
        Size.Values = (
          42.994791666666670000
          16.536458333333330000
          178.593750000000000000
          92.604166666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Fecha'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 9
      end
      object QRLabel13: TQRLabel
        Left = 58
        Top = 54
        Width = 54
        Height = 14
        Size.Values = (
          46.302083333333330000
          191.822916666666700000
          178.593750000000000000
          178.593750000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Funcionario'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 9
      end
      object QRLabel15: TQRLabel
        Left = 284
        Top = 54
        Width = 30
        Height = 14
        Size.Values = (
          46.302083333333330000
          939.270833333333300000
          178.593750000000000000
          99.218750000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Depto.'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 9
      end
      object lblfiltro1: TQRLabel
        Left = 4
        Top = 4
        Width = 477
        Height = 15
        Size.Values = (
          49.609375000000000000
          13.229166666666670000
          13.229166666666670000
          1577.578125000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Fiktro1'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel10: TQRLabel
        Left = 250
        Top = 54
        Width = 29
        Height = 14
        Size.Values = (
          46.302083333333330000
          826.822916666666700000
          178.593750000000000000
          95.911458333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Monto'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 9
      end
      object QRLabel21: TQRLabel
        Left = 495
        Top = 54
        Width = 22
        Height = 14
        Size.Values = (
          46.302083333333330000
          1637.109375000000000000
          178.593750000000000000
          72.760416666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Folio'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 9
      end
      object QRLabel4: TQRLabel
        Left = 527
        Top = 54
        Width = 56
        Height = 14
        Size.Values = (
          46.302083333333330000
          1742.942708333333000000
          178.593750000000000000
          185.208333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Nro. Factura'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 9
      end
    end
    object QRBand2: TQRBand
      Left = 30
      Top = 127
      Width = 593
      Height = 27
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        89.296875000000000000
        1961.223958333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbColumnHeader
    end
    object QRBand5: TQRBand
      Left = 30
      Top = 305
      Width = 593
      Height = 104
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        343.958333333333300000
        1961.223958333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageFooter
      object QRSysData3: TQRSysData
        Left = 93
        Top = 82
        Width = 54
        Height = 15
        Size.Values = (
          49.609375000000000000
          307.578125000000000000
          271.197916666666700000
          178.593750000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        Data = qrsDateTime
        Text = ''
        Transparent = False
        ExportAs = exptText
        FontSize = 10
      end
      object Pnumber: TQRSysData
        Left = 546
        Top = 82
        Width = 37
        Height = 14
        Size.Values = (
          46.302083333333330000
          1805.781250000000000000
          271.197916666666700000
          122.369791666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        Color = clWhite
        Data = qrsPageNumber
        Text = ''
        Transparent = False
        ExportAs = exptText
        FontSize = 10
      end
      object QRLabel1: TQRLabel
        Left = 536
        Top = 82
        Width = 26
        Height = 13
        Size.Values = (
          42.994791666666670000
          1772.708333333333000000
          271.197916666666700000
          85.989583333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Pag.:'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel3: TQRLabel
        Left = 5
        Top = 82
        Width = 81
        Height = 13
        Size.Values = (
          42.994791666666670000
          16.536458333333330000
          271.197916666666700000
          267.890625000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Fecha Impresi'#243'n:'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRSysData1: TQRSysData
        Left = 248
        Top = 82
        Width = 58
        Height = 13
        Size.Values = (
          42.994791666666670000
          820.208333333333300000
          271.197916666666700000
          191.822916666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        Data = qrsReportTitle
        Text = ''
        Transparent = False
        ExportAs = exptText
        FontSize = 10
      end
      object QRLabel27: TQRLabel
        Left = 38
        Top = 64
        Width = 118
        Height = 14
        Size.Values = (
          46.302083333333330000
          125.677083333333300000
          211.666666666666700000
          390.260416666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'JEFE ADMINISTRATIVO'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel38: TQRLabel
        Left = 23
        Top = 48
        Width = 163
        Height = 16
        Size.Values = (
          52.916666666666670000
          76.067708333333330000
          158.750000000000000000
          539.088541666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = '-----------------------------'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Tahoma'
        Font.Style = [fsBold, fsStrikeOut]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 12
      end
      object QRLabel35: TQRLabel
        Left = 433
        Top = 64
        Width = 98
        Height = 14
        Size.Values = (
          46.302083333333330000
          1432.057291666667000000
          211.666666666666700000
          324.114583333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'JEFE DE COMISION'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel36: TQRLabel
        Left = 399
        Top = 48
        Width = 163
        Height = 16
        Size.Values = (
          52.916666666666670000
          1319.609375000000000000
          158.750000000000000000
          539.088541666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = '-----------------------------'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Tahoma'
        Font.Style = [fsBold, fsStrikeOut]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 12
      end
    end
  end
  object qSS_Query1: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select *, n.nc_ndocto,n.nc_fecha,p.nombre as n_proveedor,abs(can' +
        't) as cantabs  from detmovart d, articulo a , '
      
        'conversion_unid c, unidad u, nota_credito n, proveedor p where a' +
        '.id_articulo=d.id_articulo and  '
      
        'c.id_articulo=a.id_articulo and u.id_unidad=c.id_unid_inventario' +
        ' and n.id_notacredito = 21 '
      'and n.id_proveedor = p.id_proveedor and  d.id_mov= 60')
    Left = 24
    Top = 112
  end
  object tSSTable1: TADOTable
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    TableName = 'conf_sistema'
    Left = 38
    Top = 10
    object tSSTable1ID_CONF: TAutoIncField
      FieldName = 'ID_CONF'
      ReadOnly = True
    end
    object tSSTable1RUT: TWideStringField
      FieldName = 'RUT'
      Size = 12
    end
    object tSSTable1NOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Size = 50
    end
    object tSSTable1DIRECCION: TWideStringField
      FieldName = 'DIRECCION'
      Size = 200
    end
    object tSSTable1sincronizador: TIntegerField
      FieldName = 'sincronizador'
    end
    object tSSTable1TELEFONO: TWideStringField
      FieldName = 'TELEFONO'
    end
    object tSSTable1FAX: TWideStringField
      FieldName = 'FAX'
    end
    object tSSTable1email: TWideStringField
      FieldName = 'email'
      Size = 250
    end
    object tSSTable1LOGO: TBlobField
      FieldName = 'LOGO'
    end
    object tSSTable1RUTCONTACTO: TWideStringField
      FieldName = 'RUTCONTACTO'
      Size = 12
    end
    object tSSTable1CONTACTO: TWideStringField
      FieldName = 'CONTACTO'
      Size = 50
    end
    object tSSTable1TEL_CONTACTO: TWideStringField
      FieldName = 'TEL_CONTACTO'
      Size = 15
    end
    object tSSTable1OBSERVACION: TWideStringField
      FieldName = 'OBSERVACION'
      Size = 200
    end
    object tSSTable1DIAFISCAL: TDateField
      FieldName = 'DIAFISCAL'
    end
    object tSSTable1COMISION: TFloatField
      FieldName = 'COMISION'
    end
    object tSSTable1ERROR: TWideStringField
      FieldName = 'ERROR'
      FixedChar = True
      Size = 1
    end
    object tSSTable1IMP: TFloatField
      FieldName = 'IMP'
    end
    object tSSTable1PIE1: TWideStringField
      FieldName = 'PIE1'
      Size = 50
    end
    object tSSTable1PIE2: TWideStringField
      FieldName = 'PIE2'
      Size = 50
    end
    object tSSTable1PIE3: TWideStringField
      FieldName = 'PIE3'
      Size = 50
    end
    object tSSTable1PIE4: TWideStringField
      FieldName = 'PIE4'
      Size = 50
    end
    object tSSTable1PIE5: TWideStringField
      FieldName = 'PIE5'
      Size = 50
    end
    object tSSTable1PIE6: TWideStringField
      FieldName = 'PIE6'
      Size = 50
    end
    object tSSTable1PIE7: TWideStringField
      FieldName = 'PIE7'
      Size = 50
    end
    object tSSTable1PIE8: TWideStringField
      FieldName = 'PIE8'
      Size = 50
    end
    object tSSTable1PIE9: TWideStringField
      FieldName = 'PIE9'
      Size = 200
    end
    object tSSTable1PIE10: TWideStringField
      FieldName = 'PIE10'
      Size = 200
    end
    object tSSTable1CUENTACIERRE: TIntegerField
      FieldName = 'CUENTACIERRE'
    end
    object tSSTable1BD: TIntegerField
      FieldName = 'BD'
    end
    object tSSTable1version: TIntegerField
      FieldName = 'version'
    end
    object tSSTable1codigo: TWideStringField
      FieldName = 'codigo'
      Size = 5
    end
    object tSSTable1w: TIntegerField
      FieldName = 'w'
    end
    object tSSTable1costeo: TIntegerField
      FieldName = 'costeo'
    end
    object tSSTable1arqueo: TIntegerField
      FieldName = 'arqueo'
    end
    object tSSTable1IVA: TFloatField
      FieldName = 'IVA'
    end
    object tSSTable1nservidor: TWideStringField
      FieldName = 'nservidor'
      Size = 12
    end
    object tSSTable1id_local: TIntegerField
      FieldName = 'id_local'
    end
    object tSSTable1glosa_convenio: TWideStringField
      FieldName = 'glosa_convenio'
      Size = 30
    end
    object tSSTable1pie_adicional: TWideMemoField
      FieldName = 'pie_adicional'
      BlobType = ftWideMemo
    end
    object tSSTable1FOLIO: TIntegerField
      FieldName = 'FOLIO'
    end
    object tSSTable1CIERRE_INICIADO: TIntegerField
      FieldName = 'CIERRE_INICIADO'
    end
    object tSSTable1cierre_turno: TIntegerField
      FieldName = 'cierre_turno'
    end
    object tSSTable1cierre_diario: TIntegerField
      FieldName = 'cierre_diario'
    end
    object tSSTable1PRECIERRE: TIntegerField
      FieldName = 'PRECIERRE'
    end
    object tSSTable1NOMBRE_CLIENTE: TWideStringField
      FieldName = 'NOMBRE_CLIENTE'
      Size = 50
    end
    object tSSTable1RUT_CLIENTE: TIntegerField
      FieldName = 'RUT_CLIENTE'
    end
    object tSSTable1DV_CLIENTE: TWideStringField
      FieldName = 'DV_CLIENTE'
      FixedChar = True
      Size = 1
    end
    object tSSTable1VALOR_TIPO_CAMBIO: TFloatField
      FieldName = 'VALOR_TIPO_CAMBIO'
    end
    object tSSTable1FOLIO_MONITOR: TIntegerField
      FieldName = 'FOLIO_MONITOR'
    end
    object tSSTable1COMUNA: TWideStringField
      FieldName = 'COMUNA'
      Size = 30
    end
    object tSSTable1CIUDAD: TWideStringField
      FieldName = 'CIUDAD'
      Size = 30
    end
    object tSSTable1ACTIVIDAD_ECONOMICA: TWideStringField
      FieldName = 'ACTIVIDAD_ECONOMICA'
      Size = 30
    end
    object tSSTable1ID_LOCAL_SII: TIntegerField
      FieldName = 'ID_LOCAL_SII'
    end
    object tSSTable1RUT_DOCTO_ELECTRONICO: TIntegerField
      FieldName = 'RUT_DOCTO_ELECTRONICO'
    end
    object tSSTable1DV_DOCTO_ELECTRONICO: TWideStringField
      FieldName = 'DV_DOCTO_ELECTRONICO'
      FixedChar = True
      Size = 1
    end
    object tSSTable1NOMBRE_DOCTO_ELECTRONICO: TWideStringField
      FieldName = 'NOMBRE_DOCTO_ELECTRONICO'
      Size = 200
    end
    object tSSTable1GIRO_DOCTO_ELECTRONICO: TWideStringField
      FieldName = 'GIRO_DOCTO_ELECTRONICO'
      Size = 200
    end
    object tSSTable1CARPETA_DOCTO_ELECTRONICO: TWideStringField
      FieldName = 'CARPETA_DOCTO_ELECTRONICO'
      Size = 250
    end
    object tSSTable1OFICINA_SII_DOCTO_ELECTRONICO: TWideStringField
      FieldName = 'OFICINA_SII_DOCTO_ELECTRONICO'
      Size = 60
    end
    object tSSTable1RESOLUCION_SII: TWideStringField
      FieldName = 'RESOLUCION_SII'
      Size = 60
    end
    object tSSTable1URL_CONSULTA_BOLETA: TWideStringField
      FieldName = 'URL_CONSULTA_BOLETA'
      Size = 200
    end
    object tSSTable1URL_SERVICIO_SCOTIAPESOS: TWideStringField
      FieldName = 'URL_SERVICIO_SCOTIAPESOS'
      Size = 200
    end
    object tSSTable1CASA_MATRIZ_DTE: TWideStringField
      FieldName = 'CASA_MATRIZ_DTE'
      Size = 200
    end
    object tSSTable1CALLE_CASA_MATRIZ_DTE: TWideStringField
      FieldName = 'CALLE_CASA_MATRIZ_DTE'
      Size = 200
    end
    object tSSTable1COMUNA_CASA_MATRIZ_DTE: TWideStringField
      FieldName = 'COMUNA_CASA_MATRIZ_DTE'
      Size = 200
    end
    object tSSTable1CIUDAD_CASA_MATRIZ_DTE: TWideStringField
      FieldName = 'CIUDAD_CASA_MATRIZ_DTE'
      Size = 200
    end
    object tSSTable1URL_FACTURACION_ACEPTA: TWideStringField
      FieldName = 'URL_FACTURACION_ACEPTA'
      Size = 200
    end
    object tSSTable1URL_ECOMMERCE: TWideStringField
      FieldName = 'URL_ECOMMERCE'
      Size = 200
    end
    object tSSTable1URL_SERVIDOR_IMPRESION: TWideStringField
      FieldName = 'URL_SERVIDOR_IMPRESION'
      Size = 50
    end
    object tSSTable1PUERTO_SERVIDOR_IMPRESION: TWideStringField
      FieldName = 'PUERTO_SERVIDOR_IMPRESION'
      Size = 10
    end
    object tSSTable1URL_SERVIDOR_SUBE_CLOUD: TWideStringField
      FieldName = 'URL_SERVIDOR_SUBE_CLOUD'
      Size = 50
    end
    object tSSTable1tiempo_alert_1: TIntegerField
      FieldName = 'tiempo_alert_1'
    end
    object tSSTable1tiempo_alert_2: TIntegerField
      FieldName = 'tiempo_alert_2'
    end
    object tSSTable1tiempo_alert_3: TIntegerField
      FieldName = 'tiempo_alert_3'
    end
    object tSSTable1SUBE_COSTOS_STOCK: TIntegerField
      FieldName = 'SUBE_COSTOS_STOCK'
    end
    object tSSTable1COMUNA_LOCAL: TWideStringField
      FieldName = 'COMUNA_LOCAL'
      Size = 200
    end
    object tSSTable1CIUDAD_LOCAL: TWideStringField
      FieldName = 'CIUDAD_LOCAL'
      Size = 200
    end
    object tSSTable1CODIGO_VERSION: TWideStringField
      FieldName = 'CODIGO_VERSION'
      Size = 10
    end
    object tSSTable1ruta_transformacion: TWideStringField
      FieldName = 'ruta_transformacion'
      Size = 250
    end
    object tSSTable1VERSION_MINIMA_TABLET: TWideStringField
      FieldName = 'VERSION_MINIMA_TABLET'
      Size = 50
    end
    object tSSTable1VERSION_ACTUAL_TABLET: TWideStringField
      FieldName = 'VERSION_ACTUAL_TABLET'
      Size = 50
    end
    object tSSTable1ESTADO_CLIENTE_PAGO: TIntegerField
      FieldName = 'ESTADO_CLIENTE_PAGO'
    end
    object tSSTable1FBH_ID: TIntegerField
      FieldName = 'FBH_ID'
    end
    object tSSTable1id_cloud: TWideStringField
      FieldName = 'id_cloud'
      Size = 700
    end
    object tSSTable1v_servicios_bajada: TWideStringField
      FieldName = 'v_servicios_bajada'
    end
    object tSSTable1v_servicios_subida: TWideStringField
      FieldName = 'v_servicios_subida'
    end
    object tSSTable1url_onepay: TWideStringField
      FieldName = 'url_onepay'
      Size = 250
    end
    object tSSTable1URL_SERVIDOR_BAJA_CLOUD: TWideStringField
      FieldName = 'URL_SERVIDOR_BAJA_CLOUD'
      Size = 150
    end
    object tSSTable1estado_sincronizacion: TIntegerField
      FieldName = 'estado_sincronizacion'
    end
    object tSSTable1ultima_sincronizacion: TDateTimeField
      FieldName = 'ultima_sincronizacion'
    end
    object tSSTable1CONEX_CLOUD: TIntegerField
      FieldName = 'CONEX_CLOUD'
    end
    object tSSTable1URL_SERVIDOR_WS: TWideStringField
      FieldName = 'URL_SERVIDOR_WS'
      Size = 200
    end
    object tSSTable1CIERREDIAFISCAL: TDateField
      FieldName = 'CIERREDIAFISCAL'
    end
    object tSSTable1KEY_AUTORIZACION_TBK: TWideStringField
      FieldName = 'KEY_AUTORIZACION_TBK'
      Size = 500
    end
    object tSSTable1URL_POS_TBK: TWideStringField
      FieldName = 'URL_POS_TBK'
      Size = 200
    end
    object tSSTable1CAMPO_DOCUMENTO_MAQUIPAN: TWideStringField
      FieldName = 'CAMPO_DOCUMENTO_MAQUIPAN'
      Size = 30
    end
    object tSSTable1CAMPO_DOCUMENTO_TRANSBANK: TWideStringField
      FieldName = 'CAMPO_DOCUMENTO_TRANSBANK'
      Size = 30
    end
    object tSSTable1SUBIDA_CLOUD: TIntegerField
      FieldName = 'SUBIDA_CLOUD'
    end
    object tSSTable1ZONA_HORARIA: TWideStringField
      FieldName = 'ZONA_HORARIA'
      Size = 40
    end
    object tSSTable1URL_TIMEZONE_API: TWideStringField
      FieldName = 'URL_TIMEZONE_API'
      Size = 200
    end
    object tSSTable1DIFERENCIA_MIN_WAR: TIntegerField
      FieldName = 'DIFERENCIA_MIN_WAR'
    end
    object tSSTable1DIFERENCIA_MIN_APK: TIntegerField
      FieldName = 'DIFERENCIA_MIN_APK'
    end
    object tSSTable1URL_CENTRAL: TWideStringField
      FieldName = 'URL_CENTRAL'
      Size = 60
    end
    object tSSTable1URL_SERVICIO_IMPRESION: TWideStringField
      FieldName = 'URL_SERVICIO_IMPRESION'
      Size = 200
    end
    object tSSTable1URL_API_FUNCIONARIOS_PDV: TStringField
      FieldName = 'URL_API_FUNCIONARIOS_PDV'
      Size = 200
    end
    object tSSTable1ID_COMISION: TStringField
      FieldName = 'ID_COMISION'
      Size = 100
    end
    object tSSTable1API_KEY_FUNCIONARIOS: TStringField
      FieldName = 'API_KEY_FUNCIONARIOS'
      Size = 200
    end
  end
  object qss_QueryDet: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT '
      '  dbo.clientes.NOMBRE,'
      '  dbo.credito_cliente.ID_CREDITO,'
      '  dbo.credito_cliente.ID_CLIENTE,'
      '  dbo.credito_cliente.FECHA,'
      '  dbo.credito_cliente.FACTURADO,'
      '  dbo.credito_cliente.ID_MESA,'
      '  dbo.credito_cliente.ID_DOCTO,'
      '(CASE WHEN dbo.credito_cliente.PAGADO=0 THEN '#39'NO'#39
      '   else '#39'SI'#39' END) as PAGADO,'
      '  dbo.credito_cliente.MONTO,'
      '  dbo.credito_cliente.ID_CENTROCOSTO,'
      '  dbo.credito_cliente.ID_CONVENIO,'
      '  dbo.credito_cliente.numero,'
      '  dbo.credito_cliente.RANCHO,'
      'dbo.centro_costo.NOMBRE AS CENTROCOSTO,'
      '  dbo.convenio.NOMBRE AS NOMBRECONVENIO,'
      'dbo.convenio.DESCRIPCION AS DESCRIPCONVE,'
      'dbo.ranchos_no_consumidos.id_cliente as clientenocomsu,'
      
        '(CASE WHEN dbo.ranchos_no_consumidos.id_cliente>0 THEN dbo.centr' +
        'o_costo.NOMBRE+'#39' (No Consumido)'#39
      '   else dbo.centro_costo.NOMBRE  END) as CENTROCOSTO2,'
      
        '(CASE WHEN dbo.ranchos_no_consumidos.id_cliente>0 THEN dbo.clien' +
        'tes.NOMBRE+'#39' (No Consumido)'#39
      '   else dbo.clientes.NOMBRE  END) as NOMBRECLIENTE,'
      'dbo.mesa.NUMERO_FOLIO'
      'FROM'
      '  dbo.credito_cliente'
      
        '  LEFT OUTER JOIN dbo.clientes ON (dbo.credito_cliente.ID_CLIENT' +
        'E = dbo.clientes.id_cliente)'
      
        'LEFT OUTER JOIN dbo.ranchos_no_consumidos ON (dbo.credito_client' +
        'e.ID_CLIENTE = dbo.ranchos_no_consumidos.id_cliente)  LEFT OUTER' +
        ' JOIN dbo.centro_costo ON (dbo.credito_cliente.ID_CENTROCOSTO = ' +
        'dbo.centro_costo.ID_CENTROCOSTO)'
      
        '  LEFT OUTER JOIN dbo.convenio ON (dbo.credito_cliente.ID_CONVEN' +
        'IO = dbo.convenio.id_convenio)'
      
        'LEFT OUTER JOIN dbo.mesa ON (dbo.credito_cliente.ID_MESA = dbo.m' +
        'esa.ID_MESA)'
      '')
    Left = 24
    Top = 176
    object qss_QueryDetNOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Size = 250
    end
    object qss_QueryDetID_CREDITO: TAutoIncField
      FieldName = 'ID_CREDITO'
      ReadOnly = True
    end
    object qss_QueryDetID_CLIENTE: TIntegerField
      FieldName = 'ID_CLIENTE'
    end
    object qss_QueryDetFECHA: TDateField
      FieldName = 'FECHA'
    end
    object qss_QueryDetFACTURADO: TFloatField
      FieldName = 'FACTURADO'
    end
    object qss_QueryDetID_MESA: TIntegerField
      FieldName = 'ID_MESA'
    end
    object qss_QueryDetID_DOCTO: TIntegerField
      FieldName = 'ID_DOCTO'
    end
    object qss_QueryDetPAGADO: TStringField
      FieldName = 'PAGADO'
      ReadOnly = True
      Size = 2
    end
    object qss_QueryDetMONTO: TFloatField
      FieldName = 'MONTO'
    end
    object qss_QueryDetID_CENTROCOSTO: TIntegerField
      FieldName = 'ID_CENTROCOSTO'
    end
    object qss_QueryDetID_CONVENIO: TIntegerField
      FieldName = 'ID_CONVENIO'
    end
    object qss_QueryDetnumero: TFMTBCDField
      FieldName = 'numero'
      Precision = 30
      Size = 0
    end
    object qss_QueryDetRANCHO: TIntegerField
      FieldName = 'RANCHO'
    end
    object qss_QueryDetCENTROCOSTO: TWideStringField
      FieldName = 'CENTROCOSTO'
      Size = 50
    end
    object qss_QueryDetNOMBRECONVENIO: TWideStringField
      FieldName = 'NOMBRECONVENIO'
      Size = 250
    end
    object qss_QueryDetDESCRIPCONVE: TWideStringField
      FieldName = 'DESCRIPCONVE'
      Size = 250
    end
    object qss_QueryDetNUMERO_FOLIO: TIntegerField
      FieldName = 'NUMERO_FOLIO'
    end
    object qss_QueryDetclientenocomsu: TIntegerField
      FieldName = 'clientenocomsu'
    end
    object qss_QueryDetCENTROCOSTO2: TWideStringField
      FieldName = 'CENTROCOSTO2'
      ReadOnly = True
      Size = 265
    end
    object qss_QueryDetNOMBRECLIENTE: TWideStringField
      FieldName = 'NOMBRECLIENTE'
      ReadOnly = True
      Size = 265
    end
  end
  object MemQryrenchospag: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    AutoCommitUpdates = False
    Left = 40
    Top = 241
    object MemQryrenchospagNOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Size = 250
    end
    object MemQryrenchospagID_CREDITO: TAutoIncField
      FieldName = 'ID_CREDITO'
    end
    object MemQryrenchospagID_CLIENTE: TIntegerField
      FieldName = 'ID_CLIENTE'
    end
    object MemQryrenchospagFECHA: TDateField
      FieldName = 'FECHA'
    end
    object MemQryrenchospagFACTURADO: TFloatField
      FieldName = 'FACTURADO'
    end
    object MemQryrenchospagID_MESA: TIntegerField
      FieldName = 'ID_MESA'
    end
    object MemQryrenchospagID_DOCTO: TIntegerField
      FieldName = 'ID_DOCTO'
    end
    object MemQryrenchospagMONTO: TFloatField
      FieldName = 'MONTO'
    end
    object MemQryrenchospagID_CENTROCOSTO: TIntegerField
      FieldName = 'ID_CENTROCOSTO'
    end
    object MemQryrenchospagID_CONVENIO: TIntegerField
      FieldName = 'ID_CONVENIO'
    end
    object MemQryrenchospagRANCHO: TIntegerField
      FieldName = 'RANCHO'
    end
    object MemQryrenchospagCENTROCOSTO: TWideStringField
      FieldName = 'CENTROCOSTO'
      Size = 50
    end
    object MemQryrenchospagNOMBRECONVENIO: TWideStringField
      FieldName = 'NOMBRECONVENIO'
      Size = 250
    end
    object MemQryrenchospagDESCRIPCONVE: TWideStringField
      FieldName = 'DESCRIPCONVE'
      Size = 250
    end
    object MemQryrenchospagNUMERO_FOLIO: TIntegerField
      FieldName = 'NUMERO_FOLIO'
    end
    object MemQryrenchospagPAGADO: TStringField
      FieldName = 'PAGADO'
      Size = 2
    end
    object MemQryrenchospagnumero: TFMTBCDField
      FieldName = 'numero'
      Precision = 30
      Size = 0
    end
    object MemQryrenchospagclientenocomsu: TIntegerField
      FieldName = 'clientenocomsu'
    end
    object MemQryrenchospagCENTROCOSTO2: TWideStringField
      FieldName = 'CENTROCOSTO2'
      Size = 265
    end
    object MemQryrenchospagNOMBRECLIENTE: TWideStringField
      FieldName = 'NOMBRECLIENTE'
      Size = 265
    end
    object MemQryrenchospagID: TIntegerField
      FieldName = 'ID'
      KeyFields = 'ID'
      Required = True
    end
  end
end
