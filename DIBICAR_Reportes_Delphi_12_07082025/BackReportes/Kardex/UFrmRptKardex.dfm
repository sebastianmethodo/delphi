object FrmRptKardex: TFrmRptKardex
  Left = 205
  Top = 71
  Caption = 'FrmRptKardex'
  ClientHeight = 676
  ClientWidth = 1014
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Scaled = False
  TextHeight = 13
  object QuickRep1: TQuickRep
    Left = 56
    Top = 24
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
    ReportTitle = 'Reporte de Transferencias'
    SnapToGrid = True
    Units = MM
    Zoom = 100
    PrevFormStyle = fsNormal
    PreviewInitialState = wsNormal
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
      Height = 132
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        279.400000000000000000
        1960.033333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageHeader
      object QRLabel2: TQRLabel
        Left = 479
        Top = 3
        Width = 426
        Height = 38
        Size.Values = (
          79.375000000000000000
          1013.354166666667000000
          5.291666666666667000
          902.229166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Kardex de Art'#237'culo'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -23
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 14
      end
      object QRDBImage1: TQRDBImage
        Left = 3
        Top = 3
        Width = 131
        Height = 92
        Size.Values = (
          195.130208333333300000
          6.614583333333333000
          6.614583333333333000
          277.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        DataField = 'LOGO'
        DataSet = ADOTable1
        Stretch = True
      end
      object QRDBText6: TQRDBText
        Left = 160
        Top = 33
        Width = 75
        Height = 25
        Size.Values = (
          52.916666666666670000
          338.666666666666700000
          69.850000000000000000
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
      object QRDBText7: TQRDBText
        Left = 160
        Top = 57
        Width = 83
        Height = 20
        Size.Values = (
          42.333333333333330000
          338.666666666666700000
          120.650000000000000000
          175.683333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = ADOTable1
        DataField = 'DIRECCION'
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
      object QRDBText8: TQRDBText
        Left = 158
        Top = 79
        Width = 81
        Height = 20
        Size.Values = (
          42.333333333333330000
          334.433333333333300000
          167.216666666666700000
          171.450000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = ADOTable1
        DataField = 'TELEFONO'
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
      object QRDBText9: TQRDBText
        Left = 273
        Top = 79
        Width = 28
        Height = 20
        Size.Values = (
          42.333333333333330000
          577.850000000000000000
          167.216666666666700000
          59.266666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = ADOTable1
        DataField = 'FAX'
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
      object QRLabel8: TQRLabel
        Left = 479
        Top = 83
        Width = 129
        Height = 21
        Size.Values = (
          44.450000000000000000
          1013.883333333333000000
          175.683333333333300000
          273.050000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Fecha Impresi'#243'n:'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRSysData2: TQRSysData
        Left = 624
        Top = 83
        Width = 87
        Height = 21
        Size.Values = (
          44.450000000000000000
          1320.800000000000000000
          175.683333333333300000
          184.150000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        Data = qrsDateTime
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Text = ''
        Transparent = True
        ExportAs = exptText
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel5: TQRLabel
        Left = 479
        Top = 104
        Width = 114
        Height = 21
        Size.Values = (
          44.450000000000000000
          1013.883333333333000000
          220.133333333333300000
          241.300000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Fecha Periodo:'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object FechaP: TQRLabel
        Left = 624
        Top = 104
        Width = 63
        Height = 21
        Size.Values = (
          44.450000000000000000
          1320.800000000000000000
          220.133333333333300000
          133.350000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'FechaP:'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
    end
    object QRBand3: TQRBand
      Left = 47
      Top = 331
      Width = 926
      Height = 29
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        61.383333333333330000
        1960.033333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbDetail
      object QRDBText1: TQRDBText
        Left = 421
        Top = 4
        Width = 87
        Height = 23
        Size.Values = (
          47.625000000000000000
          891.645833333333300000
          7.937500000000000000
          185.208333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'nro_docto'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 9
      end
      object QRDBText4: TQRDBText
        Left = 589
        Top = 4
        Width = 79
        Height = 23
        Size.Values = (
          47.625000000000000000
          1246.187500000000000000
          7.937500000000000000
          166.687500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'salida'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0.##'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 9
      end
      object QRExpr6: TQRExpr
        Left = 671
        Top = 4
        Width = 136
        Height = 21
        Size.Values = (
          44.979166666666670000
          1420.812500000000000000
          7.937500000000000000
          288.395833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'ADOQuery1.costo'
        Mask = '#,#.00'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 9
      end
      object QRDBText10: TQRDBText
        Left = 9
        Top = 4
        Width = 410
        Height = 21
        Size.Values = (
          44.979166666666670000
          18.520833333333330000
          7.937500000000000000
          867.833333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'mov'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 9
      end
      object QRDBText5: TQRDBText
        Left = 515
        Top = 4
        Width = 69
        Height = 23
        Size.Values = (
          47.625000000000000000
          1090.083333333333000000
          7.937500000000000000
          145.520833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'entrada'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0.##'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 9
      end
      object QRDBText3: TQRDBText
        Left = 813
        Top = 3
        Width = 109
        Height = 23
        Size.Values = (
          47.625000000000000000
          1719.791666666667000000
          5.291666666666667000
          230.187500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'fecha'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = []
        Mask = 'dd-mm-yyyy'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 9
      end
    end
    object QRBand5: TQRBand
      Left = 47
      Top = 581
      Width = 926
      Height = 60
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        127.000000000000000000
        1960.033333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageFooter
      object QRSysData4: TQRSysData
        Left = 866
        Top = 0
        Width = 58
        Height = 22
        Size.Values = (
          46.302083333333340000
          1832.239583333333000000
          0.000000000000000000
          122.369791666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        Data = qrsPageNumber
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Text = ''
        Transparent = False
        ExportAs = exptText
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object Pag: TQRLabel
        Left = 820
        Top = 0
        Width = 35
        Height = 21
        Size.Values = (
          44.450000000000000000
          1735.666666666667000000
          0.000000000000000000
          74.083333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Pag:'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
    end
    object QRBand6: TQRBand
      Left = 47
      Top = 410
      Width = 926
      Height = 71
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        150.283333333333300000
        1960.033333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbSummary
      object QRShape3: TQRShape
        Left = 3
        Top = 26
        Width = 919
        Height = 34
        Size.Values = (
          71.437500000000000000
          5.291666666666667000
          55.562500000000000000
          1944.687500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLabel14: TQRLabel
        Left = 14
        Top = 34
        Width = 112
        Height = 21
        Size.Values = (
          44.450000000000000000
          29.633333333333330000
          71.966666666666670000
          237.066666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Total General:'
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
      object QRExpr3: TQRExpr
        Left = 515
        Top = 34
        Width = 70
        Height = 21
        Size.Values = (
          44.979166666666670000
          1090.083333333333000000
          71.437500000000000000
          148.166666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(ADOQuery1.entrada)'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRExpr5: TQRExpr
        Left = 589
        Top = 34
        Width = 78
        Height = 21
        Size.Values = (
          44.979166666666670000
          1246.187500000000000000
          71.437500000000000000
          164.041666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(ADOQuery1.salida)'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel15: TQRLabel
        Left = 705
        Top = 34
        Width = 99
        Height = 21
        Size.Values = (
          44.450000000000000000
          1492.250000000000000000
          71.966666666666670000
          209.550000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Stock Final: '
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
      object QRExpr7: TQRExpr
        Left = 813
        Top = 34
        Width = 91
        Height = 21
        Size.Values = (
          44.979166666666670000
          1719.791666666667000000
          71.437500000000000000
          193.145833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(ADOQuery1.entrada)-SUM(ADOQuery1.salida)'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
    end
    object QRGroup1: TQRGroup
      Left = 47
      Top = 200
      Width = 926
      Height = 8
      Frame.Style = psInsideFrame
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        16.933333333333330000
        1960.033333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'ADOQuery1.ID_BODEGA'
      Master = QuickRep1
      ReprintOnNewPage = False
    end
    object QRBand2: TQRBand
      Left = 47
      Top = 179
      Width = 926
      Height = 21
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        44.450000000000000000
        1960.033333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbColumnHeader
    end
    object QRGroup2: TQRGroup
      Left = 47
      Top = 208
      Width = 926
      Height = 123
      Frame.Style = psInsideFrame
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        260.350000000000000000
        1960.033333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'ADOQuery1.bodega'
      FooterBand = QRBand7
      Master = QuickRep1
      ReprintOnNewPage = False
      object QRLabel4: TQRLabel
        Left = 11
        Top = 89
        Width = 33
        Height = 24
        Size.Values = (
          50.800000000000000000
          23.283333333333330000
          188.383333333333300000
          69.850000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Mov'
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
      object QRShape2: TQRShape
        Left = 3
        Top = 84
        Width = 919
        Height = 33
        Size.Values = (
          68.791666666666670000
          5.291666666666667000
          177.270833333333300000
          1944.687500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLabel7: TQRLabel
        Left = 421
        Top = 89
        Width = 87
        Height = 21
        Size.Values = (
          44.450000000000000000
          891.116666666666700000
          188.383333333333300000
          184.150000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Nro. Docto'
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
      object QRLabel12: TQRLabel
        Left = 515
        Top = 89
        Width = 63
        Height = 21
        Size.Values = (
          44.450000000000000000
          1090.083333333333000000
          188.383333333333300000
          133.350000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Entrada'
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
      object QRLabel11: TQRLabel
        Left = 671
        Top = 89
        Width = 48
        Height = 21
        Size.Values = (
          44.450000000000000000
          1420.283333333333000000
          188.383333333333300000
          101.600000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Costo'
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
      object QRLabel3: TQRLabel
        Left = 813
        Top = 89
        Width = 48
        Height = 21
        Size.Values = (
          44.450000000000000000
          1720.850000000000000000
          188.383333333333300000
          101.600000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Fecha'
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
      object QRLabel9: TQRLabel
        Left = 586
        Top = 89
        Width = 48
        Height = 21
        Size.Values = (
          44.450000000000000000
          1240.366666666667000000
          188.383333333333300000
          101.600000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Salida'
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
      object QRLabel16: TQRLabel
        Left = 6
        Top = 33
        Width = 78
        Height = 24
        Size.Values = (
          50.800000000000000000
          12.700000000000000000
          69.850000000000000000
          165.100000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Articulo  :'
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
      object lblnomart: TQRLabel
        Left = 113
        Top = 35
        Width = 596
        Height = 24
        Size.Values = (
          50.270833333333330000
          238.125000000000000000
          74.083333333333330000
          1262.062500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'campocodart'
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
      object lblcodart: TQRLabel
        Left = 114
        Top = 10
        Width = 168
        Height = 24
        Size.Values = (
          50.270833333333330000
          240.770833333333300000
          21.166666666666670000
          354.541666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'campocodart'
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
      object QRLabel17: TQRLabel
        Left = 6
        Top = 10
        Width = 102
        Height = 24
        Size.Values = (
          50.800000000000000000
          12.700000000000000000
          21.166666666666670000
          215.900000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Codigo Art. :'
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
      object QRLabel10: TQRLabel
        Left = 456
        Top = 10
        Width = 72
        Height = 24
        Size.Values = (
          50.800000000000000000
          965.200000000000000000
          21.166666666666670000
          152.400000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Bodega :'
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
      object QRDBText2: TQRDBText
        Left = 536
        Top = 10
        Width = 226
        Height = 23
        Size.Values = (
          47.625000000000000000
          1135.062500000000000000
          21.166666666666670000
          478.895833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'bodega'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 9
      end
      object QRLabel13: TQRLabel
        Left = 11
        Top = 89
        Width = 33
        Height = 21
        Size.Values = (
          44.450000000000000000
          23.283333333333330000
          188.383333333333300000
          69.850000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Mov'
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
    object QRBand7: TQRBand
      Left = 47
      Top = 360
      Width = 926
      Height = 50
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        105.833333333333300000
        1960.033333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRShape1: TQRShape
        Left = 3
        Top = 12
        Width = 919
        Height = 34
        Size.Values = (
          71.437500000000000000
          5.291666666666667000
          26.458333333333330000
          1944.687500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRExpr1: TQRExpr
        Left = 515
        Top = 20
        Width = 70
        Height = 21
        Size.Values = (
          44.979166666666670000
          1090.083333333333000000
          42.333333333333330000
          148.166666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(ADOQuery1.entrada)'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRExpr2: TQRExpr
        Left = 589
        Top = 20
        Width = 78
        Height = 21
        Size.Values = (
          44.979166666666670000
          1246.187500000000000000
          42.333333333333330000
          164.041666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(ADOQuery1.salida)'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel1: TQRLabel
        Left = 705
        Top = 20
        Width = 99
        Height = 21
        Size.Values = (
          44.450000000000000000
          1492.250000000000000000
          42.333333333333330000
          209.550000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Stock Final: '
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
      object QRExpr4: TQRExpr
        Left = 806
        Top = 20
        Width = 91
        Height = 21
        Size.Values = (
          44.979166666666670000
          1706.562500000000000000
          42.333333333333330000
          193.145833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(ADOQuery1.entrada)-SUM(ADOQuery1.salida)'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel6: TQRLabel
        Left = 14
        Top = 20
        Width = 82
        Height = 21
        Size.Values = (
          44.450000000000000000
          29.633333333333330000
          42.333333333333330000
          173.566666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'SubTotal: '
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
    object ChildBand1: TQRChildBand
      Left = 47
      Top = 481
      Width = 926
      Height = 100
      AlignToBottom = True
      BeforePrint = ChildBand1BeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        211.666666666666700000
        1960.033333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      ParentBand = QRBand6
      PrintOrder = cboAfterParent
      object qrl_jefe: TQRLabel
        Left = 671
        Top = 61
        Width = 185
        Height = 21
        Size.Values = (
          44.450000000000000000
          1420.283333333333000000
          129.116666666666700000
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
      object qrl_bodeguero: TQRLabel
        Left = 383
        Top = 61
        Width = 157
        Height = 21
        Size.Values = (
          44.450000000000000000
          810.683333333333300000
          129.116666666666700000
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
      object qrl_solicitante: TQRLabel
        Left = 44
        Top = 61
        Width = 213
        Height = 21
        Size.Values = (
          44.450000000000000000
          93.133333333333330000
          129.116666666666700000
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
    end
  end
  object lblbodega: TQRLabel
    Left = 1098
    Top = 10
    Width = 120
    Height = 24
    Size.Values = (
      50.270833333333330000
      2323.041666666667000000
      21.166666666666670000
      254.000000000000000000)
    XLColumn = 0
    XLNumFormat = nfGeneral
    ActiveInPreview = False
    Alignment = taLeftJustify
    AlignToBand = False
    AutoSize = False
    Caption = 'campobodega'
    Color = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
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
  object ADOTable1: TADOTable
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    TableName = 'conf_sistema'
    Left = 96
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
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    CommandTimeout = 120
    Parameters = <>
    SQL.Strings = (
      '-- Saldo inicial'
      ''
      'SELECT TOP 1 * FROM '
      
        '(SELECT TOP 1 '#39'Saldo inicial'#39' AS mov, 0 AS nro_docto, round(d.sa' +
        'ldo,2) AS entrada,0 AS salida,'
      
        'round(d.costounit*1.19*d.saldo,2) AS costo, m.fecha , b.NOMBRE A' +
        'S bodega'
      
        'FROM detmovart_hist d INNER JOIN movart_hist m ON m.id_mov=d.id_' +
        'mov'
      'INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA'
      
        'WHERE m.fecha BETWEEN '#39'2021-08-01'#39' AND '#39'2021-08-31'#39' AND d.ID_art' +
        'iculo=724 AND d.id_bodega=4'
      'UNION'
      
        'SELECT TOP 1 '#39'Saldo inicial'#39' AS mov, 0 AS nro_docto, round(d.sal' +
        'do,2) AS entrada,0 AS salida,'
      
        'round(d.costounit*1.19*d.saldo,2) AS costo, m.fecha , b.NOMBRE A' +
        'S bodega'
      'FROM detmovart d INNER JOIN movart m ON m.id_mov=d.id_mov '
      'INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA'
      
        'WHERE m.fecha BETWEEN '#39'2021-08-01'#39' AND '#39'2021-08-31'#39' AND d.ID_art' +
        'iculo=724 AND d.id_bodega=4'
      ') AS saldo ORDER BY fecha;'
      ''
      ''
      '-- Ventas'
      ''
      
        'SELECT concat(mh.tipo_docto, '#39' ('#39',mh.id_mesa,'#39') '#39',v.DESC_PROD) A' +
        'S mov,mh.NUMERO_FOLIO AS nro_doc,0 AS entrada, SUM(round(ri.CANT' +
        'IDAD/cu.recetaxinv,2)*v.cantidad) AS salida,'
      
        'round(sum(d.costounit*1.19*v.cantidad*round(ri.CANTIDAD/cu.recet' +
        'axinv,2)),2) AS costo,'
      'mh.fecha, b.nombre AS bodega'
      'FROM receta_ingrediente ri '
      'INNER JOIN receta r ON ri.ID_RECETA= r.ID_RECETA'
      'INNER JOIN producto p ON r.ID_RECETA= p.ID_RECETA'
      'INNER JOIN ventahist v ON p.ID_PRODUCTO=v.ID_PRODUCTO'
      'INNER JOIN mesahist mh ON v.ID_MESA = mh.ID_MESA'
      'INNER JOIN fpago_mesahist f ON mh.id_mesa= f.ID_MESA'
      'INNER JOIN detmovart d ON d.ID_articulo = ri.ID_ARTICULO'
      'INNER JOIN movart m ON d.ID_mov = m.id_mov'
      'INNER JOIN conversion_unid cu ON cu.ID_ARTICULO=68'
      'INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA'
      
        'WHERE mh.fecha BETWEEN '#39'2021-10-01'#39' AND '#39'2021-10-01'#39' AND f.tipo_' +
        'pago<>'#39'CARGO A LA HABITACION'#39' AND m.fecha BETWEEN '#39'2021-10-01'#39' A' +
        'ND '#39'2021-10-01'#39' AND '
      'ri.id_articulo=68 AND m.tipo=10 AND d.id_bodega=5 '
      
        'GROUP BY  mh.tipo_docto,mh.id_mesa,mh.NUMERO_FOLIO,v.DESC_PROD,m' +
        'h.fecha,b.NOMBRE'
      ''
      'UNION'
      ''
      '-- Facturas '
      
        'SELECT concat('#39'FACTURA ('#39',f.nfactura,'#39')'#39') AS Mov, fi.ID_INVENTAR' +
        'IO AS nro_docto, d.Cant AS entrada,0 AS salida, d.Cant* d.costou' +
        'nit*1.19 AS costo,'
      'm.fecha, b.NOMBRE as bodega'
      'FROM movart m '
      'INNER JOIN detmovart d ON m.id_mov=d.id_mov'
      'INNER JOIN factura f ON m.id_mov = f.ID_MOV'
      'INNER JOIN folio_inventario fi ON f.ID_FACTURA = fi.ID_DOCUMENTO'
      'INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA'
      
        'WHERE m.tipo IN (1,9) and d.id_articulo=980 AND m.fecha BETWEEN ' +
        #39'2021-09-01'#39' AND '#39'2021-09-23'#39' AND d.id_bodega=1'
      ''
      'UNION'
      ''
      '--GUIAS '
      
        'SELECT concat('#39'GUIA ('#39',g.NGUIA,'#39')'#39') AS Mov, fi.ID_INVENTARIO AS ' +
        'nro_docto, d.Cant AS entrada,0 AS salida, d.Cant* d.costounit*1.' +
        '19 AS costo,'
      'm.fecha, b.NOMBRE as bodega'
      'FROM movart m '
      'INNER JOIN detmovart d ON m.id_mov=d.id_mov'
      'INNER JOIN guia g ON m.id_mov = g.ID_MOV'
      'INNER JOIN folio_inventario fi ON g.ID_guia = fi.ID_DOCUMENTO'
      'INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA'
      
        'WHERE m.tipo IN (4,41) and d.id_articulo=322 AND m.fecha BETWEEN' +
        ' '#39'2021-09-01'#39' AND '#39'2021-09-23'#39' AND d.id_bodega=1'
      ''
      'UNION'
      ''
      '-- transferencia'
      '-- desde'
      
        'SELECT concat('#39'Traspaso hacia '#39',d.bdestino) AS Mov, fi.ID_INVENT' +
        'ARIO AS nro_docto, 0 AS entrada,d.cant AS salida, d.Cant* d.cost' +
        'ounit*1.19 AS costo,'
      'm.fecha, b.NOMBRE as bodega'
      'FROM movart m'
      'INNER JOIN detmovart d ON m.id_mov=d.id_mov'
      'INNER JOIN transferencia t ON m.id_mov=t.id_mov '
      
        'INNER JOIN folio_inventario fi ON t.ID_TRANSFERENCIA = fi.ID_DOC' +
        'UMENTO'
      'INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA'
      
        'WHERE m.tipo IN (2) and d.id_articulo=1996 AND m.fecha BETWEEN '#39 +
        '2021-09-01'#39' AND '#39'2021-09-23'#39' AND d.Mov=-1 AND d.id_bodega=1'
      ''
      'UNION'
      ''
      '-- hacia'
      
        'SELECT concat('#39'Traspaso desde '#39',d.borigen) AS Mov, fi.ID_INVENTA' +
        'RIO AS nro_docto, d.cant AS entrada,0 AS salida, d.Cant* d.costo' +
        'unit*1.19 AS costo,'
      'm.fecha, b.NOMBRE  as bodega'
      'FROM movart m'
      'INNER JOIN detmovart d ON m.id_mov=d.id_mov'
      'INNER JOIN transferencia t ON m.id_mov=t.id_mov '
      
        'INNER JOIN folio_inventario fi ON t.ID_TRANSFERENCIA = fi.ID_DOC' +
        'UMENTO'
      'INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA'
      
        'WHERE m.tipo IN (2) and d.id_articulo=1996 AND m.fecha BETWEEN '#39 +
        '2021-09-01'#39' AND '#39'2021-09-23'#39' AND d.Mov=1 AND d.id_bodega=5'
      ''
      'UNION'
      ''
      '--nota de pedido'
      '--desde'
      
        'SELECT concat('#39'Traspaso hacia '#39',d.bdestino) AS Mov, fi.ID_INVENT' +
        'ARIO AS nro_docto, 0 AS entrada,d.cant AS salida, d.Cant* d.cost' +
        'ounit*1.19 AS costo,'
      'm.fecha, b.NOMBRE  as bodega'
      'FROM movart m'
      'INNER JOIN detmovart d ON m.id_mov=d.id_mov'
      'INNER JOIN nota_pedido n ON m.id_mov=n.id_mov '
      'INNER JOIN folio_inventario fi ON n.id_pedido = fi.ID_DOCUMENTO'
      'INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA'
      
        'WHERE m.tipo IN (2) and d.id_articulo=1061 AND m.fecha BETWEEN '#39 +
        '2021-09-01'#39' AND '#39'2021-09-23'#39' AND d.Mov=-1 AND d.id_bodega=1'
      ''
      'UNION'
      ''
      '-- hacia'
      
        'SELECT concat('#39'Traspaso desde '#39',d.borigen) AS Mov, fi.ID_INVENTA' +
        'RIO AS nro_docto, d.cant AS entrada,0 AS salida, d.Cant* d.costo' +
        'unit*1.19 AS costo,'
      'm.fecha , b.NOMBRE as bodega'
      'FROM movart m'
      'INNER JOIN detmovart d ON m.id_mov=d.id_mov'
      'INNER JOIN nota_pedido n ON m.id_mov=n.id_mov '
      'INNER JOIN folio_inventario fi ON n.id_pedido  = fi.ID_DOCUMENTO'
      'INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA'
      
        'WHERE m.tipo IN (2) and d.id_articulo=1061 AND m.fecha BETWEEN '#39 +
        '2021-09-01'#39' AND '#39'2021-09-23'#39' AND d.Mov=1 AND d.id_bodega=3'
      ''
      'UNION'
      ''
      '--eventos'
      
        'SELECT concat('#39'Evento ('#39',d.id_mov,'#39')'#39') AS Mov, d.id_mov AS nro_d' +
        'octo, 0 AS entrada,SUM(round(ri.CANTIDAD/cu.recetaxinv,2)*v.cant' +
        'idad) AS salida,'
      
        'round(sum(d.costounit*1.19*v.cantidad*ri.CANTIDAD/cu.recetaxinv)' +
        ',2) AS costo,'
      'v.FECHA , b.NOMBRE as bodega'
      'FROM receta_ingrediente ri '
      'INNER JOIN receta r ON ri.ID_RECETA= r.ID_RECETA'
      'INNER JOIN producto p ON r.ID_RECETA= p.ID_RECETA'
      'INNER JOIN ventahist_eventos v ON p.ID_PRODUCTO=v.ID_PRODUCTO'
      'INNER JOIN detmovart d ON d.ID_articulo = ri.ID_ARTICULO'
      'INNER JOIN movart m ON d.ID_mov = m.id_mov '
      'INNER JOIN conversion_unid cu ON cu.ID_ARTICULO=68'
      'INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA'
      
        'WHERE v.fecha BETWEEN '#39'2021-10-04'#39' AND '#39'2021-10-04'#39' AND ri.id_ar' +
        'ticulo=68 AND'
      
        'm.tipo=86 AND m.fecha BETWEEN '#39'2021-10-04'#39' AND '#39'2021-10-04'#39' AND ' +
        'd.id_bodega=6'
      'GROUP BY  d.id_mov,v.fecha,b.NOMBRE'
      ''
      'UNION'
      ''
      '--cargos a la habitacion'
      
        'SELECT concat('#39'Hab. '#39', mh.id_mesa, '#39' ('#39',v.DESC_PROD,'#39')'#39') AS mov,' +
        'mh.id_mesa AS nro_doc,0 AS entrada, SUM(round(ri.CANTIDAD/cu.rec' +
        'etaxinv,2)*v.cantidad) AS salida,'
      
        'round(sum(d.costounit*1.19*v.cantidad*ri.CANTIDAD/cu.recetaxinv)' +
        ',2) AS costo,'
      'mh.fecha, b.NOMBRE as bodega'
      'FROM receta_ingrediente ri '
      'INNER JOIN receta r ON ri.ID_RECETA= r.ID_RECETA'
      'INNER JOIN producto p ON r.ID_RECETA= p.ID_RECETA'
      'INNER JOIN ventahist v ON p.ID_PRODUCTO=v.ID_PRODUCTO'
      'INNER JOIN mesahist mh ON v.ID_MESA = mh.ID_MESA'
      'INNER JOIN fpago_mesahist f ON mh.id_mesa= f.ID_MESA'
      'INNER JOIN detmovart d ON d.ID_articulo = ri.ID_ARTICULO'
      'INNER JOIN movart m ON d.ID_mov = m.id_mov '
      'INNER JOIN conversion_unid cu ON cu.ID_ARTICULO=68'
      'INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA'
      
        'WHERE mh.fecha BETWEEN '#39'2021-10-01'#39' AND '#39'2021-10-01'#39' AND f.tipo_' +
        'pago LIKE '#39'%HABITACION%'#39' AND m.fecha BETWEEN '#39'2021-10-01'#39' AND '#39'2' +
        '021-10-01'#39' '
      'AND m.tipo=10 AND d.id_articulo=68 AND d.id_bodega=5'
      
        'GROUP BY  mh.id_mesa,mh.NUMERO_FOLIO,v.DESC_PROD,mh.fecha,b.nomb' +
        're'
      ''
      'UNION'
      ''
      '--nota de credito por cantidad'
      
        'SELECT '#39'Nota de credito '#39' AS Mov, fi.ID_INVENTARIO AS nro_docto,' +
        ' 0 AS entrada,-1*d.cant AS salida, -1*d.Cant* d.costounit*1.19 A' +
        'S costo,m.fecha,b.nombre as bodega'
      'FROM movart m'
      'INNER JOIN detmovart d ON m.id_mov=d.id_mov'
      'INNER JOIN nota_credito n ON m.id_mov=n.id_mov '
      
        'INNER JOIN folio_inventario fi ON n.ID_NOTACREDITO = fi.ID_DOCUM' +
        'ENTO'
      'INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA'
      
        'WHERE m.tipo IN (5) and d.id_articulo=68 AND m.fecha BETWEEN '#39'20' +
        '21-09-01'#39' AND '#39'2021-09-23'#39' AND d.Mov=-1 AND d.id_bodega=1'
      ''
      'UNION'
      ''
      
        '------------------------------------historico-------------------' +
        '------------------'
      
        'SELECT concat(mh.tipo_docto, '#39' ('#39',mh.id_mesa,'#39') '#39',v.DESC_PROD) A' +
        'S mov,mh.NUMERO_FOLIO AS nro_doc,0 AS entrada, SUM(round(ri.CANT' +
        'IDAD/cu.recetaxinv,2)*v.cantidad) AS salida,'
      
        'round(sum(d.costounit*1.19*v.cantidad*ri.CANTIDAD/cu.recetaxinv)' +
        ',2) AS costo,'
      'mh.fecha,b.nombre AS bodega'
      'FROM receta_ingrediente ri '
      'INNER JOIN receta r ON ri.ID_RECETA= r.ID_RECETA'
      'INNER JOIN producto p ON r.ID_RECETA= p.ID_RECETA'
      'INNER JOIN ventahist v ON p.ID_PRODUCTO=v.ID_PRODUCTO'
      'INNER JOIN mesahist mh ON v.ID_MESA = mh.ID_MESA'
      'INNER JOIN fpago_mesahist f ON mh.id_mesa= f.ID_MESA'
      'INNER JOIN detmovart_hist d ON d.ID_articulo = ri.ID_ARTICULO'
      'INNER JOIN movart_hist m ON d.ID_mov = m.id_mov'
      'INNER JOIN conversion_unid cu ON cu.ID_ARTICULO=68'
      'INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA'
      
        'WHERE mh.fecha BETWEEN '#39'2021-10-01'#39' AND '#39'2021-10-01'#39' AND f.tipo_' +
        'pago not LIKE '#39'%HABITACION%'#39' AND m.fecha BETWEEN '#39'2021-10-01'#39' AN' +
        'D '#39'2021-10-01'#39' AND '
      'ri.id_articulo=68 AND m.tipo=10 AND d.id_bodega=5 '
      
        'GROUP BY  mh.tipo_docto,mh.id_mesa,mh.NUMERO_FOLIO,v.DESC_PROD,m' +
        'h.fecha,b.NOMBRE'
      ''
      'UNION'
      ''
      '-- Facturas'
      
        'SELECT concat('#39'FACTURA ('#39',f.nfactura,'#39')'#39') AS Mov, fi.ID_INVENTAR' +
        'IO AS nro_docto, d.Cant AS entrada,0 AS salida, d.Cant* d.costou' +
        'nit*1.19 AS costo,m.fecha , b.NOMBRE as bodega'
      'FROM movart_hist m '
      'INNER JOIN detmovart_hist d ON m.id_mov=d.id_mov'
      'INNER JOIN facturahist f ON m.id_mov = f.ID_MOV'
      'INNER JOIN folio_inventario fi ON f.ID_FACTURA = fi.ID_DOCUMENTO'
      'INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA'
      
        'WHERE m.tipo IN (1,9) and d.id_articulo=980 AND m.fecha BETWEEN ' +
        #39'2021-09-01'#39' AND '#39'2021-09-23'#39' AND d.id_bodega=1'
      ''
      'UNION'
      ''
      '--GUIAS '
      
        'SELECT concat('#39'GUIA ('#39',g.NGUIA,'#39')'#39') AS Mov, fi.ID_INVENTARIO AS ' +
        'nro_docto, d.Cant AS entrada,0 AS salida, d.Cant* d.costounit*1.' +
        '19 AS costo,m.fecha , b.NOMBRE as bodega'
      'FROM movart_hist m '
      'INNER JOIN detmovart_hist d ON m.id_mov=d.id_mov'
      'INNER JOIN guiahist g ON d.nmov = g.nguia'
      'INNER JOIN folio_inventario fi ON g.ID_guia = fi.ID_DOCUMENTO'
      'INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA'
      
        'WHERE m.tipo IN (4,41) and d.id_articulo=322 AND m.fecha BETWEEN' +
        ' '#39'2021-09-01'#39' AND '#39'2021-09-23'#39' AND d.id_bodega=1'
      ''
      'UNION'
      ''
      '-- transferencia'
      '-- desde'
      
        'SELECT concat('#39'Traspaso hacia '#39',d.bdestino) AS Mov, fi.ID_INVENT' +
        'ARIO AS nro_docto, 0 AS entrada,d.cant AS salida, d.Cant* d.cost' +
        'ounit*1.19 AS costo,m.fecha , b.NOMBRE as bodega'
      'FROM movart m'
      'INNER JOIN detmovart_hist d ON m.id_mov=d.id_mov'
      'INNER JOIN transferenciahist t ON m.id_mov=t.id_mov '
      
        'INNER JOIN folio_inventario fi ON t.ID_TRANSFERENCIA = fi.ID_DOC' +
        'UMENTO'
      'INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA'
      
        'WHERE m.tipo IN (2) and d.id_articulo=1996 AND m.fecha BETWEEN '#39 +
        '2021-09-01'#39' AND '#39'2021-09-23'#39' AND d.Mov=-1 AND d.id_bodega=1'
      ''
      'UNION'
      ''
      '-- hacia'
      
        'SELECT concat('#39'Traspaso desde '#39',d.borigen) AS Mov, fi.ID_INVENTA' +
        'RIO AS nro_docto, d.cant AS entrada,0 AS salida, d.Cant* d.costo' +
        'unit*1.19 AS costo,m.fecha , b.NOMBRE as bodega'
      'FROM movart m'
      'INNER JOIN detmovart_hist d ON m.id_mov=d.id_mov'
      'INNER JOIN transferenciahist t ON m.id_mov=t.id_mov '
      
        'INNER JOIN folio_inventario fi ON t.ID_TRANSFERENCIA = fi.ID_DOC' +
        'UMENTO'
      'INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA'
      
        'WHERE m.tipo IN (2) and d.id_articulo=1996 AND m.fecha BETWEEN '#39 +
        '2021-09-01'#39' AND '#39'2021-09-23'#39' AND d.Mov=1 AND d.id_bodega=5'
      ''
      'UNION'
      ''
      '--nota de pedido'
      '--desde'
      
        'SELECT concat('#39'Traspaso hacia '#39',d.bdestino) AS Mov, fi.ID_INVENT' +
        'ARIO AS nro_docto, 0 AS entrada,d.cant AS salida, d.Cant* d.cost' +
        'ounit*1.19 AS costo,m.fecha , b.NOMBRE as bodega'
      'FROM movart m'
      'INNER JOIN detmovart_hist d ON m.id_mov=d.id_mov'
      'INNER JOIN nota_pedido_hist n ON m.id_mov=n.id_mov '
      'INNER JOIN folio_inventario fi ON n.id_pedido = fi.ID_DOCUMENTO'
      'INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA'
      
        'WHERE m.tipo IN (2) and d.id_articulo=1061 AND m.fecha BETWEEN '#39 +
        '2021-09-01'#39' AND '#39'2021-09-23'#39' AND d.Mov=-1 AND d.id_bodega=1'
      ''
      'UNION'
      ''
      '-- hacia'
      
        'SELECT concat('#39'Traspaso desde '#39',d.borigen) AS Mov, fi.ID_INVENTA' +
        'RIO AS nro_docto, d.cant AS entrada,0 AS salida, d.Cant* d.costo' +
        'unit*1.19 AS costo,m.fecha , b.NOMBRE as bodega'
      'FROM movart m'
      'INNER JOIN detmovart_hist d ON m.id_mov=d.id_mov'
      'INNER JOIN nota_pedido_hist n ON m.id_mov=n.id_mov '
      'INNER JOIN folio_inventario fi ON n.id_pedido  = fi.ID_DOCUMENTO'
      'INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA'
      
        'WHERE m.tipo IN (2) and d.id_articulo=1061 AND m.fecha BETWEEN '#39 +
        '2021-09-01'#39' AND '#39'2021-09-23'#39' AND d.Mov=1 AND d.id_bodega=3'
      ''
      'UNION'
      ''
      '--eventos'
      
        'SELECT concat('#39'Evento ('#39',d.id_mov,'#39')'#39') AS Mov, d.id_mov AS nro_d' +
        'octo, 0 AS entrada,SUM(round(ri.CANTIDAD/cu.recetaxinv,2)*v.cant' +
        'idad) AS salida,'
      
        'round(sum(d.costounit*1.19*v.cantidad*ri.CANTIDAD/cu.recetaxinv)' +
        ',2) AS costo,'
      'v.FECHA , b.NOMBRE as bodega'
      'FROM receta_ingrediente ri '
      'INNER JOIN receta r ON ri.ID_RECETA= r.ID_RECETA'
      'INNER JOIN producto p ON r.ID_RECETA= p.ID_RECETA'
      'INNER JOIN ventahist_eventos v ON p.ID_PRODUCTO=v.ID_PRODUCTO'
      'INNER JOIN detmovart_hist d ON d.ID_articulo = ri.ID_ARTICULO'
      'INNER JOIN movart_hist m ON d.ID_mov = m.id_mov '
      'INNER JOIN conversion_unid cu ON cu.ID_ARTICULO=68'
      'INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA'
      
        'WHERE v.fecha BETWEEN '#39'2021-10-04'#39' AND '#39'2021-10-04'#39' AND ri.id_ar' +
        'ticulo=68 AND'
      
        'm.tipo=86 AND m.fecha BETWEEN '#39'2021-10-04'#39' AND '#39'2021-10-04'#39' AND ' +
        'd.id_bodega=6'
      'GROUP BY  d.id_mov,v.fecha,b.NOMBRE'
      ''
      'UNION'
      ''
      '--cargos a la habitacion'
      
        'SELECT concat('#39'Hab. '#39', mh.id_mesa, '#39' ('#39',v.DESC_PROD,'#39')'#39') AS mov,' +
        'mh.id_mesa AS nro_doc,0 AS entrada, SUM(round(ri.CANTIDAD/cu.rec' +
        'etaxinv,2)*v.cantidad) AS salida,'
      
        'round(sum(d.costounit*1.19*v.cantidad*ri.CANTIDAD/cu.recetaxinv)' +
        ',2) AS costo,'
      'mh.fecha, b.NOMBRE as bodega'
      'FROM receta_ingrediente ri '
      'INNER JOIN receta r ON ri.ID_RECETA= r.ID_RECETA'
      'INNER JOIN producto p ON r.ID_RECETA= p.ID_RECETA'
      'INNER JOIN ventahist v ON p.ID_PRODUCTO=v.ID_PRODUCTO'
      'INNER JOIN mesahist mh ON v.ID_MESA = mh.ID_MESA'
      'INNER JOIN fpago_mesahist f ON mh.id_mesa= f.ID_MESA'
      'INNER JOIN detmovart_hist d ON d.ID_articulo = ri.ID_ARTICULO'
      'INNER JOIN movart_hist m ON d.ID_mov = m.id_mov '
      'INNER JOIN conversion_unid cu ON cu.ID_ARTICULO=68'
      'INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA'
      
        'WHERE mh.fecha BETWEEN '#39'2021-10-01'#39' AND '#39'2021-10-01'#39' AND f.tipo_' +
        'pago LIKE '#39'%HABITACION%'#39' AND m.fecha BETWEEN '#39'2021-10-01'#39' AND '#39'2' +
        '021-10-01'#39' '
      'AND m.tipo=10 AND d.id_articulo=68 AND d.id_bodega=5'
      
        'GROUP BY  mh.id_mesa,mh.NUMERO_FOLIO,v.DESC_PROD,mh.fecha,b.NOMB' +
        'RE'
      ''
      'UNION '
      ''
      '--nota de credito por cantidad'
      
        'SELECT '#39'Nota de credito '#39' AS Mov, fi.ID_INVENTARIO AS nro_docto,' +
        ' 0 AS entrada,-1*d.cant AS salida, -1*d.Cant* d.costounit*1.19 A' +
        'S costo,m.fecha , b.NOMBRE as bodega'
      'FROM movart_hist m'
      'INNER JOIN detmovart_hist d ON m.id_mov=d.id_mov'
      'INNER JOIN nota_credito_hist n ON m.id_mov=n.id_mov '
      
        'INNER JOIN folio_inventario fi ON n.ID_NOTACREDITO = fi.ID_DOCUM' +
        'ENTO'
      'INNER JOIN bodega b ON d.id_bodega=b.ID_BODEGA'
      
        'WHERE m.tipo IN (5) and d.id_articulo=68 AND m.fecha BETWEEN '#39'20' +
        '21-09-01'#39' AND '#39'2021-09-23'#39' AND d.Mov=-1 AND d.id_bodega=1')
    Left = 160
    Top = 8
  end
  object gtExcelEngine1: TgtExcelEngine
    FileExtension = 'xlsx'
    FileDescription = 'Microsoft Excel Workbook'
    InputXRes = 120
    InputYRes = 120
    ItemsToRender = [irText, irImage]
    ReferencePoint = rpBand
    EMailSettings.AuthenticationRequired = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    Page.Width = 8.267700000000000000
    Page.Height = 11.692900000000000000
    Page.BinNumber = 0
    Preferences.AutoFormatCells = False
    Preferences.NumberFormatDecimalPlaces = 0
    Preferences.AutoSizeCells = False
    Preferences.ViewGridLines = False
    Preferences.Cache = False
    Formatting.IsFixedCell = False
    Formatting.FixedCellWidth = 56.000000000000000000
    Formatting.FixedCellHeight = 16.000000000000000000
    Formatting.ColumnSpacing = -1
    Formatting.RowSpacing = -1
    Formatting.ScaleX = 1.000000000000000000
    Formatting.ScaleY = 1.000000000000000000
    ImageSettings.SourceDPI = 96
    ImageSettings.OutputImageFormat = ifMetafile
    Left = 240
  end
  object gtQRExportInterface1: TgtQRExportInterface
    Engine = gtExcelEngine1
    DoBeginDoc = True
    DoEndDoc = True
    Left = 296
  end
  object gtPDFEngine1: TgtPDFEngine
    FileExtension = 'pdf'
    FileDescription = 'Adobe PDF Files'
    InputXRes = 120
    InputYRes = 120
    ReferencePoint = rpBand
    EMailSettings.AuthenticationRequired = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ImageSettings.SourceDPI = 96
    ImageSettings.OutputImageFormat = ifJPEG
    Page.Width = 8.267700000000000000
    Page.Height = 11.692900000000000000
    Page.BinNumber = 0
    FontEncoding = feWinAnsiEncoding
    DigitalSignature.FieldProperties.Visible = True
    DigitalSignature.FieldProperties.PageNumber = 1
    DigitalSignature.FieldProperties.FieldAppearenceOptions = [sfaoShowName, sfaoShowReason, sfaoShowLocation, sfaoShowDate, sfaoShowLabels]
    DigitalSignature.SignatureProperties.DateTime = 44461.604047997690000000
    DigitalSignature.AppearenceImageAreaPercent = 0
    PDFVersion = PDF_VER14
    Left = 384
    Top = 8
  end
  object gtQRExportInterface2: TgtQRExportInterface
    Engine = gtPDFEngine1
    DoBeginDoc = True
    DoEndDoc = True
    Left = 440
    Top = 8
  end
  object ADOQuery2: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    CommandTimeout = 120
    Parameters = <>
    SQL.Strings = (
      '')
    Left = 32
    Top = 16
  end
  object QryRptKardexSaldoIni: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    CommandTimeout = 120
    Parameters = <>
    SQL.Strings = (
      'SELECT * from  '
      'rptkardexsaldosini')
    Left = 56
    Top = 64
    object QryRptKardexSaldoIniID: TAutoIncField
      FieldName = 'ID'
      ReadOnly = True
    end
    object QryRptKardexSaldoInimov: TWideStringField
      FieldName = 'mov'
      Size = 200
    end
    object QryRptKardexSaldoIninro_docto: TIntegerField
      FieldName = 'nro_docto'
    end
    object QryRptKardexSaldoInientrada: TBCDField
      FieldName = 'entrada'
      Precision = 12
      Size = 2
    end
    object QryRptKardexSaldoInisalida: TBCDField
      FieldName = 'salida'
      Precision = 12
      Size = 2
    end
    object QryRptKardexSaldoInicosto: TBCDField
      FieldName = 'costo'
      Precision = 12
      Size = 2
    end
    object QryRptKardexSaldoInifecha: TDateTimeField
      FieldName = 'fecha'
    end
    object QryRptKardexSaldoInibodega: TWideStringField
      FieldName = 'bodega'
      Size = 80
    end
    object QryRptKardexSaldoIniid_articulo: TIntegerField
      FieldName = 'id_articulo'
    end
    object QryRptKardexSaldoIniid_bodega: TIntegerField
      FieldName = 'id_bodega'
    end
  end
  object QryExecute: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    CommandTimeout = 120
    Parameters = <>
    Left = 16
    Top = 128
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
    Left = 8
    Top = 184
  end
end
