object FrmRptAnulaVentasAnt: TFrmRptAnulaVentasAnt
  Left = 137
  Top = 46
  Caption = 'FrmRptAnulaVentasAnt'
  ClientHeight = 613
  ClientWidth = 1064
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Scaled = False
  TextHeight = 13
  object QuickRep1: TQuickRep
    Left = 88
    Top = 28
    Width = 816
    Height = 1056
    ShowingPreview = False
    DataSet = qss_QueryDet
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
    ReportTitle = 'Aunlaci'#243'n de Cuentas'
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
    object QRBand1: TQRBand
      Left = 38
      Top = 38
      Width = 740
      Height = 121
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        320.145833333333300000
        1957.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbTitle
      object QRLabel2: TQRLabel
        Left = 420
        Top = 5
        Width = 311
        Height = 30
        Size.Values = (
          79.375000000000000000
          1111.250000000000000000
          13.229166666666670000
          823.515625000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Aunlaci'#243'n de Cuentas'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 11
      end
      object QRDBImage1: TQRDBImage
        Left = 2
        Top = 2
        Width = 105
        Height = 82
        Size.Values = (
          218.281250000000000000
          6.614583333333330000
          6.614583333333330000
          277.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        DataField = 'Logo'
        DataSet = tSSTable1
        Stretch = True
      end
      object QRDBText6: TQRDBText
        Left = 128
        Top = 5
        Width = 285
        Height = 20
        Size.Values = (
          52.916666666666670000
          337.343750000000000000
          13.229166666666670000
          754.062500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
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
        VerticalAlignment = tlTop
        FontSize = 12
      end
      object QRDBText7: TQRDBText
        Left = 128
        Top = 29
        Width = 53
        Height = 16
        Size.Values = (
          42.333333333333330000
          338.666666666666700000
          76.729166666666670000
          140.229166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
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
        VerticalAlignment = tlTop
        FontSize = 9
      end
      object QRDBText8: TQRDBText
        Left = 126
        Top = 45
        Width = 49
        Height = 16
        Size.Values = (
          42.333333333333330000
          333.375000000000000000
          119.062500000000000000
          129.645833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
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
        VerticalAlignment = tlTop
        FontSize = 9
      end
      object QRDBText9: TQRDBText
        Left = 218
        Top = 45
        Width = 20
        Height = 16
        Size.Values = (
          42.333333333333330000
          576.791666666666700000
          119.062500000000000000
          52.916666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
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
        VerticalAlignment = tlTop
        FontSize = 9
      end
      object QRLabel14: TQRLabel
        Left = 436
        Top = 77
        Width = 299
        Height = 19
        Size.Values = (
          49.609375000000000000
          1154.244791666667000000
          205.052083333333300000
          790.442708333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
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
        VerticalAlignment = tlTop
        FontSize = 10
      end
    end
    object QRBand3: TQRBand
      Left = 38
      Top = 283
      Width = 740
      Height = 24
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        63.500000000000000000
        1957.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbDetail
      object QRDBText1: TQRDBText
        Left = 2
        Top = 1
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          5.291666666666667000
          2.645833333333333000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = qss_QueryDet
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
        VerticalAlignment = tlTop
        FontSize = 7
      end
      object QRDBText4: TQRDBText
        Left = 70
        Top = 1
        Width = 235
        Height = 17
        Size.Values = (
          44.979166666666670000
          185.208333333333300000
          2.645833333333333000
          621.770833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = qss_QueryDet
        DataField = 'NOMBRE'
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
        VerticalAlignment = tlTop
        FontSize = 7
      end
      object QRDBText5: TQRDBText
        Left = 310
        Top = 1
        Width = 40
        Height = 17
        Size.Values = (
          44.979166666666670000
          820.208333333333300000
          2.645833333333333000
          105.833333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = qss_QueryDet
        DataField = 'ID_MESA'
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
        VerticalAlignment = tlTop
        FontSize = 7
      end
      object QRDBText2: TQRDBText
        Left = 355
        Top = 1
        Width = 208
        Height = 17
        Size.Values = (
          44.979166666666670000
          939.270833333333300000
          2.645833333333333000
          550.333333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = qss_QueryDet
        DataField = 'DESCRIPCION'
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
        VerticalAlignment = tlTop
        FontSize = 7
      end
      object QRDBText3: TQRDBText
        Left = 612
        Top = 1
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          1619.250000000000000000
          2.645833333333333000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = qss_QueryDet
        DataField = 'totprecio'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#0.00'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 7
      end
      object QRDBText10: TQRDBText
        Left = 680
        Top = 1
        Width = 55
        Height = 17
        Size.Values = (
          44.979166666666670000
          1799.166666666667000000
          2.645833333333333000
          145.520833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = qss_QueryDet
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
        VerticalAlignment = tlTop
        FontSize = 7
      end
      object QRDBText11: TQRDBText
        Left = 568
        Top = 1
        Width = 40
        Height = 17
        Size.Values = (
          44.979166666666670000
          1502.833333333333000000
          2.645833333333333000
          105.833333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = qss_QueryDet
        DataField = 'totalcant'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#0.00'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 7
      end
    end
    object QRBand4: TQRBand
      Left = 38
      Top = 307
      Width = 740
      Height = 75
      AlignToBottom = False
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
        Left = 535
        Top = 30
        Width = 33
        Height = 17
        Size.Values = (
          44.979166666666670000
          1415.520833333333000000
          79.375000000000000000
          87.312500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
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
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRExpr1: TQRExpr
        Left = 575
        Top = 30
        Width = 105
        Height = 17
        Size.Values = (
          44.979166666666670000
          1521.354166666667000000
          79.375000000000000000
          277.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        ResetAfterPrint = False
        Transparent = False
        Expression = 'sum(totprecio)'
        Mask = '#,0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
    end
    object QRGroup1: TQRGroup
      Left = 38
      Top = 193
      Width = 740
      Height = 90
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      Frame.Style = psInsideFrame
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        238.125000000000000000
        1957.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'Query1.Id_transferencia'
      FooterBand = QRBand4
      Master = QuickRep1
      ReprintOnNewPage = False
      object QRLabel12: TQRLabel
        Left = 6
        Top = 68
        Width = 35
        Height = 16
        Size.Values = (
          42.333333333333330000
          15.875000000000000000
          179.916666666666700000
          92.604166666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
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
        VerticalAlignment = tlTop
        FontSize = 9
      end
      object QRLabel13: TQRLabel
        Left = 72
        Top = 68
        Width = 67
        Height = 17
        Size.Values = (
          44.979166666666670000
          190.500000000000000000
          179.916666666666700000
          177.270833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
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
        VerticalAlignment = tlTop
        FontSize = 9
      end
      object QRLabel15: TQRLabel
        Left = 355
        Top = 68
        Width = 53
        Height = 17
        Size.Values = (
          44.979166666666670000
          939.270833333333300000
          179.916666666666700000
          140.229166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Producto'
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
        VerticalAlignment = tlTop
        FontSize = 9
      end
      object lblfiltro1: TQRLabel
        Left = 5
        Top = 5
        Width = 596
        Height = 19
        Size.Values = (
          49.609375000000000000
          13.229166666666670000
          13.229166666666670000
          1577.578125000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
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
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel10: TQRLabel
        Left = 310
        Top = 68
        Width = 40
        Height = 17
        Size.Values = (
          44.979166666666670000
          820.208333333333300000
          179.916666666666700000
          105.833333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Mesa'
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
        VerticalAlignment = tlTop
        FontSize = 9
      end
      object QRLabel21: TQRLabel
        Left = 612
        Top = 68
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          1619.250000000000000000
          179.916666666666700000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Total'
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
        VerticalAlignment = tlTop
        FontSize = 9
      end
      object QRLabel4: TQRLabel
        Left = 680
        Top = 68
        Width = 55
        Height = 17
        Size.Values = (
          44.979166666666670000
          1799.166666666667000000
          179.916666666666700000
          145.520833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Nro. Folio'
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
        VerticalAlignment = tlTop
        FontSize = 9
      end
      object lblfiltro2: TQRLabel
        Left = 4
        Top = 26
        Width = 596
        Height = 19
        Size.Values = (
          49.609375000000000000
          9.921875000000000000
          69.453125000000000000
          1577.578125000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Fiktro2'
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
      object QRLabel5: TQRLabel
        Left = 568
        Top = 68
        Width = 40
        Height = 17
        Size.Values = (
          44.979166666666670000
          1502.833333333333000000
          179.916666666666700000
          105.833333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Cant.'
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
        VerticalAlignment = tlTop
        FontSize = 9
      end
    end
    object QRBand2: TQRBand
      Left = 38
      Top = 159
      Width = 740
      Height = 34
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        89.958333333333330000
        1957.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbColumnHeader
    end
    object QRBand5: TQRBand
      Left = 38
      Top = 382
      Width = 740
      Height = 130
      AlignToBottom = False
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
        Left = 116
        Top = 102
        Width = 68
        Height = 19
        Size.Values = (
          50.270833333333330000
          306.916666666666700000
          269.875000000000000000
          179.916666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        Data = qrsDateTime
        Text = ''
        Transparent = False
        ExportAs = exptText
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object Pnumber: TQRSysData
        Left = 682
        Top = 102
        Width = 46
        Height = 17
        Size.Values = (
          44.979166666666670000
          1804.458333333333000000
          269.875000000000000000
          121.708333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        Color = clWhite
        Data = qrsPageNumber
        Text = ''
        Transparent = False
        ExportAs = exptText
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel1: TQRLabel
        Left = 670
        Top = 102
        Width = 32
        Height = 17
        Size.Values = (
          44.979166666666670000
          1772.708333333333000000
          269.875000000000000000
          84.666666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Pag.:'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel3: TQRLabel
        Left = 6
        Top = 102
        Width = 101
        Height = 17
        Size.Values = (
          44.979166666666670000
          15.875000000000000000
          269.875000000000000000
          267.229166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Fecha Impresi'#243'n:'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRSysData1: TQRSysData
        Left = 310
        Top = 102
        Width = 72
        Height = 17
        Size.Values = (
          44.979166666666670000
          820.208333333333300000
          269.875000000000000000
          190.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        Data = qrsReportTitle
        Text = ''
        Transparent = False
        ExportAs = exptText
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel37: TQRLabel
        Left = 30
        Top = 60
        Width = 204
        Height = 20
        Size.Values = (
          52.916666666666670000
          79.375000000000000000
          158.750000000000000000
          539.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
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
        VerticalAlignment = tlTop
        FontSize = 12
      end
      object QRLabel34: TQRLabel
        Left = 57
        Top = 80
        Width = 148
        Height = 17
        Size.Values = (
          44.979166666666670000
          150.812500000000000000
          211.666666666666700000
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
      object QRLabel35: TQRLabel
        Left = 541
        Top = 80
        Width = 123
        Height = 17
        Size.Values = (
          44.979166666666670000
          1431.395833333333000000
          211.666666666666700000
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
        Left = 499
        Top = 60
        Width = 204
        Height = 20
        Size.Values = (
          52.916666666666670000
          1320.270833333333000000
          158.750000000000000000
          539.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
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
        VerticalAlignment = tlTop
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
      '  dbo.mesahist.NUMERO_FOLIO,'
      '  dbo.mesahist.ID_CLIENTE,'
      'dbo.mesahist.NUMERO,'
      '  dbo.clientes.NOMBRE,'
      '  dbo.clientes.RUT,'
      '  dbo.ventahist.FECHA,'
      'dbo.ventahist.CENTROINGRESO,'
      'dbo.ventahist.ID_BODEGA,'
      'dbo.ventahist.ID_PEDIDOPADRE,'
      'dbo.ventahist.ID_PERIODOATENCION,'
      'Format(dbo.ventahist.HORA,'#39'hh:mm:ss'#39') as hora,'
      'dbo.ventahist.ID_OPERADOR,'
      '  dbo.ventahist.PRECIOUNIT,'
      ' dbo.ventahist.CANTIDAD,'
      '  dbo.ventahist.ID_PRODUCTO,'
      '  dbo.producto.DESCRIPCION,'
      ' dbo.ventahist.ID_MESA,'
      'dbo.ventahist.cantidad,'
      'count(dbo.ventahist.CANTIDAD) as totalcant,'
      
        'sum(dbo.ventahist.PRECIOUNIT*dbo.ventahist.cantidad) as totpreci' +
        'o'
      ''
      'FROM'
      '  dbo.ventahist'
      
        '  LEFT OUTER JOIN dbo.mesahist ON (dbo.ventahist.ID_MESA = dbo.m' +
        'esahist.ID_MESA)'
      
        '  LEFT OUTER JOIN dbo.clientes ON (dbo.mesahist.ID_CLIENTE = dbo' +
        '.clientes.id_cliente)'
      
        '  LEFT OUTER JOIN dbo.producto ON (dbo.ventahist.ID_PRODUCTO = d' +
        'bo.producto.ID_PRODUCTO)'
      'group by '
      'dbo.mesahist.NUMERO_FOLIO,'
      '  dbo.mesahist.ID_CLIENTE,'
      'dbo.mesahist.NUMERO,'
      '  dbo.clientes.NOMBRE,'
      '  dbo.clientes.RUT,'
      '  dbo.ventahist.FECHA,'
      'dbo.ventahist.CENTROINGRESO,'
      'dbo.ventahist.ID_BODEGA,'
      'dbo.ventahist.ID_PEDIDOPADRE,'
      'dbo.ventahist.ID_PERIODOATENCION,'
      'dbo.ventahist.ID_PRODUCTO,'
      'Format(dbo.ventahist.HORA,'#39'hh:mm:ss'#39') ,'
      'dbo.ventahist.ID_OPERADOR,'
      '  dbo.ventahist.PRECIOUNIT,'
      ' dbo.ventahist.CANTIDAD,'
      '  dbo.ventahist.ID_PRODUCTO,'
      '  dbo.producto.DESCRIPCION,'
      ' dbo.ventahist.ID_MESA,'
      'dbo.ventahist.cantidad')
    Left = 24
    Top = 176
    object qss_QueryDetNUMERO_FOLIO: TIntegerField
      FieldName = 'NUMERO_FOLIO'
    end
    object qss_QueryDetID_CLIENTE: TIntegerField
      FieldName = 'ID_CLIENTE'
    end
    object qss_QueryDetNUMERO: TIntegerField
      FieldName = 'NUMERO'
    end
    object qss_QueryDetNOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Size = 250
    end
    object qss_QueryDetRUT: TWideStringField
      FieldName = 'RUT'
      Size = 9
    end
    object qss_QueryDetFECHA: TDateField
      FieldName = 'FECHA'
    end
    object qss_QueryDetCENTROINGRESO: TIntegerField
      FieldName = 'CENTROINGRESO'
    end
    object qss_QueryDetID_BODEGA: TIntegerField
      FieldName = 'ID_BODEGA'
    end
    object qss_QueryDetID_PEDIDOPADRE: TIntegerField
      FieldName = 'ID_PEDIDOPADRE'
    end
    object qss_QueryDetID_PERIODOATENCION: TIntegerField
      FieldName = 'ID_PERIODOATENCION'
    end
    object qss_QueryDethora: TWideStringField
      FieldName = 'hora'
      ReadOnly = True
      Size = 4000
    end
    object qss_QueryDetID_OPERADOR: TIntegerField
      FieldName = 'ID_OPERADOR'
    end
    object qss_QueryDetPRECIOUNIT: TFloatField
      FieldName = 'PRECIOUNIT'
    end
    object qss_QueryDetCANTIDAD: TBCDField
      FieldName = 'CANTIDAD'
      Precision = 12
      Size = 3
    end
    object qss_QueryDetID_PRODUCTO: TIntegerField
      FieldName = 'ID_PRODUCTO'
    end
    object qss_QueryDetDESCRIPCION: TWideStringField
      FieldName = 'DESCRIPCION'
      Size = 200
    end
    object qss_QueryDetID_MESA: TIntegerField
      FieldName = 'ID_MESA'
    end
    object qss_QueryDettotalcant: TIntegerField
      FieldName = 'totalcant'
      ReadOnly = True
    end
    object qss_QueryDettotprecio: TFloatField
      FieldName = 'totprecio'
      ReadOnly = True
    end
  end
end
