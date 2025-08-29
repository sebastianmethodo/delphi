object frmVentas: TfrmVentas
  Left = 179
  Top = 152
  Caption = 'Ventas y Servicios'
  ClientHeight = 686
  ClientWidth = 943
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Scaled = False
  WindowState = wsMaximized
  TextHeight = 13
  object rptVentas: TQuickRep
    Left = 8
    Top = 0
    Width = 816
    Height = 1056
    ShowingPreview = False
    DataSet = ADOQuery1
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Arial'
    Font.Style = []
    Functions.Strings = (
      'PAGENUMBER'
      'COLUMNNUMBER'
      'REPORTTITLE'
      'QRLOOPBAND1')
    Functions.DATA = (
      '0'
      '0'
      #39#39
      '0')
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
    ReportTitle = 'Libro de Ventas'
    SnapToGrid = True
    Units = MM
    Zoom = 100
    PrevFormStyle = fsNormal
    PreviewInitialState = wsMaximized
    PreviewWidth = 500
    PreviewHeight = 500
    PrevInitialZoom = qrZoomToFit
    PreviewDefaultSaveType = stQRP
    PreviewLeft = 0
    PreviewTop = 0
    PreviewController = QRPreviewController1
    object QRBand2: TQRBand
      Left = 38
      Top = 38
      Width = 740
      Height = 163
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        431.270833333333300000
        1957.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageHeader
      object QRLabel5: TQRLabel
        Left = 469
        Top = 136
        Width = 22
        Height = 18
        Size.Values = (
          47.625000000000000000
          1240.895833333333000000
          359.833333333333300000
          58.208333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'RUT'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel6: TQRLabel
        Left = 574
        Top = 137
        Width = 29
        Height = 18
        Size.Values = (
          47.625000000000000000
          1518.708333333333000000
          362.479166666666700000
          76.729166666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'NETO'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel7: TQRLabel
        Left = 635
        Top = 137
        Width = 29
        Height = 18
        Size.Values = (
          47.625000000000000000
          1680.104166666667000000
          362.479166666666700000
          76.729166666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'I.V.A.'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel8: TQRLabel
        Left = 694
        Top = 137
        Width = 38
        Height = 18
        Size.Values = (
          47.625000000000000000
          1836.208333333333000000
          362.479166666666700000
          100.541666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'TOTAL'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRShape3: TQRShape
        Left = 8
        Top = 153
        Width = 729
        Height = 9
        Size.Values = (
          23.812500000000000000
          21.166666666666700000
          404.812500000000000000
          1928.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel2: TQRLabel
        Left = 0
        Top = 137
        Width = 36
        Height = 18
        Size.Values = (
          47.625000000000000000
          0.000000000000000000
          362.479166666666700000
          95.250000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'FECHA'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel3: TQRLabel
        Left = 70
        Top = 137
        Width = 105
        Height = 18
        Size.Values = (
          47.625000000000000000
          185.208333333333300000
          362.479166666666700000
          277.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'DOCUMENTO'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel4: TQRLabel
        Left = 325
        Top = 137
        Width = 45
        Height = 18
        Size.Values = (
          47.625000000000000000
          859.895833333333300000
          362.479166666666700000
          119.062500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'CLIENTE'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel1: TQRLabel
        Left = 273
        Top = 96
        Width = 208
        Height = 18
        Size.Values = (
          47.625000000000000000
          722.312500000000000000
          254.000000000000000000
          550.333333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'V E N T A S   Y   S E R V I C I O S'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold, fsUnderline]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRDBImage1: TQRDBImage
        Left = 8
        Top = 2
        Width = 105
        Height = 83
        Size.Values = (
          219.604166666667000000
          21.166666666666700000
          5.291666666666670000
          277.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        DataField = 'Logo'
        DataSet = ADOTable1
        Stretch = True
      end
      object QRDBText13: TQRDBText
        Left = 128
        Top = 16
        Width = 62
        Height = 20
        Size.Values = (
          52.916666666666670000
          338.666666666666700000
          42.333333333333330000
          164.041666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = ADOTable1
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
        VerticalAlignment = tlTop
        FontSize = 12
      end
      object QRDBText14: TQRDBText
        Left = 128
        Top = 40
        Width = 53
        Height = 16
        Size.Values = (
          42.333333333333330000
          338.666666666666700000
          105.833333333333300000
          140.229166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = ADOTable1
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
        VerticalAlignment = tlTop
        FontSize = 9
      end
      object QRDBText15: TQRDBText
        Left = 126
        Top = 56
        Width = 49
        Height = 16
        Size.Values = (
          42.333333333333330000
          333.375000000000000000
          148.166666666666700000
          129.645833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = ADOTable1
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
        VerticalAlignment = tlTop
        FontSize = 9
      end
      object QRDBText16: TQRDBText
        Left = 217
        Top = 56
        Width = 20
        Height = 16
        Size.Values = (
          42.333333333333330000
          574.145833333333300000
          148.166666666666700000
          52.916666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = ADOTable1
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
        VerticalAlignment = tlTop
        FontSize = 9
      end
    end
    object QRBand4: TQRBand
      Left = 38
      Top = 439
      Width = 740
      Height = 40
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        105.833333333333300000
        1957.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageFooter
      object QRSysData4: TQRSysData
        Left = 660
        Top = 8
        Width = 74
        Height = 18
        Size.Values = (
          47.625000000000000000
          1746.250000000000000000
          21.166666666666670000
          195.791666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        Color = clWhite
        Data = qrsPageNumber
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Text = 'P'#225'gina '
        Transparent = False
        ExportAs = exptText
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object QRBand1: TQRBand
      Left = 38
      Top = 221
      Width = 740
      Height = 152
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        402.166666666666700000
        1957.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbSummary
      object QRLabel10: TQRLabel
        Left = 344
        Top = 40
        Width = 72
        Height = 17
        Size.Values = (
          44.979166666666670000
          910.166666666666700000
          105.833333333333300000
          190.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'T O T A L E S '
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold, fsUnderline]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRSumaTotal: TQRExpr
        Left = 368
        Top = 112
        Width = 73
        Height = 17
        Size.Values = (
          44.979166666666700000
          973.666666666667000000
          296.333333333333000000
          193.145833333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(ADOQuery1.TOT)'
        Mask = '$ ##,##'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRSumaIVA: TQRExpr
        Left = 366
        Top = 88
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          968.375000000000000000
          232.833333333333000000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(ADOQuery1.IV)'
        Mask = '$ ##,##'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRSumaNeto: TQRExpr
        Left = 366
        Top = 64
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666700000
          968.375000000000000000
          169.333333333333000000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(ADOQuery1.NETO)'
        Mask = '$ ##,##'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel11: TQRLabel
        Left = 312
        Top = 64
        Width = 41
        Height = 17
        Size.Values = (
          44.979166666666670000
          825.500000000000000000
          169.333333333333300000
          108.479166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'NETO   :'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel12: TQRLabel
        Left = 312
        Top = 88
        Width = 41
        Height = 17
        Size.Values = (
          44.979166666666670000
          825.500000000000000000
          232.833333333333300000
          108.479166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'I.V.A.   :'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel13: TQRLabel
        Left = 312
        Top = 112
        Width = 41
        Height = 17
        Size.Values = (
          44.979166666666670000
          825.500000000000000000
          296.333333333333300000
          108.479166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'TOTAL:'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRShape1: TQRShape
        Left = 8
        Top = 24
        Width = 737
        Height = 9
        Size.Values = (
          23.812500000000000000
          21.166666666666700000
          63.500000000000000000
          1949.979166666670000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRShape4: TQRShape
        Left = 8
        Top = 136
        Width = 737
        Height = 9
        Size.Values = (
          23.812500000000000000
          21.166666666666700000
          359.833333333333000000
          1949.979166666670000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
    end
    object QRBand3: TQRBand
      Left = 38
      Top = 201
      Width = 740
      Height = 20
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        52.916666666666670000
        1957.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbDetail
      object QRDBText1: TQRDBText
        Left = 0
        Top = 0
        Width = 66
        Height = 18
        Size.Values = (
          47.625000000000000000
          0.000000000000000000
          0.000000000000000000
          174.625000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'FECHA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText2: TQRDBText
        Left = 70
        Top = 0
        Width = 130
        Height = 18
        Size.Values = (
          47.625000000000000000
          185.208333333333300000
          0.000000000000000000
          343.958333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'NOMBREDOC'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText3: TQRDBText
        Left = 325
        Top = 0
        Width = 142
        Height = 18
        Size.Values = (
          47.625000000000000000
          859.895833333333300000
          0.000000000000000000
          375.708333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'NOMBRE'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText5: TQRDBText
        Left = 542
        Top = 0
        Width = 60
        Height = 18
        Size.Values = (
          47.625000000000000000
          1434.041666666667000000
          0.000000000000000000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'neto'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '##,##'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText6: TQRDBText
        Left = 608
        Top = 0
        Width = 60
        Height = 18
        Size.Values = (
          47.625000000000000000
          1608.666666666667000000
          0.000000000000000000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'iv'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '##,##'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText7: TQRDBText
        Left = 672
        Top = 0
        Width = 60
        Height = 18
        Size.Values = (
          47.625000000000000000
          1778.000000000000000000
          0.000000000000000000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'tot'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '##,##'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText4: TQRDBText
        Left = 203
        Top = 0
        Width = 55
        Height = 18
        Size.Values = (
          47.625000000000000000
          537.104166666666700000
          0.000000000000000000
          145.520833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'NDOCTO'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText8: TQRDBText
        Left = 267
        Top = 0
        Width = 55
        Height = 18
        Size.Values = (
          47.625000000000000000
          706.437500000000000000
          0.000000000000000000
          145.520833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'fin'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRShape2: TQRShape
        Left = 259
        Top = 4
        Width = 8
        Height = 11
        Size.Values = (
          29.104166666666670000
          685.270833333333300000
          10.583333333333330000
          21.166666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRDBText9: TQRDBText
        Left = 469
        Top = 0
        Width = 52
        Height = 18
        Size.Values = (
          47.625000000000000000
          1240.895833333333000000
          0.000000000000000000
          137.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'rut'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText10: TQRDBText
        Left = 527
        Top = 0
        Width = 9
        Height = 18
        Size.Values = (
          47.625000000000000000
          1394.354166666667000000
          0.000000000000000000
          23.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'digito'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object ChildBand1: TQRChildBand
      Left = 38
      Top = 373
      Width = 740
      Height = 66
      AlignToBottom = True
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        174.625000000000000000
        1957.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      ParentBand = QRBand1
      PrintOrder = cboAfterParent
      object QRLabel34: TQRLabel
        Left = 540
        Top = 33
        Width = 148
        Height = 17
        Size.Values = (
          44.979166666666670000
          1428.750000000000000000
          87.312500000000000000
          391.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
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
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel37: TQRLabel
        Left = 502
        Top = 17
        Width = 225
        Height = 20
        Size.Values = (
          52.916666666666670000
          1328.208333333333000000
          44.979166666666670000
          595.312500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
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
        VerticalAlignment = tlTop
        FontSize = 12
      end
      object QRLabel35: TQRLabel
        Left = 306
        Top = 33
        Width = 123
        Height = 17
        Size.Values = (
          44.979166666666670000
          809.625000000000000000
          87.312500000000000000
          325.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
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
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel36: TQRLabel
        Left = 254
        Top = 17
        Width = 225
        Height = 20
        Size.Values = (
          52.916666666666670000
          672.041666666666700000
          44.979166666666670000
          595.312500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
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
        VerticalAlignment = tlTop
        FontSize = 12
      end
      object QRLabel27: TQRLabel
        Left = 35
        Top = 33
        Width = 163
        Height = 17
        Size.Values = (
          44.979166666666670000
          92.604166666666670000
          87.312500000000000000
          431.270833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'ENCARGADO DE BODEGA'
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
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel38: TQRLabel
        Left = 6
        Top = 17
        Width = 225
        Height = 20
        Size.Values = (
          52.916666666666670000
          15.875000000000000000
          44.979166666666670000
          595.312500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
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
        VerticalAlignment = tlTop
        FontSize = 12
      end
    end
  end
  object ADOTable1: TADOTable
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    TableName = 'conf_sistema'
    Left = 120
    Top = 8
    object ADOTable1ID_CONF: TAutoIncField
      FieldName = 'ID_CONF'
      ReadOnly = True
    end
    object ADOTable1RUT: TWideStringField
      FieldName = 'RUT'
      Size = 12
    end
    object ADOTable1NOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Size = 50
    end
    object ADOTable1DIRECCION: TWideStringField
      FieldName = 'DIRECCION'
      Size = 200
    end
    object ADOTable1TELEFONO: TWideStringField
      FieldName = 'TELEFONO'
    end
    object ADOTable1FAX: TWideStringField
      FieldName = 'FAX'
    end
    object ADOTable1email: TWideStringField
      FieldName = 'email'
      Size = 250
    end
    object ADOTable1LOGO: TBlobField
      FieldName = 'LOGO'
    end
    object ADOTable1RUTCONTACTO: TWideStringField
      FieldName = 'RUTCONTACTO'
      Size = 12
    end
    object ADOTable1CONTACTO: TWideStringField
      FieldName = 'CONTACTO'
      Size = 50
    end
    object ADOTable1TEL_CONTACTO: TWideStringField
      FieldName = 'TEL_CONTACTO'
      Size = 15
    end
    object ADOTable1OBSERVACION: TWideStringField
      FieldName = 'OBSERVACION'
      Size = 200
    end
    object ADOTable1DIAFISCAL: TDateField
      FieldName = 'DIAFISCAL'
    end
  end
  object ADOQuery1: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT boletas.DFECHA as FECHA, boletas.TIPO_DOCUMENTO as NOMBRE' +
        'DOC, CAST(boletas.NBOLEINI AS CHAR) as NDOCTO, CAST(boletas.NBOL' +
        'EFIN AS CHAR) as fin, '#39'                             '#39' as nombre,'
      
        #39'                             '#39' as apellidos, '#39'                 ' +
        '            '#39' as rut,'#39'                             '#39' as digito, ' +
        'ROUND(boletas.NMONTO/1.19,0) as neto,'
      
        'ROUND(boletas.NMONTO - (boletas.NMONTO/1.19),0) as iv, ROUND(bol' +
        'etas.NMONTO,0) as tot'
      
        'FROM boletas WHERE (boletas.ncaja in (1,4,7,10)) AND MONTH(bolet' +
        'as.DFECHA)='#39'12'#39' AND YeAR(boletas.DFECHA)='#39'2020'#39
      'UNION ALL'
      
        'SELECT docto_cliente.FECHA, '#39'FACTURA'#39' as NOMBREDOC, docto_client' +
        'e.NDOCTO as NDOCTO, docto_cliente.NDOCTO as fin, clientes.NOMBRE' +
        ', clientes.APELLIDOS, clientes.RUT, clientes.DV,'
      
        'docto_cliente.MONTO / ((19 / 100)+1) AS neto, docto_cliente.MONT' +
        'O / ((19 / 100)+ 1) * (19 / 100) AS iv, docto_cliente.MONTO AS t' +
        'ot FROM docto_cliente'
      
        'INNER JOIN clientes ON (docto_cliente.id_cliente = clientes.id_c' +
        'liente) WHERE ( docto_cliente.id_tipodocto in (2,5,8,11) ) AND'
      
        'MONTH(docto_cliente.FECHA)='#39'12'#39' AND YEAR(docto_cliente.FECHA)='#39'2' +
        '020'#39' AND docto_cliente.estado <> '#39'A'#39
      'UNION ALL'
      
        'SELECT docto_cliente.FECHA, '#39'N.CREDITO'#39' as NOMBREDOC, docto_clie' +
        'nte.NDOCTO as NDOCTO, docto_cliente.NDOCTO as fin, clientes.NOMB' +
        'RE, clientes.APELLIDOS, clientes.RUT, clientes.DV,'
      
        'docto_cliente.MONTO / ((19 / 100)+1) *-1 AS neto, docto_cliente.' +
        'MONTO / ((19 / 100)+ 1) * (19 / 100) *-1 AS iv, docto_cliente.MO' +
        'NTO *-1 AS tot'
      
        'FROM docto_cliente INNER JOIN clientes ON (docto_cliente.id_clie' +
        'nte = clientes.id_cliente)'
      
        'WHERE ( docto_cliente.id_tipodocto in (0) ) AND MONTH(docto_clie' +
        'nte.FECHA)='#39'12'#39' AND YEAR(docto_cliente.FECHA)='#39'2020'#39
      'UNION ALL'
      
        'SELECT docto_cliente.FECHA, '#39'N.DEBITO'#39' as NOMBREDOC, docto_clien' +
        'te.NDOCTO as NDOCTO, docto_cliente.NDOCTO as fin , clientes.NOMB' +
        'RE, clientes.APELLIDOS, clientes.RUT, clientes.DV,'
      
        'docto_cliente.MONTO / ((19 / 100)+1) AS neto, docto_cliente.MONT' +
        'O / ((19 / 100)+ 1) * (19 / 100) AS iv, docto_cliente.MONTO AS t' +
        'ot'
      
        'FROM docto_cliente INNER JOIN clientes ON (docto_cliente.id_clie' +
        'nte = clientes.id_cliente) WHERE ( docto_cliente.id_tipodocto in' +
        ' (0) ) AND MONTH(docto_cliente.FECHA)='#39'12'#39' AND'
      'YEAR(docto_cliente.FECHA)='#39'2020'#39
      'union all'
      
        'select nc.fecha, '#39'N.CREDITO ELECTRONICA'#39' as NOMBREDOC, nc.numero' +
        '_folio_nc as ndocto, numero_folio_nc as fin, c.nombre, c.apellid' +
        'os, c.RUT, c.dv as digito,'
      
        'nc.MONTO / ((19 / 100)+1) *-1 AS neto, nc.MONTO / ((19 / 100)+ 1' +
        ') * (19 / 100) *-1 AS iv, nc.MONTO *-1 AS tot'
      
        'from nota_credito_docto_electronico nc left JOIN clientes c ON n' +
        'c.ID_CLIENTE=c.id_cliente where month(nc.fecha)='#39'12'#39'and year(nc.' +
        'fecha)='#39'2020'#39
      ' ORDER BY  nombredoc,fecha,ndocto')
    Left = 184
    Top = 8
  end
  object QRPreviewController1: TQRPreviewController
    ShowMinimise = False
    PagesInPreview = 0
    prevInitHeight = 640
    PrevInitLeft = 0
    PrevInitTop = 0
    PrevDefaultSaveType = stQRP
    PrevWindowStyle = fsMDIForm
    PrevInitState = wsMaximized
    PrevInitZoom = qrZoom100
    Left = 256
    Top = 8
  end
end
