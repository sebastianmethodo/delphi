object frmRepComparaOC: TfrmRepComparaOC
  Left = 245
  Top = 163
  Caption = 'Reporte Consumo'
  ClientHeight = 735
  ClientWidth = 848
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
  object id_mov: TEdit
    Left = 8
    Top = 8
    Width = 57
    Height = 21
    TabOrder = 0
    Text = 'id_mov'
  end
  object ReporteConsumo: TQuickRep
    Left = 8
    Top = 48
    Width = 816
    Height = 1056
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
    Units = Native
    Zoom = 100
    PrevFormStyle = fsNormal
    PreviewInitialState = wsNormal
    PrevInitialZoom = qrZoomToFit
    PreviewDefaultSaveType = stQRP
    PreviewLeft = 0
    PreviewTop = 0
    object QRBand1: TQRBand
      Left = 38
      Top = 38
      Width = 740
      Height = 131
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        346.604166666666700000
        1957.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbTitle
      object QRLabel1: TQRLabel
        Left = 110
        Top = 18
        Width = 485
        Height = 33
        Size.Values = (
          87.312500000000000000
          291.041666666666700000
          47.625000000000000000
          1283.229166666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Reporte Comparaci'#243'n OC vs Factura'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -27
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 20
      end
      object QRDBImage1: TQRDBImage
        Left = 7
        Top = 8
        Width = 78
        Height = 82
        Size.Values = (
          216.958333333333300000
          18.520833333333330000
          21.166666666666670000
          206.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        DataField = 'LOGO'
        DataSet = Table1
        Stretch = True
      end
      object QRLabelFecha: TQRLabel
        Left = 549
        Top = 57
        Width = 115
        Height = 17
        Size.Values = (
          44.979166666666670000
          1452.562500000000000000
          150.812500000000000000
          304.270833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'fecha'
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
      object QRLabelhora: TQRLabel
        Left = 549
        Top = 80
        Width = 115
        Height = 17
        Size.Values = (
          44.979166666666670000
          1452.562500000000000000
          211.666666666666700000
          304.270833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'hora'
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
      object QRLabel11: TQRLabel
        Left = 477
        Top = 57
        Width = 52
        Height = 17
        Size.Values = (
          44.979166666666670000
          1262.062500000000000000
          150.812500000000000000
          137.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'FECHA:'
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
      object QRLabel12: TQRLabel
        Left = 483
        Top = 80
        Width = 46
        Height = 17
        Size.Values = (
          44.979166666666670000
          1277.937500000000000000
          211.666666666666700000
          121.708333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'HORA:'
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
    object QRBand2: TQRBand
      Left = 38
      Top = 169
      Width = 740
      Height = 16
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      LinkBand = QRBand3
      Size.Values = (
        42.333333333333340000
        1957.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbColumnHeader
    end
    object QRBand3: TQRBand
      Left = 38
      Top = 337
      Width = 740
      Height = 25
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        66.145833333333340000
        1957.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbDetail
      object QRDBText1: TQRDBText
        Left = 4
        Top = 1
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          10.583333333333330000
          2.645833333333333000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = qSS_Query1
        DataField = 'id_articulo'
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
        FontSize = 8
      end
      object QRDBText2: TQRDBText
        Left = 75
        Top = 1
        Width = 254
        Height = 17
        Size.Values = (
          44.979166666666670000
          198.437500000000000000
          2.645833333333333000
          672.041666666666700000)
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
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRExpr2: TQRExpr
        Left = 460
        Top = 1
        Width = 71
        Height = 17
        Size.Values = (
          44.979166666666670000
          1217.083333333333000000
          2.645833333333333000
          187.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'qSS_Query1.CANT_OC- qSS_Query1.CANT_FACTURA'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRDBText17: TQRDBText
        Left = 329
        Top = 1
        Width = 50
        Height = 17
        Size.Values = (
          44.979166666666670000
          870.479166666666700000
          2.645833333333333000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = qSS_Query1
        DataField = 'CANT_OC'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0.00'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText3: TQRDBText
        Left = 381
        Top = 1
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666670000
          1008.062500000000000000
          2.645833333333333000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = qSS_Query1
        DataField = 'CANT_FACTURA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0.00'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText6: TQRDBText
        Left = 537
        Top = 1
        Width = 58
        Height = 17
        Size.Values = (
          44.979166666666670000
          1420.812500000000000000
          2.645833333333333000
          153.458333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = qSS_Query1
        DataField = 'PRECIO_OC'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0.00'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText8: TQRDBText
        Left = 589
        Top = 1
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666670000
          1558.395833333333000000
          2.645833333333333000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = qSS_Query1
        DataField = 'PRECIO_FACTURA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0.00'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRExpr1: TQRExpr
        Left = 667
        Top = 1
        Width = 71
        Height = 17
        Size.Values = (
          44.979166666666670000
          1764.770833333333000000
          2.645833333333333000
          187.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'qSS_Query1.PRECIO_OC- qSS_Query1.PRECIO_FACTURA'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object QRBand4: TQRBand
      Left = 38
      Top = 381
      Width = 740
      Height = 211
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        558.270833333333400000
        1957.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageFooter
      object QRSysData2: TQRSysData
        Left = 110
        Top = 184
        Width = 68
        Height = 18
        Size.Values = (
          47.625000000000000000
          291.041666666666700000
          486.833333333333300000
          179.916666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clSilver
        Data = qrsDateTime
        Text = ''
        Transparent = True
        ExportAs = exptText
        FontSize = 10
      end
      object QRLabel20: TQRLabel
        Left = 2
        Top = 184
        Width = 101
        Height = 18
        Size.Values = (
          47.625000000000000000
          5.291666666666667000
          486.833333333333300000
          267.229166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Fecha Impresi'#243'n:'
        Color = clSilver
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRSysData3: TQRSysData
        Left = 685
        Top = 185
        Width = 46
        Height = 17
        Size.Values = (
          44.979166666666670000
          1812.395833333333000000
          489.479166666666700000
          121.708333333333300000)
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
      object QRLabel21: TQRLabel
        Left = 655
        Top = 184
        Width = 28
        Height = 18
        Size.Values = (
          47.625000000000000000
          1733.020833333333000000
          486.833333333333300000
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
      object QRLabel27: TQRLabel
        Left = 56
        Top = 139
        Width = 163
        Height = 17
        Size.Values = (
          44.979166666666670000
          148.166666666666700000
          367.770833333333300000
          431.270833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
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
        FontSize = 10
      end
      object QRLabel38: TQRLabel
        Left = 37
        Top = 119
        Width = 204
        Height = 20
        Size.Values = (
          52.916666666666670000
          97.895833333333330000
          314.854166666666700000
          539.750000000000000000)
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
      object QRLabel37: TQRLabel
        Left = 268
        Top = 119
        Width = 204
        Height = 20
        Size.Values = (
          52.916666666666670000
          709.083333333333300000
          314.854166666666700000
          539.750000000000000000)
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
      object QRLabel34: TQRLabel
        Left = 296
        Top = 139
        Width = 148
        Height = 17
        Size.Values = (
          44.979166666666670000
          783.166666666666700000
          367.770833333333300000
          391.583333333333300000)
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
      object QRLabel35: TQRLabel
        Left = 549
        Top = 139
        Width = 123
        Height = 17
        Size.Values = (
          44.979166666666670000
          1452.562500000000000000
          367.770833333333300000
          325.437500000000000000)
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
        Left = 507
        Top = 119
        Width = 204
        Height = 20
        Size.Values = (
          52.916666666666670000
          1341.437500000000000000
          314.854166666666700000
          539.750000000000000000)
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
    object QRGroup1: TQRGroup
      Left = 38
      Top = 185
      Width = 740
      Height = 152
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        402.166666666666700000
        1957.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'qSS_Query1.ID_ORDEN'
      FooterBand = qrband5
      Master = ReporteConsumo
      ReprintOnNewPage = False
      object QRShape2: TQRShape
        Left = 3
        Top = 118
        Width = 734
        Height = 24
        Size.Values = (
          63.500000000000000000
          7.937500000000000000
          312.208333333333300000
          1942.041666666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLabel2: TQRLabel
        Left = 14
        Top = 11
        Width = 60
        Height = 17
        Size.Values = (
          44.979166666666670000
          37.041666666666670000
          29.104166666666670000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'NOrden:'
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
      object QRDBText4: TQRDBText
        Left = 105
        Top = 11
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          277.812500000000000000
          29.104166666666670000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = qSS_Query1
        DataField = 'NORDEN'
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
      object QRLabel5: TQRLabel
        Left = 14
        Top = 34
        Width = 71
        Height = 17
        Size.Values = (
          44.979166666666670000
          37.041666666666670000
          89.958333333333330000
          187.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'NFactura:'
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
      object QRDBText5: TQRDBText
        Left = 105
        Top = 34
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          277.812500000000000000
          89.958333333333330000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = qSS_Query1
        DataField = 'NFACTURA'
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
      object QRLabel8: TQRLabel
        Left = 14
        Top = 56
        Width = 85
        Height = 17
        Size.Values = (
          44.979166666666670000
          37.041666666666670000
          148.166666666666700000
          224.895833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Proveedor:'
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
      object QRDBText7: TQRDBText
        Left = 105
        Top = 56
        Width = 408
        Height = 17
        Size.Values = (
          44.979166666666670000
          277.812500000000000000
          148.166666666666700000
          1079.500000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = qSS_Query1
        DataField = 'PROVEEDOR'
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
      object QRLabel4: TQRLabel
        Left = 463
        Top = 121
        Width = 60
        Height = 17
        Size.Values = (
          44.979166666666670000
          1225.020833333333000000
          320.145833333333300000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Dif.'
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
        Left = 389
        Top = 121
        Width = 70
        Height = 17
        Size.Values = (
          44.979166666666670000
          1029.229166666667000000
          320.145833333333300000
          185.208333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Cant. Fact.'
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
      object QRLabel7: TQRLabel
        Left = 329
        Top = 121
        Width = 57
        Height = 17
        Size.Values = (
          44.979166666666670000
          870.479166666666700000
          320.145833333333300000
          150.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Cant. OC.'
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
        Left = 7
        Top = 121
        Width = 67
        Height = 17
        Size.Values = (
          44.979166666666670000
          18.520833333333330000
          320.145833333333300000
          177.270833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Art'#237'culo'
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
      object QRLabel13: TQRLabel
        Left = 190
        Top = 11
        Width = 99
        Height = 17
        Size.Values = (
          44.979166666666670000
          502.708333333333300000
          29.104166666666670000
          261.937500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Fecha Orden:'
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
      object QRDBText9: TQRDBText
        Left = 295
        Top = 11
        Width = 114
        Height = 17
        Size.Values = (
          44.979166666666670000
          780.520833333333300000
          29.104166666666670000
          301.625000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = qSS_Query1
        DataField = 'FECHA'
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
        Left = 295
        Top = 34
        Width = 114
        Height = 17
        Size.Values = (
          44.979166666666670000
          780.520833333333300000
          89.958333333333330000
          301.625000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = qSS_Query1
        DataField = 'FECHA_FACTURA'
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
      object QRLabel14: TQRLabel
        Left = 190
        Top = 34
        Width = 99
        Height = 17
        Size.Values = (
          44.979166666666670000
          502.708333333333300000
          89.958333333333330000
          261.937500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Fecha Factura:'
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
      object QRLabel6: TQRLabel
        Left = 675
        Top = 121
        Width = 60
        Height = 17
        Size.Values = (
          44.979166666666670000
          1785.937500000000000000
          320.145833333333300000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Dif.'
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
      object QRLabel10: TQRLabel
        Left = 597
        Top = 121
        Width = 75
        Height = 17
        Size.Values = (
          44.979166666666670000
          1579.562500000000000000
          320.145833333333300000
          198.437500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Precio. Fact.'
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
        Left = 533
        Top = 121
        Width = 62
        Height = 17
        Size.Values = (
          44.979166666666670000
          1410.229166666667000000
          320.145833333333300000
          164.041666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Precio. OC.'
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
        Left = 430
        Top = 11
        Width = 71
        Height = 17
        Size.Values = (
          44.979166666666670000
          1137.708333333333000000
          29.104166666666670000
          187.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Folio:'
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
      object QRDBText11: TQRDBText
        Left = 509
        Top = 11
        Width = 65
        Height = 17
        Size.Values = (
          44.979166666666670000
          1346.729166666667000000
          29.104166666666670000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = qSS_Query1
        DataField = 'FOLIO'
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
    object qrband5: TQRBand
      Left = 38
      Top = 362
      Width = 740
      Height = 19
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        50.270833333333330000
        1957.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRShape1: TQRShape
        Left = 2
        Top = 6
        Width = 734
        Height = 2
        Size.Values = (
          5.291666666666667000
          5.291666666666667000
          15.875000000000000000
          1942.041666666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Shape = qrsRectangle
        VertAdjust = 0
      end
    end
  end
  object qSS_Query1: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT '
      '  dbo.did.ID_DID,'
      '  dbo.did.ID_FACTURA,'
      '  dbo.did.ID_GUIA,'
      '  dbo.did.FECHA,'
      '  dbo.did.TOTAL,'
      '  dbo.did.ID_ORDEN,'
      '  dbo.did.FOLIO,'
      '  dbo.did.FECHA_FACTURA,'
      '  dbo.did.FECHA_GUIA,'
      '  dbo.detalle_did.ID_ARTICULO,'
      '  dbo.detalle_did.CANT_OC,'
      '  dbo.detalle_did.PRECIO_OC,'
      'dbo.detalle_did.PRECIO_FACTURA,'
      'dbo.detalle_did.PRECIO_GUIA,'
      '  dbo.detalle_did.PRECIOUNIT,'
      '  dbo.detalle_did.CANT_FACTURA,'
      '  dbo.detalle_did.CANT_GUIA,'
      '  dbo.did.PROVEEDOR,'
      '  dbo.factura.NFACTURA,'
      '  dbo.orden.NORDEN,'
      '  dbo.guia.NGUIA,'
      'dbo.Articulo.NOMBRE'
      'FROM'
      '  dbo.did'
      
        '  LEFT OUTER JOIN dbo.detalle_did ON (dbo.did.ID_DID = dbo.detal' +
        'le_did.ID_DID)'
      
        '  LEFT OUTER JOIN dbo.factura ON (dbo.did.ID_FACTURA = dbo.factu' +
        'ra.ID_FACTURA)'
      
        '  LEFT OUTER JOIN dbo.orden ON (dbo.did.ID_ORDEN = dbo.orden.ID_' +
        'ORDEN)'
      
        '  LEFT OUTER JOIN dbo.guia ON (dbo.did.ID_GUIA = dbo.guia.ID_GUI' +
        'A)'
      
        '  LEFT OUTER JOIN dbo.Articulo ON (dbo.detalle_did.ID_ARTICULO =' +
        ' dbo.Articulo.ID_ARTICULO)'
      '')
    Left = 264
    Top = 8
    object qSS_Query1ID_DID: TAutoIncField
      FieldName = 'ID_DID'
      ReadOnly = True
    end
    object qSS_Query1ID_FACTURA: TIntegerField
      FieldName = 'ID_FACTURA'
    end
    object qSS_Query1ID_GUIA: TIntegerField
      FieldName = 'ID_GUIA'
    end
    object qSS_Query1FECHA: TDateField
      FieldName = 'FECHA'
      DisplayFormat = 'dd/mm/yyyy'
    end
    object qSS_Query1TOTAL: TBCDField
      FieldName = 'TOTAL'
      Precision = 12
      Size = 2
    end
    object qSS_Query1ID_ORDEN: TIntegerField
      FieldName = 'ID_ORDEN'
    end
    object qSS_Query1FECHA_FACTURA: TDateField
      FieldName = 'FECHA_FACTURA'
      DisplayFormat = 'dd/mm/yyyy'
    end
    object qSS_Query1FECHA_GUIA: TDateField
      FieldName = 'FECHA_GUIA'
      DisplayFormat = 'dd/mm/yyyy'
    end
    object qSS_Query1ID_ARTICULO: TIntegerField
      FieldName = 'ID_ARTICULO'
    end
    object qSS_Query1CANT_OC: TBCDField
      FieldName = 'CANT_OC'
      Precision = 12
      Size = 2
    end
    object qSS_Query1PRECIOUNIT: TBCDField
      FieldName = 'PRECIOUNIT'
      Precision = 12
      Size = 2
    end
    object qSS_Query1CANT_FACTURA: TBCDField
      FieldName = 'CANT_FACTURA'
      Precision = 12
      Size = 2
    end
    object qSS_Query1CANT_GUIA: TBCDField
      FieldName = 'CANT_GUIA'
      Precision = 12
      Size = 2
    end
    object qSS_Query1PROVEEDOR: TStringField
      FieldName = 'PROVEEDOR'
      Size = 80
    end
    object qSS_Query1NFACTURA: TWideStringField
      FieldName = 'NFACTURA'
    end
    object qSS_Query1NORDEN: TIntegerField
      FieldName = 'NORDEN'
    end
    object qSS_Query1NGUIA: TWideStringField
      FieldName = 'NGUIA'
      Size = 30
    end
    object qSS_Query1PRECIO_OC: TBCDField
      FieldName = 'PRECIO_OC'
      Precision = 12
      Size = 2
    end
    object qSS_Query1PRECIO_FACTURA: TBCDField
      FieldName = 'PRECIO_FACTURA'
      Precision = 12
      Size = 2
    end
    object qSS_Query1PRECIO_GUIA: TBCDField
      FieldName = 'PRECIO_GUIA'
      Precision = 12
      Size = 2
    end
    object qSS_Query1NOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Size = 200
    end
    object qSS_Query1FOLIO: TIntegerField
      FieldName = 'FOLIO'
    end
  end
  object qSS_Query2: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select nombre '
      'from consumo_directo cd,clientes cl '
      'where cd.id_cliente=cl.id_cliente and cd.ID_CONSUMODIRECTO=2')
    Left = 320
    Top = 8
    object qSS_Query2nombre: TWideStringField
      FieldName = 'nombre'
      Size = 250
    end
  end
  object Table1: TADOTable
    Connection = ModuloBD.bd_sqlserver
    TableName = 'conf_sistema'
    Left = 360
    Top = 8
    object Table1ID_CONF: TIntegerField
      FieldName = 'ID_CONF'
    end
    object Table1RUT: TStringField
      FieldName = 'RUT'
      Size = 12
    end
    object Table1NOMBRE: TStringField
      FieldName = 'NOMBRE'
      Size = 50
    end
    object Table1DIRECCION: TStringField
      FieldName = 'DIRECCION'
      Size = 200
    end
    object Table1TELEFONO: TStringField
      FieldName = 'TELEFONO'
    end
    object Table1FAX: TStringField
      FieldName = 'FAX'
    end
    object Table1email: TStringField
      FieldName = 'email'
      Size = 250
    end
    object Table1LOGO: TBlobField
      FieldName = 'LOGO'
      Size = 1
    end
    object Table1RUTCONTACTO: TStringField
      FieldName = 'RUTCONTACTO'
      Size = 12
    end
    object Table1CONTACTO: TStringField
      FieldName = 'CONTACTO'
      Size = 50
    end
    object Table1TEL_CONTACTO: TStringField
      FieldName = 'TEL_CONTACTO'
      Size = 15
    end
    object Table1OBSERVACION: TStringField
      FieldName = 'OBSERVACION'
      Size = 200
    end
    object Table1DIAFISCAL: TDateField
      FieldName = 'DIAFISCAL'
    end
    object Table1COMISION: TFloatField
      FieldName = 'COMISION'
    end
    object Table1IVA: TFloatField
      FieldName = 'IVA'
    end
    object Table1COMUNA: TStringField
      FieldName = 'COMUNA'
      Size = 30
    end
    object Table1CIUDAD: TStringField
      FieldName = 'CIUDAD'
      Size = 30
    end
  end
end
