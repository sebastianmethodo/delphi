object frmCompras: TfrmCompras
  Left = 188
  Top = 157
  Caption = 'Compras y Servicios'
  ClientHeight = 667
  ClientWidth = 831
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Scaled = False
  WindowState = wsMaximized
  TextHeight = 13
  object rptCompras: TQuickRep
    Left = 8
    Top = 8
    Width = 1020
    Height = 1320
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
      'QRSTRINGSBAND1')
    Functions.DATA = (
      '0'
      '0'
      #39#39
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
    ReportTitle = 'Libro de compras'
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
    object QRBand1: TQRBand
      Left = 47
      Top = 47
      Width = 926
      Height = 170
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        359.833333333333300000
        1960.033333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbTitle
      object QRLabel1: TQRLabel
        Left = 330
        Top = 110
        Width = 283
        Height = 21
        Size.Values = (
          44.450000000000000000
          698.500000000000000000
          232.833333333333300000
          599.016666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'C O M P R A S   Y   S E R V I C I O S'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold, fsUnderline]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRDBText5: TQRDBText
        Left = 0
        Top = 145
        Width = 85
        Height = 21
        Size.Values = (
          44.450000000000000000
          0.000000000000000000
          306.916666666666700000
          179.916666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataField = 'QRDBText5'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRDBImage1: TQRDBImage
        Left = 4
        Top = 3
        Width = 131
        Height = 104
        Size.Values = (
          219.604166666667000000
          7.937500000000000000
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
        Left = 154
        Top = 20
        Width = 75
        Height = 25
        Size.Values = (
          52.916666666666670000
          325.966666666666700000
          42.333333333333330000
          158.750000000000000000)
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
        Font.Height = -20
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
        Left = 154
        Top = 50
        Width = 63
        Height = 20
        Size.Values = (
          42.333333333333330000
          325.966666666666700000
          105.833333333333300000
          133.350000000000000000)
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
        Font.Height = -15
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
        Left = 151
        Top = 70
        Width = 57
        Height = 20
        Size.Values = (
          42.333333333333330000
          319.616666666666700000
          148.166666666666700000
          120.650000000000000000)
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
        Font.Height = -15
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
        Left = 265
        Top = 70
        Width = 25
        Height = 20
        Size.Values = (
          42.333333333333330000
          560.916666666666700000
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
        Font.Height = -15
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
    object QRBand3: TQRBand
      Left = 47
      Top = 281
      Width = 926
      Height = 24
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        50.800000000000000000
        1960.033333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbDetail
      object QRDBText1: TQRDBText
        Left = 10
        Top = 0
        Width = 32
        Height = 21
        Size.Values = (
          44.450000000000000000
          21.166666666666670000
          0.000000000000000000
          67.733333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'fecha'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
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
        Left = 110
        Top = 0
        Width = 47
        Height = 21
        Size.Values = (
          44.450000000000000000
          232.833333333333300000
          0.000000000000000000
          99.483333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'nfactura'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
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
      object QRDBText3: TQRDBText
        Left = 190
        Top = 0
        Width = 44
        Height = 21
        Size.Values = (
          44.450000000000000000
          402.166666666666700000
          0.000000000000000000
          93.133333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'nombre'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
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
      object QRDBText4: TQRDBText
        Left = 500
        Top = 0
        Width = 16
        Height = 21
        Size.Values = (
          44.450000000000000000
          1058.333333333333000000
          0.000000000000000000
          33.866666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'rut'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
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
      object cTotal: TQRDBText
        Left = 616
        Top = 0
        Width = 63
        Height = 21
        Size.Values = (
          44.979166666666700000
          1304.395833333330000000
          0.000000000000000000
          132.291666666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'A'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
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
        Left = 686
        Top = 0
        Width = 63
        Height = 21
        Size.Values = (
          44.979166666666700000
          1452.562500000000000000
          0.000000000000000000
          132.291666666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'B'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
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
      object QRDBText8: TQRDBText
        Left = 828
        Top = 0
        Width = 90
        Height = 21
        Size.Values = (
          44.979166666666700000
          1751.541666666670000000
          0.000000000000000000
          190.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'D'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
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
      object QRDBText9: TQRDBText
        Left = 569
        Top = 0
        Width = 13
        Height = 21
        Size.Values = (
          44.450000000000000000
          1204.383333333333000000
          0.000000000000000000
          27.516666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'dv'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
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
      object QRShape1: TQRShape
        Left = 561
        Top = 5
        Width = 5
        Height = 9
        Frame.Width = 2
        Size.Values = (
          18.520833333333300000
          1187.979166666670000000
          10.583333333333300000
          10.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRDBText6: TQRDBText
        Left = 761
        Top = 0
        Width = 63
        Height = 21
        Size.Values = (
          44.979166666666700000
          1611.312500000000000000
          0.000000000000000000
          132.291666666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'C'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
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
    end
    object QRBand4: TQRBand
      Left = 47
      Top = 305
      Width = 926
      Height = 213
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        450.850000000000000000
        1960.033333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbSummary
      object QRLabel9: TQRLabel
        Left = 430
        Top = 50
        Width = 89
        Height = 21
        Size.Values = (
          44.450000000000000000
          910.166666666666700000
          105.833333333333300000
          188.383333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'T O T A L E S '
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
        FontSize = 8
      end
      object QRSumaTotal: TQRExpr
        Left = 460
        Top = 170
        Width = 91
        Height = 21
        Size.Values = (
          44.979166666666700000
          973.666666666667000000
          359.833333333333000000
          193.145833333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(ADOQuery1.D)'
        Mask = '$ ##,##'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRSumaIVA: TQRExpr
        Left = 458
        Top = 110
        Width = 94
        Height = 21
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
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(ADOQuery1.B)'
        Mask = '$ ##,##'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRSumaNeto: TQRExpr
        Left = 458
        Top = 80
        Width = 94
        Height = 21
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
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(ADOQuery1.A)'
        Mask = '$ ##,##'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel10: TQRLabel
        Left = 390
        Top = 80
        Width = 52
        Height = 21
        Size.Values = (
          44.450000000000000000
          825.500000000000000000
          169.333333333333300000
          110.066666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'NETO   :'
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
        FontSize = 8
      end
      object QRLabel11: TQRLabel
        Left = 390
        Top = 110
        Width = 51
        Height = 21
        Size.Values = (
          44.450000000000000000
          825.500000000000000000
          232.833333333333300000
          107.950000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'I.V.A.   :'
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
        FontSize = 8
      end
      object QRLabel12: TQRLabel
        Left = 390
        Top = 170
        Width = 48
        Height = 21
        Size.Values = (
          44.450000000000000000
          825.500000000000000000
          359.833333333333300000
          101.600000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'TOTAL:'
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
        FontSize = 8
      end
      object QRShape3: TQRShape
        Left = 10
        Top = 30
        Width = 921
        Height = 11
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
        Left = 10
        Top = 194
        Width = 921
        Height = 11
        Size.Values = (
          23.812500000000000000
          21.166666666666700000
          410.104166666667000000
          1949.979166666670000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel14: TQRLabel
        Left = 371
        Top = 140
        Width = 68
        Height = 21
        Size.Values = (
          44.450000000000000000
          785.283333333333300000
          296.333333333333300000
          143.933333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'IMP. VAR :'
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
        FontSize = 8
      end
      object QRExpr1: TQRExpr
        Left = 458
        Top = 140
        Width = 94
        Height = 21
        Size.Values = (
          44.979166666666700000
          968.375000000000000000
          296.333333333333000000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(ADOQuery1.C)'
        Mask = '$ ##,##'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object QRBand5: TQRBand
      Left = 47
      Top = 612
      Width = 926
      Height = 39
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        82.550000000000000000
        1960.033333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageFooter
      object QRSysData2: TQRSysData
        Left = 823
        Top = 10
        Width = 90
        Height = 21
        Size.Values = (
          44.450000000000000000
          1742.016666666667000000
          21.166666666666670000
          190.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        Color = clWhite
        Data = qrsPageNumber
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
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
    object QRBand2: TQRBand
      Left = 47
      Top = 217
      Width = 926
      Height = 64
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        135.466666666666700000
        1960.033333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbColumnHeader
      object QRLabel2: TQRLabel
        Left = 10
        Top = 30
        Width = 44
        Height = 21
        Size.Values = (
          44.450000000000000000
          21.166666666666670000
          63.500000000000000000
          93.133333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'FECHA'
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
        FontSize = 8
      end
      object QRLabel3: TQRLabel
        Left = 110
        Top = 30
        Width = 47
        Height = 21
        Size.Values = (
          44.450000000000000000
          232.833333333333300000
          63.500000000000000000
          99.483333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'N'#186' DOC'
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
        FontSize = 8
      end
      object QRLabel4: TQRLabel
        Left = 190
        Top = 30
        Width = 82
        Height = 21
        Size.Values = (
          44.450000000000000000
          402.166666666666700000
          63.500000000000000000
          173.566666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'PROVEEDOR'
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
        FontSize = 8
      end
      object QRLabel5: TQRLabel
        Left = 500
        Top = 30
        Width = 27
        Height = 21
        Size.Values = (
          44.450000000000000000
          1058.333333333333000000
          63.500000000000000000
          57.150000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'RUT'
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
        FontSize = 8
      end
      object QRLabel6: TQRLabel
        Left = 641
        Top = 30
        Width = 36
        Height = 21
        Size.Values = (
          44.450000000000000000
          1356.783333333333000000
          63.500000000000000000
          76.200000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'NETO'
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
        FontSize = 8
      end
      object QRLabel7: TQRLabel
        Left = 711
        Top = 30
        Width = 35
        Height = 21
        Size.Values = (
          44.450000000000000000
          1504.950000000000000000
          63.500000000000000000
          74.083333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'I.V.A.'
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
        FontSize = 8
      end
      object QRLabel8: TQRLabel
        Left = 870
        Top = 30
        Width = 44
        Height = 21
        Size.Values = (
          44.450000000000000000
          1841.500000000000000000
          63.500000000000000000
          93.133333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'TOTAL'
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
        FontSize = 8
      end
      object QRShape2: TQRShape
        Left = 10
        Top = 50
        Width = 921
        Height = 11
        Size.Values = (
          23.812500000000000000
          21.166666666666700000
          105.833333333333000000
          1949.979166666670000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel13: TQRLabel
        Left = 761
        Top = 30
        Width = 60
        Height = 21
        Size.Values = (
          44.450000000000000000
          1610.783333333333000000
          63.500000000000000000
          127.000000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'IMP.VAR.'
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
        FontSize = 8
      end
    end
    object ChildBand1: TQRChildBand
      Left = 47
      Top = 518
      Width = 926
      Height = 94
      AlignToBottom = True
      BeforePrint = ChildBand1BeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        198.966666666666700000
        1960.033333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      ParentBand = QRBand4
      PrintOrder = cboAfterParent
      object QRLabel38: TQRLabel
        Left = 8
        Top = 30
        Width = 281
        Height = 25
        Size.Values = (
          52.916666666666670000
          15.875000000000000000
          63.500000000000000000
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
        Font.Height = -20
        Font.Name = 'Tahoma'
        Font.Style = [fsBold, fsStrikeOut]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 12
      end
      object QRLabel36: TQRLabel
        Left = 318
        Top = 30
        Width = 281
        Height = 25
        Size.Values = (
          52.916666666666670000
          672.041666666666700000
          63.500000000000000000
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
        Font.Height = -20
        Font.Name = 'Tahoma'
        Font.Style = [fsBold, fsStrikeOut]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 12
      end
      object QRLabel37: TQRLabel
        Left = 627
        Top = 30
        Width = 281
        Height = 25
        Size.Values = (
          52.916666666666670000
          1328.208333333333000000
          63.500000000000000000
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
        Font.Height = -20
        Font.Name = 'Tahoma'
        Font.Style = [fsBold, fsStrikeOut]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 12
      end
      object qrl_solicitante: TQRLabel
        Left = 44
        Top = 56
        Width = 213
        Height = 21
        Size.Values = (
          44.450000000000000000
          93.133333333333330000
          118.533333333333300000
          450.850000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'ENCARGADO DE BODEGA'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object qrl_bodeguero: TQRLabel
        Left = 371
        Top = 56
        Width = 157
        Height = 21
        Size.Values = (
          44.450000000000000000
          785.283333333333300000
          118.533333333333300000
          332.316666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'JEFE DE COMISION'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object qrl_jefe: TQRLabel
        Left = 675
        Top = 56
        Width = 185
        Height = 21
        Size.Values = (
          44.450000000000000000
          1428.750000000000000000
          118.533333333333300000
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
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
    end
  end
  object ADOQuery1: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      '   SELECT '
      '            factura.FECHA, '
      '            factura.NFACTURA, '
      '            upper(proveedor.NOMBRE) as nombre, '
      '            proveedor.RUT, '
      '            proveedor.DV, '
      '            ROUND(factura.TOTAL,0) as A, '
      '            ROUND(factura.IMP1,0) as B, '
      '            ROUND(factura.IMP2,0) as C, '
      
        '            ROUND(factura.TOTAL,0)+ROUND(IMP1,0)+ROUND(IMP2,0) a' +
        's D '
      '          FROM '
      '            factura inner join proveedor on '
      '            factura.ID_PROVEEDOR=proveedor.ID_PROVEEDOR '
      '          WHERE '
      '            MONTH(factura.FECHA)='#39'06'#39' AND '
      '            YEAR(factura.FECHA)='#39'2020'#39' '
      '          UNION ALL '
      '          SELECT '
      '            facturahist.FECHA, '
      '            facturahist.NFACTURA, '
      '            upper(proveedor.NOMBRE) as nombre, '
      '            proveedor.RUT, '
      '            proveedor.DV, '
      '            ROUND(facturahist.TOTAL,0) as A, '
      '            ROUND(facturahist.IMP1,0) as B, '
      '            ROUND(facturahist.IMP2,0) as C, '
      
        '            ROUND(facturahist.TOTAL,0)+ROUND(IMP1,0)+ROUND(IMP2,' +
        '0) as D '
      '          FROM '
      '            facturahist inner join proveedor on '
      '            facturahist.ID_PROVEEDOR=proveedor.ID_PROVEEDOR '
      '          WHERE '
      '            MONTH(facturahist.FECHA)='#39'06'#39' AND '
      '            YEAR(facturahist.FECHA)='#39'2020'#39' '
      '          UNION ALL '
      '          SELECT'
      '          nota_credito.NC_FECHA,'
      '          nota_credito.NC_NDOCTO,'
      '          proveedor.NOMBRE,'
      '          proveedor.rut,'
      '          proveedor.dv,'
      
        '          ROUND(sum(detmovart.PrecioUnit* detmovart.Cant),0) AS ' +
        'A,'
      
        '          ROUND(sum((detmovart.PrecioUnit* detmovart.Cant)*(arti' +
        'culo.IMPUESTO1/100)),0) AS B,'
      
        '          ROUND(sum((detmovart.PrecioUnit* detmovart.Cant)*(arti' +
        'culo.IMPUESTO2/100)),0) AS C,'
      
        '          ROUND(sum(detmovart.PrecioUnit* detmovart.Cant),0)  + ' +
        'ROUND(sum((detmovart.PrecioUnit* detmovart.Cant)*(articulo.IMPUE' +
        'STO1/100)),0) + ROUND(sum((detmovart.PrecioUnit* detmovart.Cant)' +
        '*(articulo.IMPUESTO2/100)),0) AS D'
      '          FROM'
      '          detmovart'
      
        '          Inner Join nota_credito ON nota_credito.ID_MOV = detmo' +
        'vart.ID_mov AND nota_credito.NC_CLASE = detmovart.id_tipo'
      
        '          Inner Join articulo ON detmovart.ID_articulo = articul' +
        'o.ID_ARTICULO'
      
        '          Inner Join proveedor ON proveedor.id_proveedor = nota_' +
        'credito.ID_PROVEEDOR'
      '          WHERE'
      
        '          (nota_credito.NC_CLASE =  5 or nota_credito.NC_CLASE =' +
        '  6) and'
      '           MONTH(nota_credito.NC_FECHA)='#39'06'#39' AND'
      '            YEAR(nota_credito.NC_FECHA)='#39'2020'#39
      '          group by'
      '          proveedor.NOMBRE,'
      '          proveedor.rut,'
      '          proveedor.dv,'
      '          nota_credito.NC_FECHA,'
      '          nota_credito.NC_NDOCTO'
      '          UNION ALL '
      '          SELECT'
      '          nota_credito_hist.NC_FECHA,'
      '          nota_credito_hist.NC_NDOCTO,'
      '          proveedor.NOMBRE,'
      '          proveedor.rut,'
      '          proveedor.dv,'
      
        '          ROUND(sum(detmovart.PrecioUnit* detmovart.Cant),0) AS ' +
        'A,'
      
        '          ROUND(sum((detmovart.PrecioUnit* detmovart.Cant)*(arti' +
        'culo.IMPUESTO1/100)),0) AS B,'
      
        '          ROUND(sum((detmovart.PrecioUnit* detmovart.Cant)*(arti' +
        'culo.IMPUESTO2/100)),0) AS C,'
      
        '          ROUND(sum(detmovart.PrecioUnit* detmovart.Cant),0)  + ' +
        'ROUND(sum((detmovart.PrecioUnit* detmovart.Cant)*(articulo.IMPUE' +
        'STO1/100)),0) + ROUND(sum((detmovart.PrecioUnit* detmovart.Cant)' +
        '*(articulo.IMPUESTO2/100)),0) AS D'
      '          FROM'
      '          detmovart'
      
        '          Inner Join nota_credito_hist ON nota_credito_hist.ID_M' +
        'OV = detmovart.ID_mov AND nota_credito_hist.NC_CLASE = detmovart' +
        '.id_tipo'
      
        '          Inner Join articulo ON detmovart.ID_articulo = articul' +
        'o.ID_ARTICULO'
      
        '          Inner Join proveedor ON proveedor.id_proveedor = nota_' +
        'credito_hist.ID_PROVEEDOR'
      '          WHERE'
      
        '          (nota_credito_hist.NC_CLASE =  5 or nota_credito_hist.' +
        'NC_CLASE =  6) and'
      '          (detmovart.id_tipo =  5 or detmovart.id_tipo =  6) and'
      '           MONTH(nota_credito_hist.NC_FECHA)='#39'06'#39' AND'
      '            YEAR(nota_credito_hist.NC_FECHA)='#39'2020'#39
      '          group by'
      '          proveedor.NOMBRE,'
      '          proveedor.rut,'
      '          proveedor.dv,'
      '          nota_credito_hist.NC_FECHA,'
      '          nota_credito_hist.NC_NDOCTO;')
    Left = 96
    Top = 8
  end
  object ADOTable1: TADOTable
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    TableName = 'conf_sistema'
    Left = 40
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
    Left = 152
    Top = 8
  end
end
