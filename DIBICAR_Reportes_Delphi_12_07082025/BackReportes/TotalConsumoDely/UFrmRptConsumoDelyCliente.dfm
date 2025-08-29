object FrmRptConsumoDelyCliente: TFrmRptConsumoDelyCliente
  Left = 0
  Top = 0
  Caption = 'FrmRptConsumoDelyCliente'
  ClientHeight = 469
  ClientWidth = 871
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
    Left = 8
    Top = 8
    Width = 845
    Height = 653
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
      'VTOTAL')
    Functions.DATA = (
      '0'
      '0'
      #39#39
      '20')
    Options = [FirstPageHeader, LastPageFooter]
    Page.Columns = 1
    Page.Orientation = poLandscape
    Page.PaperSize = Letter
    Page.Continuous = False
    Page.Values = (
      100.012500000000000000
      2159.000000000000000000
      100.012500000000000000
      2794.000000000000000000
      100.012500000000000000
      100.012500000000000000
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
    PrintIfEmpty = False
    SnapToGrid = True
    Units = Pixels
    Zoom = 80
    PrevFormStyle = fsNormal
    PreviewInitialState = wsNormal
    PrevInitialZoom = qrZoomToFit
    PreviewDefaultSaveType = stQRP
    PreviewLeft = 0
    PreviewTop = 0
    object QRBand1: TQRBand
      Left = 30
      Top = 30
      Width = 785
      Height = 65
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
        214.973958333333300000
        2596.223958333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageHeader
      object QRLabel1: TQRLabel
        Left = 566
        Top = 5
        Width = 212
        Height = 24
        Size.Values = (
          79.375000000000000000
          1871.927083333333000000
          16.536458333333330000
          701.145833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        Caption = 'Total Consumo por Clientes'
        Color = clInactiveCaptionText
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -20
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 15
      end
      object QRDBImage1: TQRDBImage
        Left = 7
        Top = 1
        Width = 81
        Height = 59
        Size.Values = (
          195.130208333333400000
          23.151041666666670000
          3.307291666666667000
          267.890625000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        DataField = 'Logo'
        DataSet = Table1
        Stretch = True
      end
      object QRDBText7: TQRDBText
        Left = 109
        Top = 13
        Width = 50
        Height = 16
        Size.Values = (
          52.916666666666670000
          360.494791666666700000
          42.994791666666670000
          165.364583333333300000)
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
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 12
      end
      object QRDBText8: TQRDBText
        Left = 109
        Top = 32
        Width = 42
        Height = 13
        Size.Values = (
          42.994791666666670000
          360.494791666666700000
          105.833333333333300000
          138.906250000000000000)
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
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 9
      end
      object QRDBText9: TQRDBText
        Left = 109
        Top = 45
        Width = 39
        Height = 13
        Size.Values = (
          42.994791666666670000
          360.494791666666700000
          148.828125000000000000
          128.984375000000000000)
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
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 9
      end
      object QRDBText10: TQRDBText
        Left = 178
        Top = 45
        Width = 16
        Height = 13
        Size.Values = (
          42.994791666666670000
          588.697916666666700000
          148.828125000000000000
          52.916666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Table1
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
      object fecha_filtro: TQRLabel
        Left = 440
        Top = 46
        Width = 340
        Height = 13
        Size.Values = (
          42.994791666666670000
          1455.208333333333000000
          152.135416666666700000
          1124.479166666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'fecha_filtro'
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
    object QRGroup1: TQRGroup
      Left = 30
      Top = 121
      Width = 785
      Height = 24
      Frame.Style = psDash
      Frame.Width = 2
      AlignToBottom = False
      Color = clSilver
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
        79.375000000000000000
        2596.223958333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Master = QuickRep1
      ReprintOnNewPage = False
      object QRLabel9: TQRLabel
        Left = 250
        Top = 5
        Width = 40
        Height = 14
        Size.Values = (
          46.302083333333330000
          826.822916666666700000
          16.536458333333330000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = '#Cuenta'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 9
      end
      object QRLabel10: TQRLabel
        Left = 190
        Top = 5
        Width = 55
        Height = 14
        Size.Values = (
          46.302083333333330000
          628.385416666666700000
          16.536458333333330000
          181.901041666666700000)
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
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 9
      end
      object QRLabel11: TQRLabel
        Left = 292
        Top = 5
        Width = 50
        Height = 14
        Size.Values = (
          46.302083333333330000
          965.729166666666700000
          16.536458333333330000
          165.364583333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Consumo'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 9
      end
      object QRLabel3: TQRLabel
        Left = 0
        Top = 5
        Width = 40
        Height = 14
        Size.Values = (
          46.302083333333330000
          0.000000000000000000
          16.536458333333330000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'IdCliente'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 9
      end
      object QRLabel2: TQRLabel
        Left = 42
        Top = 5
        Width = 49
        Height = 14
        Size.Values = (
          46.302083333333330000
          138.906250000000000000
          16.536458333333330000
          162.057291666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Nombre'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 9
      end
      object QRLabel4: TQRLabel
        Left = 347
        Top = 5
        Width = 49
        Height = 14
        Size.Values = (
          46.302083333333330000
          1147.630208333333000000
          16.536458333333330000
          162.057291666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Calle'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 9
      end
      object QRLabel5: TQRLabel
        Left = 478
        Top = 5
        Width = 25
        Height = 14
        Size.Values = (
          46.302083333333330000
          1580.885416666667000000
          16.536458333333330000
          82.682291666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'N'#186
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 9
      end
      object QRLabel6: TQRLabel
        Left = 505
        Top = 5
        Width = 25
        Height = 14
        Size.Values = (
          46.302083333333330000
          1670.182291666667000000
          16.536458333333330000
          82.682291666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Depto.'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 9
      end
      object QRLabel7: TQRLabel
        Left = 532
        Top = 5
        Width = 25
        Height = 14
        Size.Values = (
          46.302083333333330000
          1759.479166666667000000
          16.536458333333330000
          82.682291666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Block'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 9
      end
      object QRLabel8: TQRLabel
        Left = 560
        Top = 5
        Width = 49
        Height = 14
        Size.Values = (
          46.302083333333330000
          1852.083333333333000000
          16.536458333333330000
          162.057291666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Comuna'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 9
      end
      object QRLabel12: TQRLabel
        Left = 629
        Top = 5
        Width = 49
        Height = 14
        Size.Values = (
          46.302083333333330000
          2080.286458333333000000
          16.536458333333330000
          162.057291666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Email'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 9
      end
    end
    object GProd: TQRGroup
      Left = 30
      Top = 145
      Width = 785
      Height = 0
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        0.000000000000000000
        2596.223958333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'Query1.Id_producto'
      Master = QuickRep1
      ReprintOnNewPage = False
    end
    object QRBand4: TQRBand
      Left = 30
      Top = 95
      Width = 785
      Height = 26
      Frame.DrawTop = True
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        85.989583333333330000
        2596.223958333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbColumnHeader
    end
    object QRBand2: TQRBand
      Left = 30
      Top = 161
      Width = 785
      Height = 20
      AlignToBottom = True
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        66.145833333333330000
        2596.223958333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageFooter
      object QRSysData2: TQRSysData
        Left = 84
        Top = 4
        Width = 54
        Height = 14
        Size.Values = (
          46.302083333333330000
          277.812500000000000000
          13.229166666666670000
          178.593750000000000000)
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
        Top = 4
        Width = 81
        Height = 14
        Size.Values = (
          46.302083333333330000
          6.614583333333333000
          13.229166666666670000
          267.890625000000000000)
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
        Left = 548
        Top = 4
        Width = 37
        Height = 14
        Size.Values = (
          46.302083333333330000
          1812.395833333333000000
          13.229166666666670000
          122.369791666666700000)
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
        Left = 524
        Top = 4
        Width = 22
        Height = 14
        Size.Values = (
          46.302083333333330000
          1733.020833333333000000
          13.229166666666670000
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
      object QRSysData4: TQRSysData
        Left = 363
        Top = 4
        Width = 58
        Height = 14
        Size.Values = (
          46.302083333333330000
          1200.546875000000000000
          13.229166666666670000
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
    object Detail: TQRBand
      Left = 30
      Top = 145
      Width = 785
      Height = 16
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        52.916666666666670000
        2596.223958333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbDetail
      object QRDBText2: TQRDBText
        Left = 0
        Top = 1
        Width = 40
        Height = 14
        Size.Values = (
          46.302083333333330000
          0.000000000000000000
          3.307291666666667000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'id_cliente'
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
      object QRDBText3: TQRDBText
        Left = 42
        Top = 1
        Width = 145
        Height = 14
        Size.Values = (
          46.302083333333330000
          138.906250000000000000
          3.307291666666667000
          479.557291666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'nombre'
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
      object QRDBText4: TQRDBText
        Left = 250
        Top = 1
        Width = 40
        Height = 14
        Size.Values = (
          46.302083333333330000
          826.822916666666700000
          3.307291666666667000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'id_mesa'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 9
      end
      object QRDBText5: TQRDBText
        Left = 189
        Top = 1
        Width = 55
        Height = 14
        Size.Values = (
          46.302083333333330000
          625.078125000000000000
          3.307291666666667000
          181.901041666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'fecha'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        Mask = 'dd-mm-yyyy'
        ParentFont = False
        Transparent = False
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 9
      end
      object QRDBText1: TQRDBText
        Left = 292
        Top = 1
        Width = 50
        Height = 14
        Size.Values = (
          46.302083333333330000
          965.729166666666700000
          3.307291666666667000
          165.364583333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'consumo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,#0'
        ParentFont = False
        Transparent = False
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 9
      end
      object QRDBText6: TQRDBText
        Left = 347
        Top = 1
        Width = 130
        Height = 14
        Size.Values = (
          46.302083333333330000
          1147.630208333333000000
          3.307291666666667000
          429.947916666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'calle'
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
      object QRDBText11: TQRDBText
        Left = 478
        Top = 1
        Width = 25
        Height = 14
        Size.Values = (
          46.302083333333330000
          1580.885416666667000000
          3.307291666666667000
          82.682291666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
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
      object QRDBText12: TQRDBText
        Left = 505
        Top = 1
        Width = 25
        Height = 14
        Size.Values = (
          46.302083333333330000
          1670.182291666667000000
          3.307291666666667000
          82.682291666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'depto'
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
      object QRDBText13: TQRDBText
        Left = 532
        Top = 1
        Width = 25
        Height = 14
        Size.Values = (
          46.302083333333330000
          1759.479166666667000000
          3.307291666666667000
          82.682291666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'block'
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
      object QRDBText14: TQRDBText
        Left = 560
        Top = 1
        Width = 65
        Height = 14
        Size.Values = (
          46.302083333333330000
          1852.083333333333000000
          3.307291666666667000
          214.973958333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'ciu_sec_nombre'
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
      object QRDBText15: TQRDBText
        Left = 629
        Top = 1
        Width = 155
        Height = 14
        Size.Values = (
          46.302083333333330000
          2080.286458333333000000
          3.307291666666667000
          512.630208333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'email'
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
  end
  object Table1: TTable
    Active = True
    DatabaseName = 'BDPos'
    DefaultIndex = False
    TableName = 'Conf_Sistema'
    Left = 120
    Top = 11
    object Table1DiaFiscal: TDateField
      FieldName = 'DiaFiscal'
    end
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
  end
  object Query1: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'select d.id_cliente,d.id_destino,d.id_mesa,d.fecha,d.consumo, c.' +
        'nombre, c.telefono_casa,lower(c.email), e.calle,e.numero,e.depto' +
        ',e.block, e.ciu_sec_codigo, u.ciu_sec_nombre from deli_orden d, ' +
        'clientes c, deli_destino e, ciudad u'
      
        'where d.fecha>="2017-08-01" and d.fecha<="2017-08-30" and d.id_c' +
        'liente=c.id_cliente and d.id_destino=e.id_destino and d.id_clien' +
        'te=e.id_cliente and e.ciu_sec_codigo=u.ciu_sec_codigo'
      'order by d.fecha')
    Left = 88
    Top = 15
  end
end
