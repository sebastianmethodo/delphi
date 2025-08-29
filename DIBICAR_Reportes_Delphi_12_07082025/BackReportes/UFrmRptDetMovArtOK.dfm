object FrmRptDetMovArtOK: TFrmRptDetMovArtOK
  Left = 43
  Top = 109
  Caption = 'FrmRptDetMovArt Corregido'
  ClientHeight = 633
  ClientWidth = 1082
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
  object QR: TQuickRep
    Left = 8
    Top = 5
    Width = 1056
    Height = 816
    DataSet = Query1
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Arial'
    Font.Style = []
    Functions.Strings = (
      'PAGENUMBER'
      'COLUMNNUMBER'
      'REPORTTITLE'
      'B1')
    Functions.DATA = (
      '0'
      '0'
      #39#39
      '')
    Options = [FirstPageHeader, LastPageFooter]
    Page.Columns = 1
    Page.Orientation = poLandscape
    Page.PaperSize = Letter
    Page.Continuous = False
    Page.Values = (
      100.000000000000000000
      2159.000000000000000000
      100.000000000000000000
      2794.000000000000000000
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
    PrintIfEmpty = False
    ReportTitle = 'Detalle de Movimientos Corregidos'
    SnapToGrid = True
    Units = Native
    Zoom = 100
    PrevFormStyle = fsNormal
    PreviewInitialState = wsMaximized
    PrevInitialZoom = qrZoomToFit
    PreviewDefaultSaveType = stQRP
    PreviewLeft = 0
    PreviewTop = 0
    object QRBand4: TQRBand
      Left = 38
      Top = 252
      Width = 980
      Height = 16
      Frame.DrawTop = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ForceNewColumn = False
      ForceNewPage = False
      ParentFont = False
      Size.Values = (
        42.333333333333330000
        2592.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbDetail
      object QRExpr12: TQRExpr
        Left = 89
        Top = 0
        Width = 25
        Height = 16
        Size.Values = (
          42.333333333333300000
          235.479166666667000000
          0.000000000000000000
          66.145833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'Query1.id_articulo'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 7
      end
      object QRExpr13: TQRExpr
        Left = 117
        Top = 0
        Width = 111
        Height = 16
        Size.Values = (
          42.333333333333330000
          309.562500000000000000
          0.000000000000000000
          293.687500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'Query1.nombre'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 7
      end
      object QRExpr16: TQRExpr
        Left = 682
        Top = 0
        Width = 45
        Height = 16
        Size.Values = (
          42.333333333333330000
          1804.458333333333000000
          0.000000000000000000
          119.062500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'Query1.ENTRADA'
        Mask = '#,0.00'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 7
      end
      object QRExpr17: TQRExpr
        Left = 753
        Top = 0
        Width = 45
        Height = 16
        Size.Values = (
          42.333333333333330000
          1992.312500000000000000
          0.000000000000000000
          119.062500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'Query1.SALIDA'
        Mask = '#,0.00'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 7
      end
      object QRExpr1: TQRExpr
        Left = 547
        Top = 0
        Width = 14
        Height = 16
        Size.Values = (
          42.333333333333330000
          1447.270833333333000000
          0.000000000000000000
          37.041666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'IF(Query1.mov=-1,'#39'(-)'#39','#39'(+)'#39')'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 7
      end
      object QRExpr2: TQRExpr
        Left = 920
        Top = 0
        Width = 57
        Height = 17
        Size.Values = (
          44.979166666666670000
          2434.166666666667000000
          0.000000000000000000
          150.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'Query1.NUEVOCPP'
        Mask = '#,0.00'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 7
      end
      object QRExpr7: TQRExpr
        Left = 394
        Top = 0
        Width = 143
        Height = 16
        Size.Values = (
          42.333333333333330000
          1042.458333333333000000
          0.000000000000000000
          378.354166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = False
        Expression = 'Query1.TIPOREGISTRO'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 7
      end
      object QRExpr8: TQRExpr
        Left = 272
        Top = 0
        Width = 116
        Height = 16
        Size.Values = (
          42.333333333333330000
          719.666666666666700000
          0.000000000000000000
          306.916666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = False
        Expression = 'Query1.NOMBODEGA'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 7
      end
      object QRExpr19: TQRExpr
        Left = 233
        Top = 0
        Width = 25
        Height = 17
        Size.Values = (
          44.979166666666670000
          616.479166666666700000
          0.000000000000000000
          66.145833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'Query1.abrev'
        Mask = '#,0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 7
      end
      object QRExpr20: TQRExpr
        Left = 0
        Top = 0
        Width = 30
        Height = 16
        Size.Values = (
          42.333333333333300000
          0.000000000000000000
          0.000000000000000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'Query1.id_mov'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 7
      end
      object QRExpr21: TQRExpr
        Left = 36
        Top = 0
        Width = 48
        Height = 16
        Size.Values = (
          42.333333333333300000
          95.250000000000000000
          0.000000000000000000
          127.000000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'Query1.fecha'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 7
      end
      object QRExpr18: TQRExpr
        Left = 572
        Top = 0
        Width = 52
        Height = 16
        Size.Values = (
          42.333333333333330000
          1513.416666666667000000
          0.000000000000000000
          137.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'Query1.Preciounit * (1+(Query1.impuesto2/100))'
        Mask = '#,0.00'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 7
      end
      object QRExpr22: TQRExpr
        Left = 848
        Top = 0
        Width = 53
        Height = 16
        Size.Values = (
          42.333333333333330000
          2243.666666666667000000
          0.000000000000000000
          140.229166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'Query1.NUEVOSTOCK'
        Mask = '#,0.00'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 7
      end
    end
    object QRBand1: TQRBand
      Left = 38
      Top = 38
      Width = 980
      Height = 94
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ForceNewColumn = False
      ForceNewPage = False
      ParentFont = False
      Size.Values = (
        248.708333333333300000
        2592.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageHeader
      object QRLabel1: TQRLabel
        Left = 592
        Top = 2
        Width = 383
        Height = 30
        Size.Values = (
          79.375000000000000000
          1566.333333333333000000
          5.291666666666667000
          1013.354166666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Detalle Movimientos Art'#237'culo Corregido'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -19
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 14
      end
      object QRDBImage1: TQRDBImage
        Left = 4
        Top = 4
        Width = 101
        Height = 77
        Size.Values = (
          205.052083333333000000
          9.921875000000000000
          9.921875000000000000
          267.890625000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        DataField = 'Logo'
        DataSet = Table1
        Stretch = True
      end
      object QRDBText7: TQRDBText
        Left = 120
        Top = 16
        Width = 62
        Height = 20
        Size.Values = (
          52.916666666666670000
          317.500000000000000000
          42.333333333333330000
          164.041666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Table1
        DataField = 'Nombre'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 12
      end
      object QRDBText8: TQRDBText
        Left = 120
        Top = 40
        Width = 53
        Height = 16
        Size.Values = (
          42.333333333333330000
          317.500000000000000000
          105.833333333333300000
          140.229166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Table1
        DataField = 'Direccion'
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
      object QRDBText9: TQRDBText
        Left = 120
        Top = 56
        Width = 49
        Height = 16
        Size.Values = (
          42.333333333333330000
          317.500000000000000000
          148.166666666666700000
          129.645833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Table1
        DataField = 'Telefono'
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
        Left = 211
        Top = 56
        Width = 20
        Height = 16
        Size.Values = (
          42.333333333333330000
          558.270833333333300000
          148.166666666666700000
          52.916666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Table1
        DataField = 'Fax'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 9
      end
      object fecha: TQRLabel
        Left = 935
        Top = 54
        Width = 40
        Height = 19
        Size.Values = (
          50.270833333333330000
          2473.854166666667000000
          142.875000000000000000
          105.833333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        Caption = 'fecha'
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
        FontSize = 11
      end
      object lbod: TQRLabel
        Left = 947
        Top = 34
        Width = 28
        Height = 24
        Size.Values = (
          63.500000000000000000
          2505.604166666667000000
          89.958333333333330000
          74.083333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        Caption = 'bod'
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
        FontSize = 11
      end
      object fl: TQRLabel
        Left = 935
        Top = 71
        Width = 40
        Height = 19
        Size.Values = (
          50.270833333333330000
          2473.854166666667000000
          187.854166666666700000
          105.833333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        Caption = 'fecha'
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
        FontSize = 11
      end
    end
    object QRBand2: TQRBand
      Left = 38
      Top = 331
      Width = 980
      Height = 24
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        63.500000000000000000
        2592.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageFooter
      object QRLabel8: TQRLabel
        Left = 1
        Top = 0
        Width = 101
        Height = 18
        Size.Values = (
          47.625000000000000000
          2.645833333333333000
          0.000000000000000000
          267.229166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Fecha Impresi'#243'n:'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRSysData2: TQRSysData
        Left = 110
        Top = 0
        Width = 68
        Height = 18
        Size.Values = (
          47.625000000000000000
          291.041666666666700000
          0.000000000000000000
          179.916666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        Data = qrsDateTime
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Text = ''
        Transparent = True
        ExportAs = exptText
        FontSize = 10
      end
      object QRSysData3: TQRSysData
        Left = 444
        Top = 0
        Width = 72
        Height = 18
        Size.Values = (
          47.625000000000000000
          1174.750000000000000000
          0.000000000000000000
          190.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taCenter
        AlignToBand = False
        Color = clWhite
        Data = qrsReportTitle
        Text = ''
        Transparent = True
        ExportAs = exptText
        FontSize = 10
      end
      object QRSysData4: TQRSysData
        Left = 929
        Top = 0
        Width = 46
        Height = 17
        Size.Values = (
          44.979166666666700000
          2457.979166666670000000
          0.000000000000000000
          121.708333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        Data = qrsPageNumber
        Text = ''
        Transparent = False
        ExportAs = exptText
        FontSize = 10
      end
      object Pag: TQRLabel
        Left = 884
        Top = 0
        Width = 28
        Height = 18
        Size.Values = (
          47.625000000000000000
          2338.916666666667000000
          0.000000000000000000
          74.083333333333330000)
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
    end
    object QRBand3: TQRBand
      Left = 38
      Top = 132
      Width = 980
      Height = 44
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        116.416666666666700000
        2592.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbColumnHeader
    end
    object ga: TQRGroup
      Left = 38
      Top = 176
      Width = 980
      Height = 21
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      Color = clSilver
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        55.562500000000000000
        2592.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'Query1.id_grupoMAyor'
      FooterBand = fgm
      Master = QR
      ReprintOnNewPage = False
      object QRExpr14: TQRExpr
        Left = 1
        Top = 1
        Width = 121
        Height = 17
        Size.Values = (
          46.302083333333300000
          3.307291666666670000
          3.307291666666670000
          320.807291666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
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
        Transparent = True
        Expression = 'Query1.NOMGRUPOMAYOR'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
    end
    object fga: TQRBand
      Left = 38
      Top = 268
      Width = 980
      Height = 21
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
        55.562500000000000000
        2592.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRExpr10: TQRExpr
        Left = 682
        Top = 1
        Width = 45
        Height = 16
        Size.Values = (
          42.333333333333330000
          1804.458333333333000000
          2.645833333333333000
          119.062500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'sum(Query1.ENTRADA)'
        Mask = '#,0.00'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 7
      end
      object QRExpr15: TQRExpr
        Left = 753
        Top = 1
        Width = 45
        Height = 16
        Size.Values = (
          42.333333333333330000
          1992.312500000000000000
          2.645833333333333000
          119.062500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'sum(Query1.SALIDA)'
        Mask = '#,0.00'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 7
      end
    end
    object QRGroup1: TQRGroup
      Left = 38
      Top = 197
      Width = 980
      Height = 21
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      Color = clInfoBk
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        55.562500000000000000
        2592.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'Query1.id_GMayor_art'
      FooterBand = fgma
      Master = QR
      ReprintOnNewPage = False
      object QRExpr11: TQRExpr
        Left = 1
        Top = 1
        Width = 121
        Height = 17
        Size.Values = (
          46.302083333333300000
          3.307291666666670000
          3.307291666666670000
          320.807291666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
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
        Transparent = True
        Expression = 'Query1.NOMGMAYORART'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
    end
    object QRGroup2: TQRGroup
      Left = 38
      Top = 218
      Width = 980
      Height = 34
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Arial'
      Font.Style = []
      ForceNewColumn = False
      ForceNewPage = False
      ParentFont = False
      Size.Values = (
        89.958333333333330000
        2592.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'Query1.id_grupo'
      FooterBand = fga
      Master = QR
      ReprintOnNewPage = True
      object QRExpr9: TQRExpr
        Left = 1
        Top = 1
        Width = 112
        Height = 17
        Size.Values = (
          44.979166666666700000
          2.645833333333330000
          2.645833333333330000
          296.333333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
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
        Expression = 'Query1.NOMGRUPOARTICULO'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel13: TQRLabel
        Left = 273
        Top = 1
        Width = 116
        Height = 17
        Size.Values = (
          44.979166666666670000
          722.312500000000000000
          2.645833333333333000
          306.916666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Bodega'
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
        FontSize = 8
      end
      object QRLabel14: TQRLabel
        Left = 394
        Top = 1
        Width = 143
        Height = 17
        Size.Values = (
          44.979166666666670000
          1042.458333333333000000
          2.645833333333333000
          378.354166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Tipo Mov'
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
        FontSize = 8
      end
      object QRLabel4: TQRLabel
        Left = 548
        Top = 1
        Width = 15
        Height = 17
        Size.Values = (
          44.979166666666670000
          1449.916666666667000000
          2.645833333333333000
          39.687500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'M'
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
        FontSize = 8
      end
      object QRLabel5: TQRLabel
        Left = 682
        Top = 1
        Width = 45
        Height = 17
        Size.Values = (
          44.979166666666670000
          1804.458333333333000000
          2.645833333333333000
          119.062500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Entrada'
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
        FontSize = 8
      end
      object QRLabel6: TQRLabel
        Left = 753
        Top = 1
        Width = 45
        Height = 17
        Size.Values = (
          44.979166666666670000
          1992.312500000000000000
          2.645833333333333000
          119.062500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Salida'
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
        FontSize = 8
      end
      object QRLabel9: TQRLabel
        Left = 920
        Top = 1
        Width = 57
        Height = 28
        Size.Values = (
          74.083333333333330000
          2434.166666666667000000
          2.645833333333333000
          150.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Costo Actual [R]'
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
        FontSize = 8
      end
      object QRLabel2: TQRLabel
        Left = 234
        Top = 1
        Width = 27
        Height = 17
        Size.Values = (
          44.979166666666670000
          619.125000000000000000
          2.645833333333333000
          71.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'Unid'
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
        FontSize = 8
      end
      object QRLabel3: TQRLabel
        Left = 117
        Top = 1
        Width = 111
        Height = 17
        Size.Values = (
          44.979166666666670000
          309.562500000000000000
          2.645833333333333000
          293.687500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Articulo'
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
        FontSize = 8
      end
      object QRLabel15: TQRLabel
        Left = 572
        Top = 1
        Width = 52
        Height = 29
        Size.Values = (
          76.729166666666670000
          1513.416666666667000000
          2.645833333333333000
          137.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Costo Unitario'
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
        FontSize = 8
      end
      object QRLabel16: TQRLabel
        Left = 848
        Top = 1
        Width = 53
        Height = 28
        Size.Values = (
          74.083333333333330000
          2243.666666666667000000
          2.645833333333333000
          140.229166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Stock Total [R]'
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
        FontSize = 8
      end
    end
    object fgma: TQRBand
      Left = 38
      Top = 289
      Width = 980
      Height = 21
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      Color = clInfoBk
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        55.562500000000000000
        2592.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
    end
    object fgm: TQRBand
      Left = 38
      Top = 310
      Width = 980
      Height = 21
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      Color = clSilver
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        55.562500000000000000
        2592.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
    end
  end
  object Query1: TQuery
    DatabaseName = 'BDPos'
    FilterOptions = [foCaseInsensitive]
    SQL.Strings = (
      
        'select DM.id_mov,M.fecha,M.tipo,DM.id_articulo,DM.cant,DM.mov,DM' +
        '.preciounit, if (DM.mov<0,0,DM.cant)  as ENTRADA,if (DM.mov<0,DM' +
        '.cant,0) as SALIDA, DM.id_bodega,if (DM.cpp_recalculado is null,' +
        'DM.costounit, DM.cpp_recalculado) as NUEVOCPP,  if (DM.stock_tot' +
        'al_oculto is null, DM.enstock,DM.stock_total_oculto) as NUEVOSTO' +
        'CK,  A.nombre, A.impuesto2,CU.id_unid_inventario, U.abrev, B.nom' +
        'bre as NOMBODEGA, GA.nombre as NOMGRUPOARTICULO, GM.nombre as NO' +
        'MGRUPOMAYOR, GMA.nombre as NOMGMAYORART, TR.nombre as TIPOREGIST' +
        'RO  from detmovart DM, articulo A, bodega B, conversion_unid CU,' +
        ' unidad U, movart M,  grupo_articulos GA, grupomayor GM, gmayor_' +
        'art GMA, tipo_registro TR  where DM.id_articulo=A.id_articulo an' +
        'd DM.id_bodega=B.id_bodega and A.id_articulo=CU.id_articulo  and' +
        ' CU.id_unid_inventario=U.id_unidad and DM.id_mov=M.id_mov  and D' +
        'M.borigen not like "[E]%"  and A.id_grupo=GA.id_grupo and GA.id_' +
        'grupomayor=GM.id_grupomayor  and GA.id_gmayor_art=GMA.id_gmayor_' +
        'art and M.tipo=TR.id_tipo_registro  and DM.id_articulo=12  and M' +
        '.fecha>="2009-10-01" and M.fecha <="2009-10-08"  order by GM.id_' +
        'grupomayor, GMA.id_gmayor_art, GA.id_grupo, DM.id_mov,DM.id_detm' +
        'ovart,A.nombre')
    Left = 135
    Top = 12
    object Query1id_mov: TIntegerField
      FieldName = 'id_mov'
    end
    object Query1fecha: TDateField
      FieldName = 'fecha'
    end
    object Query1tipo: TIntegerField
      FieldName = 'tipo'
    end
    object Query1id_articulo: TIntegerField
      FieldName = 'id_articulo'
    end
    object Query1cant: TFloatField
      FieldName = 'cant'
    end
    object Query1mov: TIntegerField
      FieldName = 'mov'
    end
    object Query1preciounit: TFloatField
      FieldName = 'preciounit'
    end
    object Query1ENTRADA: TFloatField
      FieldName = 'ENTRADA'
    end
    object Query1SALIDA: TFloatField
      FieldName = 'SALIDA'
    end
    object Query1id_bodega: TIntegerField
      FieldName = 'id_bodega'
    end
    object Query1NUEVOCPP: TFloatField
      FieldName = 'NUEVOCPP'
    end
    object Query1NUEVOSTOCK: TFloatField
      FieldName = 'NUEVOSTOCK'
    end
    object Query1nombre: TStringField
      FieldName = 'nombre'
      Size = 40
    end
    object Query1impuesto2: TFloatField
      FieldName = 'impuesto2'
    end
    object Query1id_unid_inventario: TIntegerField
      FieldName = 'id_unid_inventario'
    end
    object Query1abrev: TStringField
      FieldName = 'abrev'
      Size = 5
    end
    object Query1NOMBODEGA: TStringField
      FieldName = 'NOMBODEGA'
      Size = 25
    end
    object Query1NOMGRUPOARTICULO: TStringField
      FieldName = 'NOMGRUPOARTICULO'
      Size = 50
    end
    object Query1NOMGRUPOMAYOR: TStringField
      FieldName = 'NOMGRUPOMAYOR'
      Size = 50
    end
    object Query1NOMGMAYORART: TStringField
      FieldName = 'NOMGMAYORART'
      Size = 50
    end
    object Query1TIPOREGISTRO: TStringField
      FieldName = 'TIPOREGISTRO'
      Size = 50
    end
  end
  object Table1: TTable
    Active = True
    DatabaseName = 'BDPos'
    DefaultIndex = False
    TableName = 'conf_sistema'
    Left = 175
    Top = 8
    object Table1Id_Conf: TAutoIncField
      FieldName = 'Id_Conf'
    end
    object Table1Rut: TStringField
      FieldName = 'Rut'
      Size = 12
    end
    object Table1Nombre: TStringField
      FieldName = 'Nombre'
      Size = 50
    end
    object Table1Direccion: TStringField
      FieldName = 'Direccion'
      Size = 100
    end
    object Table1Telefono: TStringField
      FieldName = 'Telefono'
    end
    object Table1Fax: TStringField
      FieldName = 'Fax'
    end
    object Table1Email: TStringField
      FieldName = 'Email'
    end
    object Table1Logo: TGraphicField
      FieldName = 'Logo'
      BlobType = ftGraphic
      Size = 1
    end
    object Table1RutContacto: TStringField
      FieldName = 'RutContacto'
      Size = 12
    end
    object Table1Contacto: TStringField
      FieldName = 'Contacto'
      Size = 50
    end
    object Table1Tel_contacto: TStringField
      FieldName = 'Tel_contacto'
      Size = 15
    end
    object Table1Observacion: TStringField
      FieldName = 'Observacion'
      Size = 100
    end
    object Table1DiaFiscal: TDateField
      FieldName = 'DiaFiscal'
    end
  end
end
