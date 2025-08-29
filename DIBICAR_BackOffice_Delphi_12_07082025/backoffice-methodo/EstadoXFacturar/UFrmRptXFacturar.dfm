object FrmRptXFacturar: TFrmRptXFacturar
  Left = 0
  Top = 0
  Caption = 'Reporte tipo pago Por Facturar'
  ClientHeight = 685
  ClientWidth = 1085
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Scaled = False
  PixelsPerInch = 96
  TextHeight = 13
  object QuickRep1: TQuickRep
    Left = 16
    Top = 8
    Width = 979
    Height = 1267
    DataSet = qSS_Query1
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
    Zoom = 120
    PrevFormStyle = fsNormal
    PreviewInitialState = wsMaximized
    PrevInitialZoom = qrZoomToFit
    PreviewDefaultSaveType = stQRP
    PreviewLeft = 0
    PreviewTop = 0
    object QRBand1: TQRBand
      Left = 45
      Top = 45
      Width = 888
      Height = 145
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
        319.704861111111100000
        1957.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbTitle
      object QRLabel2: TQRLabel
        Left = 504
        Top = 6
        Width = 374
        Height = 36
        Size.Values = (
          79.375000000000000000
          1111.250000000000000000
          13.229166666666670000
          824.618055555555600000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Reporte Por Facturar'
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
        Left = 3
        Top = 3
        Width = 126
        Height = 99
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
        Left = 153
        Top = 6
        Width = 342
        Height = 24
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
        Left = 154
        Top = 35
        Width = 64
        Height = 19
        Size.Values = (
          41.892361111111110000
          339.548611111111100000
          77.170138888888890000
          141.111111111111100000)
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
        Left = 151
        Top = 54
        Width = 59
        Height = 19
        Size.Values = (
          41.892361111111110000
          332.934027777777800000
          119.062500000000000000
          130.086805555555600000)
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
        Left = 262
        Top = 54
        Width = 24
        Height = 19
        Size.Values = (
          41.892361111111110000
          577.673611111111100000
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
        Left = 524
        Top = 93
        Width = 358
        Height = 22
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
      Left = 45
      Top = 273
      Width = 888
      Height = 23
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        50.711805555555560000
        1957.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbDetail
      object QRDBText1: TQRDBText
        Left = 4
        Top = 1
        Width = 78
        Height = 20
        Size.Values = (
          44.097222222222220000
          8.819444444444444000
          2.204861111111111000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = qSS_Query1
        DataField = 'fecha'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        Mask = 'dd-mm-yyyy'
        ParentFont = False
        Transparent = False
        WordWrap = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 9
      end
      object QRDBText4: TQRDBText
        Left = 94
        Top = 1
        Width = 325
        Height = 20
        Size.Values = (
          44.097222222222220000
          207.256944444444400000
          2.204861111111111000
          716.579861111111100000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = qSS_Query1
        DataField = 'NOMBRE'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 9
      end
      object QRDBText5: TQRDBText
        Left = 448
        Top = 1
        Width = 89
        Height = 20
        Size.Values = (
          44.097222222222220000
          987.777777777777800000
          2.204861111111111000
          196.232638888888900000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = qSS_Query1
        DataField = 'monto'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0.00'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 9
      end
      object QRDBText3: TQRDBText
        Left = 576
        Top = 1
        Width = 95
        Height = 20
        Size.Values = (
          44.097222222222220000
          1270.000000000000000000
          2.204861111111111000
          209.461805555555600000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = qSS_Query1
        DataField = 'NUMERO_FOLIO'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 9
      end
      object QRDBText10: TQRDBText
        Left = 684
        Top = 0
        Width = 113
        Height = 20
        Size.Values = (
          44.097222222222220000
          1508.125000000000000000
          0.000000000000000000
          249.149305555555600000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = qSS_Query1
        DataField = 'numero'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 9
      end
      object QRDBText2: TQRDBText
        Left = 803
        Top = 1
        Width = 78
        Height = 20
        Size.Values = (
          44.097222222222220000
          1770.503472222222000000
          2.204861111111111000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = qSS_Query1
        DataField = 'facturado'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 9
      end
    end
    object QRBand4: TQRBand
      Left = 45
      Top = 296
      Width = 888
      Height = 90
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        198.437500000000000000
        1957.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRLabel16: TQRLabel
        Left = 365
        Top = 36
        Width = 40
        Height = 20
        Size.Values = (
          44.097222222222220000
          804.774305555555600000
          79.375000000000000000
          88.194444444444440000)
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
        Left = 411
        Top = 36
        Width = 126
        Height = 20
        Size.Values = (
          44.097222222222220000
          906.197916666666700000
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
        Expression = 'SUM(qSS_Query1.monto)'
        Mask = '#,0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
    end
    object QRGroup1: TQRGroup
      Left = 45
      Top = 231
      Width = 888
      Height = 42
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
        92.604166666666670000
        1957.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      FooterBand = QRBand4
      Master = QuickRep1
      ReprintOnNewPage = False
      object QRLabel12: TQRLabel
        Left = 4
        Top = 18
        Width = 78
        Height = 19
        Size.Values = (
          41.892361111111110000
          8.819444444444444000
          39.687500000000000000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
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
        Left = 94
        Top = 18
        Width = 325
        Height = 20
        Size.Values = (
          44.097222222222220000
          207.256944444444400000
          39.687500000000000000
          716.579861111111100000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Cliente externo'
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
      object QRLabel10: TQRLabel
        Left = 448
        Top = 16
        Width = 89
        Height = 20
        Size.Values = (
          44.097222222222220000
          987.777777777777800000
          35.277777777777780000
          196.232638888888900000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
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
        Left = 576
        Top = 17
        Width = 95
        Height = 20
        Size.Values = (
          44.097222222222220000
          1270.000000000000000000
          37.482638888888890000
          209.461805555555600000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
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
        Left = 684
        Top = 16
        Width = 113
        Height = 20
        Size.Values = (
          44.097222222222220000
          1508.125000000000000000
          35.277777777777780000
          249.149305555555600000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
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
      object QRLabel5: TQRLabel
        Left = 803
        Top = 16
        Width = 78
        Height = 20
        Size.Values = (
          44.097222222222220000
          1770.503472222222000000
          35.277777777777780000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Facturado'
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
      Left = 45
      Top = 190
      Width = 888
      Height = 41
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        90.399305555555560000
        1957.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbColumnHeader
    end
    object QRBand5: TQRBand
      Left = 45
      Top = 386
      Width = 888
      Height = 156
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        343.958333333333300000
        1957.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageFooter
      object QRSysData3: TQRSysData
        Left = 126
        Top = 130
        Width = 79
        Height = 23
        Size.Values = (
          50.711805555555560000
          277.812500000000000000
          286.631944444444400000
          174.184027777777800000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        Data = qrsDateTime
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Text = ''
        Transparent = False
        ExportAs = exptText
        FontSize = 9
      end
      object Pnumber: TQRSysData
        Left = 819
        Top = 130
        Width = 54
        Height = 20
        Size.Values = (
          44.097222222222220000
          1805.781250000000000000
          286.631944444444400000
          119.062500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        Color = clWhite
        Data = qrsPageNumber
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Text = ''
        Transparent = False
        ExportAs = exptText
        FontSize = 9
      end
      object QRLabel1: TQRLabel
        Left = 804
        Top = 130
        Width = 35
        Height = 20
        Size.Values = (
          44.097222222222220000
          1772.708333333333000000
          286.631944444444400000
          77.170138888888890000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Pag.:'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 9
      end
      object QRLabel3: TQRLabel
        Left = 4
        Top = 130
        Width = 116
        Height = 20
        Size.Values = (
          44.097222222222220000
          8.819444444444444000
          286.631944444444400000
          255.763888888888900000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Fecha Impresi'#243'n:'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 9
      end
      object QRLabel27: TQRLabel
        Left = 58
        Top = 96
        Width = 178
        Height = 20
        Size.Values = (
          44.097222222222220000
          127.881944444444400000
          211.666666666666700000
          392.465277777777800000)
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
        Left = 35
        Top = 72
        Width = 245
        Height = 24
        Size.Values = (
          52.916666666666670000
          77.170138888888890000
          158.750000000000000000
          540.190972222222200000)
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
        Left = 649
        Top = 96
        Width = 148
        Height = 20
        Size.Values = (
          44.097222222222220000
          1430.954861111111000000
          211.666666666666700000
          326.319444444444400000)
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
        Left = 599
        Top = 72
        Width = 245
        Height = 24
        Size.Values = (
          52.916666666666670000
          1320.711805555556000000
          158.750000000000000000
          540.190972222222200000)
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
  object qSS_Query1: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select cc.id_credito, cc.id_cliente, cc.fecha, cc.id_mesa, cc.mo' +
        'nto, c.NOMBRE, m.NUMERO_FOLIO, IIF(cc.facturado=1, '#39'SI'#39','#39'NO'#39') AS' +
        ' facturado,'
      'f.TIPO_PAGO, m.RUT_PATROCINADO, fu.NOMBRE as [NombrePatrocinado]'
      
        'from credito_cliente cc inner join clientes c on cc.ID_CLIENTE=c' +
        '.id_cliente'
      'inner join fpago_mesa f on cc.ID_MESA=f.ID_MESA'
      'inner join mesa m on cc.ID_MESA=m.ID_MESA'
      'left join funcionario fu on m.RUT_PATROCINADO=fu.RUT'
      'where f.ID_TIPOPAGO=5008 and (cc.FACTURADO=0 or cc.FACTURADO=1)'
      'and cc.fecha>='#39'2022-06-01'#39' and cc.FECHA<='#39'2022-06-30'#39
      '')
    Left = 24
    Top = 112
  end
end
