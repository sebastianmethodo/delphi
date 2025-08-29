object FrmrptFactGuia: TFrmrptFactGuia
  Left = 208
  Top = 184
  Caption = 'FrmrptFactGuia'
  ClientHeight = 749
  ClientWidth = 680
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
  object qr: TQuickRep
    Left = 11
    Top = 24
    Width = 653
    Height = 845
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
    ReportTitle = 'Facturas con Guia'
    SnapToGrid = True
    Units = Native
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
      Height = 76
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
        251.354166666666700000
        1961.223958333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbTitle
      object QRLabel1: TQRLabel
        Left = 104
        Top = 19
        Width = 222
        Height = 19
        Frame.Color = clWhite
        Size.Values = (
          62.838541666666670000
          343.958333333333300000
          62.838541666666670000
          734.218750000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Reporte de Facturas con Gu'#237'a'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -19
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 14
      end
      object QRDBImage1: TQRDBImage
        Left = 4
        Top = 6
        Width = 63
        Height = 53
        Size.Values = (
          175.286458333333300000
          13.229166666666670000
          19.843750000000000000
          208.359375000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        DataField = 'Logo'
        DataSet = tSSTable1
        Stretch = True
      end
      object QRDBText11: TQRDBText
        Left = 104
        Top = 3
        Width = 50
        Height = 16
        Frame.Color = clWhite
        Size.Values = (
          52.916666666666670000
          343.958333333333300000
          9.921875000000000000
          165.364583333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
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
      object QRDBText12: TQRDBText
        Left = 104
        Top = 40
        Width = 42
        Height = 13
        Frame.Color = clWhite
        Size.Values = (
          42.994791666666670000
          343.958333333333300000
          132.291666666666700000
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
      object QRDBText13: TQRDBText
        Left = 104
        Top = 56
        Width = 39
        Height = 13
        Frame.Color = clWhite
        Size.Values = (
          42.994791666666670000
          343.958333333333300000
          185.208333333333300000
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
      object QRDBText14: TQRDBText
        Left = 179
        Top = 56
        Width = 16
        Height = 13
        Frame.Color = clWhite
        Size.Values = (
          42.994791666666670000
          592.005208333333300000
          185.208333333333300000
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
      object fecha: TQRLabel
        Left = 485
        Top = 21
        Width = 70
        Height = 14
        Size.Values = (
          46.302083333333330000
          1604.036458333333000000
          69.453125000000000000
          231.510416666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'fecha'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel22: TQRLabel
        Left = 386
        Top = 22
        Width = 75
        Height = 14
        Size.Values = (
          46.302083333333330000
          1276.614583333333000000
          72.760416666666670000
          248.046875000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Fecha emision :'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel24: TQRLabel
        Left = 386
        Top = 37
        Width = 191
        Height = 14
        Size.Values = (
          46.302083333333330000
          1276.614583333333000000
          122.369791666666700000
          631.692708333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Fecha Vencimiento :'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel39: TQRLabel
        Left = 386
        Top = 58
        Width = 49
        Height = 14
        Size.Values = (
          46.302083333333330000
          1276.614583333333000000
          191.822916666666700000
          162.057291666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Nro. Folio:'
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
      object qrlabelidcd: TQRLabel
        Left = 445
        Top = 58
        Width = 55
        Height = 14
        Size.Values = (
          46.302083333333330000
          1471.744791666667000000
          191.822916666666700000
          181.901041666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'qrlabelidcd'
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
    end
    object QRGroup1: TQRGroup
      Left = 30
      Top = 108
      Width = 593
      Height = 37
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      Frame.Style = psDash
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = []
      ForceNewColumn = False
      ForceNewPage = False
      ParentFont = False
      Size.Values = (
        122.369791666666700000
        1961.223958333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'Query1.Id_Factura'
      FooterBand = gfooter
      Master = qr
      ReprintOnNewPage = False
      object QRShape2: TQRShape
        Left = 0
        Top = 0
        Width = 593
        Height = 19
        Frame.Color = clWhite
        Size.Values = (
          62.838541666666670000
          0.000000000000000000
          0.000000000000000000
          1961.223958333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Brush.Color = clHighlightText
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRDBText1: TQRDBText
        Left = 4
        Top = 2
        Width = 245
        Height = 14
        Size.Values = (
          46.302083333333330000
          13.229166666666670000
          6.614583333333333000
          810.286458333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = qSS_Query1
        DataField = 'prov'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 10
      end
      object QRLabel9: TQRLabel
        Left = 88
        Top = 21
        Width = 59
        Height = 13
        Size.Values = (
          42.994791666666670000
          291.041666666666700000
          69.453125000000000000
          195.130208333333400000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Fecha Guia'
        Color = clWhite
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel3: TQRLabel
        Left = 24
        Top = 21
        Width = 56
        Height = 13
        Size.Values = (
          42.994791666666670000
          79.375000000000000000
          69.453125000000000000
          185.208333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'N'#186' Guia'
        Color = clWhite
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel14: TQRLabel
        Left = 308
        Top = 21
        Width = 54
        Height = 13
        Size.Values = (
          42.994791666666670000
          1018.645833333333000000
          69.453125000000000000
          178.593750000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Total Flete'
        Color = clWhite
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel4: TQRLabel
        Left = 399
        Top = 2
        Width = 57
        Height = 14
        Size.Values = (
          46.302083333333330000
          1319.609375000000000000
          6.614583333333333000
          188.515625000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'N'#186' Factura:'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRDBText3: TQRDBText
        Left = 457
        Top = 2
        Width = 132
        Height = 14
        Size.Values = (
          46.302083333333330000
          1511.432291666667000000
          6.614583333333333000
          436.562500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = qSS_Query1
        DataField = 'NFactura'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 10
      end
      object QRDBText9: TQRDBText
        Left = 250
        Top = 2
        Width = 65
        Height = 14
        Size.Values = (
          46.302083333333330000
          826.822916666666700000
          6.614583333333333000
          214.973958333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = qSS_Query1
        DataField = 'rut'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Mask = '#,#,#'
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 10
      end
      object QRLabel18: TQRLabel
        Left = 316
        Top = 2
        Width = 4
        Height = 14
        Size.Values = (
          46.302083333333330000
          1045.104166666667000000
          6.614583333333333000
          13.229166666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = '-'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRDBText18: TQRDBText
        Left = 321
        Top = 2
        Width = 14
        Height = 14
        Size.Values = (
          46.302083333333330000
          1061.640625000000000000
          6.614583333333333000
          46.302083333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = qSS_Query1
        DataField = 'Dv'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 10
      end
      object QRLabel5: TQRLabel
        Left = 442
        Top = 21
        Width = 79
        Height = 13
        Size.Values = (
          42.994791666666670000
          1461.822916666667000000
          69.453125000000000000
          261.276041666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Monto'
        Color = clWhite
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel15: TQRLabel
        Left = 162
        Top = 21
        Width = 59
        Height = 13
        Size.Values = (
          42.994791666666670000
          535.781250000000000000
          69.453125000000000000
          195.130208333333400000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Iva'
        Color = clWhite
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel16: TQRLabel
        Left = 234
        Top = 21
        Width = 59
        Height = 13
        Size.Values = (
          42.994791666666670000
          773.906250000000000000
          69.453125000000000000
          195.130208333333400000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Ila'
        Color = clWhite
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel6: TQRLabel
        Left = 379
        Top = 21
        Width = 54
        Height = 13
        Size.Values = (
          42.994791666666670000
          1253.463541666667000000
          69.453125000000000000
          178.593750000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Recargo'
        Color = clWhite
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel10: TQRLabel
        Left = 522
        Top = 21
        Width = 65
        Height = 13
        Size.Values = (
          42.994791666666670000
          1726.406250000000000000
          69.453125000000000000
          214.973958333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Fecha  Venc.'
        Color = clWhite
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
    end
    object QRBand2: TQRBand
      Left = 30
      Top = 145
      Width = 593
      Height = 23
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
        76.067708333333330000
        1961.223958333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbDetail
      object QRDBText7: TQRDBText
        Left = 0
        Top = 3
        Width = 80
        Height = 14
        Size.Values = (
          46.302083333333330000
          0.000000000000000000
          9.921875000000000000
          264.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = qSS_Query1
        DataField = 'nguia'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 10
      end
      object QRExpr2: TQRExpr
        Left = 464
        Top = 3
        Width = 54
        Height = 14
        Size.Values = (
          46.302083333333340000
          1534.583333333333000000
          9.921875000000000000
          178.593750000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        ResetAfterPrint = True
        Transparent = False
        Expression = 'qSS_Query1.total'
        Mask = '###,###,###'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRExpr6: TQRExpr
        Left = 170
        Top = 3
        Width = 54
        Height = 14
        Size.Values = (
          46.302083333333340000
          562.239583333333400000
          9.921875000000000000
          178.593750000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        ResetAfterPrint = True
        Transparent = False
        Expression = 'qSS_Query1.iva'
        Mask = '###,###,##0.0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRExpr7: TQRExpr
        Left = 248
        Top = 3
        Width = 54
        Height = 14
        Size.Values = (
          46.302083333333340000
          820.208333333333500000
          9.921875000000000000
          178.593750000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        ResetAfterPrint = True
        Transparent = False
        Expression = 'qSS_Query1.ila'
        Mask = '###,###,##0.0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRExpr8: TQRExpr
        Left = 311
        Top = 3
        Width = 54
        Height = 14
        Size.Values = (
          46.302083333333340000
          1028.567708333333000000
          9.921875000000000000
          178.593750000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        ResetAfterPrint = True
        Transparent = False
        Expression = 'qSS_Query1.fletetotal'
        Mask = '###,###,##0.0'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel7: TQRLabel
        Left = 364
        Top = 21
        Width = 54
        Height = 13
        Size.Values = (
          42.994791666666670000
          1203.854166666667000000
          69.453125000000000000
          178.593750000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Total Flete'
        Color = clWhite
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRExpr13: TQRExpr
        Left = 380
        Top = 3
        Width = 54
        Height = 14
        Size.Values = (
          46.302083333333340000
          1256.770833333333000000
          9.921875000000000000
          178.593750000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        ResetAfterPrint = True
        Transparent = False
        Expression = 'qSS_Query1.recargo'
        Mask = '###,###,###'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRDBText4: TQRDBText
        Left = 524
        Top = 3
        Width = 86
        Height = 13
        Frame.Color = clWhite
        Size.Values = (
          42.994791666666670000
          1733.020833333333000000
          9.921875000000000000
          284.427083333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = qSS_Query1
        DataField = 'fecha_vencimiento'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 10
      end
      object QRDBText5: TQRDBText
        Left = 90
        Top = 4
        Width = 26
        Height = 13
        Frame.Color = clWhite
        Size.Values = (
          42.994791666666670000
          297.656250000000000000
          13.229166666666670000
          85.989583333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = qSS_Query1
        DataField = 'fecha'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 10
      end
    end
    object QRGroup2: TQRGroup
      Left = 30
      Top = 145
      Width = 593
      Height = 0
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        0.000000000000000000
        1961.223958333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'Query1.Id_producto'
      Master = qr
      ReprintOnNewPage = False
    end
    object QRBand4: TQRBand
      Left = 30
      Top = 106
      Width = 593
      Height = 2
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        6.614583333333333000
        1961.223958333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbColumnHeader
    end
    object QRBand5: TQRBand
      Left = 30
      Top = 312
      Width = 593
      Height = 20
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        66.145833333333330000
        1961.223958333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageFooter
      object QRSysData1: TQRSysData
        Left = 88
        Top = 2
        Width = 54
        Height = 14
        Frame.Color = clWhite
        Size.Values = (
          46.302083333333330000
          291.041666666666700000
          6.614583333333333000
          178.593750000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        Data = qrsDateTime
        Text = ''
        Transparent = True
        ExportAs = exptText
        FontSize = 10
      end
      object QRLabel17: TQRLabel
        Left = 0
        Top = 2
        Width = 81
        Height = 14
        Frame.Color = clWhite
        Size.Values = (
          46.302083333333330000
          0.000000000000000000
          6.614583333333333000
          267.890625000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Fecha Impresi'#243'n:'
        Color = clWhite
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRSysData2: TQRSysData
        Left = 556
        Top = 2
        Width = 37
        Height = 14
        Size.Values = (
          46.302083333333330000
          1838.854166666667000000
          6.614583333333333000
          122.369791666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = True
        AutoSize = False
        Color = clWhite
        Data = qrsPageNumber
        Text = ''
        Transparent = False
        ExportAs = exptText
        FontSize = 10
      end
      object QRLabel12: TQRLabel
        Left = 522
        Top = 2
        Width = 22
        Height = 14
        Size.Values = (
          46.302083333333330000
          1726.406250000000000000
          6.614583333333333000
          72.760416666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Pag:'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRSysData3: TQRSysData
        Left = 267
        Top = 2
        Width = 58
        Height = 14
        Size.Values = (
          46.302083333333330000
          883.046875000000000000
          6.614583333333333000
          191.822916666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taCenter
        AlignToBand = True
        Color = clWhite
        Data = qrsReportTitle
        Text = ''
        Transparent = False
        ExportAs = exptText
        FontSize = 10
      end
    end
    object gfooter: TQRBand
      Left = 30
      Top = 168
      Width = 593
      Height = 144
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
        476.250000000000000000
        1961.223958333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRExpr1: TQRExpr
        Left = 506
        Top = 3
        Width = 82
        Height = 14
        Size.Values = (
          46.302083333333330000
          1673.489583333333000000
          9.921875000000000000
          271.197916666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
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
        ResetAfterPrint = True
        Transparent = False
        Expression = 'sum(qss_Query1.total)'
        Mask = '###,###,###'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel2: TQRLabel
        Left = 436
        Top = 3
        Width = 59
        Height = 14
        Size.Values = (
          46.302083333333330000
          1441.979166666667000000
          9.921875000000000000
          195.130208333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Neto:'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel8: TQRLabel
        Left = 359
        Top = 82
        Width = 136
        Height = 14
        Size.Values = (
          46.302083333333330000
          1187.317708333333000000
          271.197916666666700000
          449.791666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Total Flete:'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRExpr3: TQRExpr
        Left = 506
        Top = 82
        Width = 82
        Height = 14
        Size.Values = (
          46.302083333333330000
          1673.489583333333000000
          271.197916666666700000
          271.197916666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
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
        ResetAfterPrint = True
        Transparent = False
        Expression = 'Sum(qss_Query1.fletetotal)'
        Mask = '###,###,##0.0'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel11: TQRLabel
        Left = 359
        Top = 41
        Width = 136
        Height = 14
        Size.Values = (
          46.302083333333330000
          1187.317708333333000000
          135.598958333333300000
          449.791666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Impuesto ILA o Var'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel13: TQRLabel
        Left = 436
        Top = 23
        Width = 59
        Height = 14
        Size.Values = (
          46.302083333333330000
          1441.979166666667000000
          76.067708333333320000
          195.130208333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'IVA:'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRExpr4: TQRExpr
        Left = 506
        Top = 41
        Width = 82
        Height = 14
        Size.Values = (
          46.302083333333330000
          1673.489583333333000000
          135.598958333333300000
          271.197916666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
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
        ResetAfterPrint = True
        Transparent = False
        Expression = 'sum(qss_Query1.ila)'
        Mask = '###,###,##0.0'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRExpr5: TQRExpr
        Left = 506
        Top = 23
        Width = 82
        Height = 14
        Size.Values = (
          46.302083333333330000
          1673.489583333333000000
          76.067708333333320000
          271.197916666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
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
        ResetAfterPrint = True
        Transparent = False
        Expression = 'sum(qss_Query1.iva)'
        Mask = '###,###,###'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel19: TQRLabel
        Left = 359
        Top = 120
        Width = 136
        Height = 14
        Size.Values = (
          46.302083333333330000
          1187.317708333333000000
          396.875000000000000000
          449.791666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Total Factura:'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRExpr10: TQRExpr
        Left = 506
        Top = 120
        Width = 82
        Height = 14
        Size.Values = (
          46.302083333333330000
          1673.489583333333000000
          396.875000000000000000
          271.197916666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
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
        ResetAfterPrint = True
        Transparent = False
        Expression = 
          'sum(qss_Query1.iva)+sum(qss_Query1.ila)+sum(qss_Query1.total)+qs' +
          's_Query1.fletetotal+qss_Query1.recargo-qss_Query1.descuento'
        Mask = '###,###,###'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel20: TQRLabel
        Left = 359
        Top = 103
        Width = 136
        Height = 14
        Size.Values = (
          46.302083333333330000
          1187.317708333333000000
          340.651041666666700000
          449.791666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Descuento'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRExpr11: TQRExpr
        Left = 506
        Top = 100
        Width = 82
        Height = 14
        Size.Values = (
          46.302083333333330000
          1673.489583333333000000
          330.729166666666700000
          271.197916666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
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
        ResetAfterPrint = True
        Transparent = False
        Expression = 'Sum(qss_Query1.descuento)'
        Mask = '###,###,##0.0'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel21: TQRLabel
        Left = 359
        Top = 62
        Width = 136
        Height = 14
        Size.Values = (
          46.302083333333330000
          1187.317708333333000000
          205.052083333333300000
          449.791666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Recargo'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRExpr12: TQRExpr
        Left = 506
        Top = 62
        Width = 82
        Height = 14
        Size.Values = (
          46.302083333333330000
          1673.489583333333000000
          205.052083333333300000
          271.197916666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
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
        ResetAfterPrint = True
        Transparent = False
        Expression = 'Sum(qss_Query1.recargo)'
        Mask = '###,###,##0.0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
    end
  end
  object QRDBText2: TQRDBText
    Left = 224
    Top = 70
    Width = 20
    Height = 16
    Frame.Color = clWhite
    Size.Values = (
      42.994791666666670000
      592.005208333333300000
      185.208333333333300000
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
  object qSS_Query1: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select p.nombre as prov,p.rut,p.dv,f.nfactura,g.nguia,g.fecha,g.' +
        'fletetotal,'
      '   sum(dg.CANTIDAD2*dg.precio2) as total,'
      
        '    sum((dg.CANTIDAD2*(dg.precio2+dg.fleteunit)+dg.recargo_monto' +
        ')-dg.desc_monto)*'
      '    0.19 as iva,'
      
        '    sum(((dg.CANTIDAD2*dg.precio2)-dg.desc_monto)*(art.impuesto2' +
        '/100)) as ila,'
      
        '    Sum(dg.desc_monto) as descuento, sum(dg.recargo_monto) as re' +
        'cargo,dg.fecha_vencimiento  '
      
        '    from factura f, guia g, proveedor p, detalle_guia dg,articul' +
        'o art '
      '   where f.id_factura=496 and f.id_factura=g.id_factura '
      '   and g.id_proveedor=f.id_proveedor and dg.ID_GUIA=g.ID_GUIA '
      
        'and p.id_proveedor=f.id_proveedor and art.id_articulo=dg.id_arti' +
        'culo group by p.nombre,dg.fecha_vencimiento, p.rut,p.dv,f.nfactu' +
        'ra,g.nguia,g.fecha,g.fletetotal '
      'order by g.nguia'
      '')
    Left = 216
    Top = 16
    object qSS_Query1prov: TWideStringField
      FieldName = 'prov'
      Size = 200
    end
    object qSS_Query1rut: TIntegerField
      FieldName = 'rut'
    end
    object qSS_Query1dv: TWideStringField
      FieldName = 'dv'
      FixedChar = True
      Size = 1
    end
    object qSS_Query1nfactura: TWideStringField
      FieldName = 'nfactura'
    end
    object qSS_Query1nguia: TWideStringField
      FieldName = 'nguia'
      Size = 30
    end
    object qSS_Query1fecha: TDateField
      FieldName = 'fecha'
      DisplayFormat = 'dd/mm/yyyy'
      EditMask = 'dd/mm/yyyy'
    end
    object qSS_Query1fletetotal: TBCDField
      FieldName = 'fletetotal'
      Precision = 12
      Size = 2
    end
    object qSS_Query1total: TFloatField
      FieldName = 'total'
      ReadOnly = True
    end
    object qSS_Query1iva: TFloatField
      FieldName = 'iva'
      ReadOnly = True
    end
    object qSS_Query1ila: TFloatField
      FieldName = 'ila'
      ReadOnly = True
    end
    object qSS_Query1descuento: TFMTBCDField
      FieldName = 'descuento'
      ReadOnly = True
      Precision = 38
      Size = 2
    end
    object qSS_Query1recargo: TFMTBCDField
      FieldName = 'recargo'
      ReadOnly = True
      Precision = 38
      Size = 2
    end
    object qSS_Query1fecha_vencimiento: TDateField
      FieldName = 'fecha_vencimiento'
      DisplayFormat = 'dd/mm/yyyy'
      EditMask = 'dd/mm/yyyy'
    end
  end
  object tSSTable1: TADOTable
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    TableName = 'conf_sistema'
    Left = 129
    Top = 22
  end
end
