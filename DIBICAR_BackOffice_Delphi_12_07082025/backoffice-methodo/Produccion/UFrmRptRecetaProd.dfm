object FrmRptRecetaProd: TFrmRptRecetaProd
  Left = 325
  Top = 116
  Caption = 'FrmRptRecetaProd'
  ClientHeight = 547
  ClientWidth = 697
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Scaled = False
  TextHeight = 13
  object QuickRep1: TQuickRep
    Left = 8
    Top = 8
    Width = 653
    Height = 845
    ShowingPreview = False
    DataSet = Query1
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
    ReportTitle = 'Reporte Receta de Producci'#243'n'
    SnapToGrid = True
    Units = MM
    Zoom = 80
    PrevFormStyle = fsNormal
    PreviewInitialState = wsMaximized
    PreviewWidth = 500
    PreviewHeight = 500
    PrevInitialZoom = qrZoomToFit
    PreviewDefaultSaveType = stQRP
    PreviewLeft = 0
    PreviewTop = 0
    object QRBand1: TQRBand
      Left = 30
      Top = 30
      Width = 593
      Height = 109
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        360.494791666666700000
        1961.223958333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbTitle
      object Lit: TQRLabel
        Left = 400
        Top = 6
        Width = 188
        Height = 24
        Size.Values = (
          79.375000000000000000
          1322.916666666667000000
          19.843750000000000000
          621.770833333333200000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Solicitud de Producci'#243'n'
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
        VerticalAlignment = tlTop
        FontSize = 14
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
        ActiveInPreview = False
        DataField = 'Logo'
        DataSet = Table1
        Stretch = True
      end
      object QRDBText6: TQRDBText
        Left = 102
        Top = 4
        Width = 50
        Height = 16
        Size.Values = (
          52.916666666666670000
          337.343750000000000000
          13.229166666666670000
          165.364583333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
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
        VerticalAlignment = tlTop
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
        ActiveInPreview = False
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
        VerticalAlignment = tlTop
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
        ActiveInPreview = False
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
        VerticalAlignment = tlTop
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
        ActiveInPreview = False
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
        VerticalAlignment = tlTop
        FontSize = 9
      end
      object nombre_bodega: TQRLabel
        Left = 315
        Top = 38
        Width = 273
        Height = 24
        Size.Values = (
          79.375000000000000000
          1041.796875000000000000
          125.677083333333000000
          902.890625000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'nombre_bodega'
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
        VerticalAlignment = tlTop
        FontSize = 14
      end
      object num_folio: TQRLabel
        Left = 288
        Top = 70
        Width = 300
        Height = 24
        Size.Values = (
          79.375000000000000000
          952.500000000000000000
          231.510416666666700000
          992.187500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'FOLIO:'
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
        VerticalAlignment = tlTop
        FontSize = 14
      end
      object nombreoperador: TQRLabel
        Left = 4
        Top = 85
        Width = 271
        Height = 16
        Size.Values = (
          52.916666666666670000
          13.229166666666670000
          281.119791666666700000
          896.276041666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'nombreoperador'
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
        VerticalAlignment = tlTop
        FontSize = 12
      end
    end
    object QRBand3: TQRBand
      Left = 30
      Top = 230
      Width = 593
      Height = 19
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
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
        Left = 40
        Top = 3
        Width = 61
        Height = 14
        Size.Values = (
          46.302083333333330000
          132.291666666666700000
          9.921875000000000000
          201.744791666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'ID'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRDBText4: TQRDBText
        Left = 114
        Top = 3
        Width = 185
        Height = 14
        Size.Values = (
          46.302083333333330000
          377.031250000000000000
          9.921875000000000000
          611.848958333333200000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'nombre'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRDBText5: TQRDBText
        Left = 307
        Top = 3
        Width = 58
        Height = 14
        Size.Values = (
          46.302083333333330000
          1015.338541666667000000
          9.921875000000000000
          191.822916666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'cantidad'
        Mask = '#,0.00'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRDBText2: TQRDBText
        Left = 371
        Top = 3
        Width = 38
        Height = 13
        Size.Values = (
          42.994791666666670000
          1227.005208333333000000
          9.921875000000000000
          125.677083333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'unidad'
        Mask = '#,0.00'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRDBText10: TQRDBText
        Left = 2
        Top = 3
        Width = 23
        Height = 14
        Size.Values = (
          46.302083333333330000
          6.614583333333332000
          9.921875000000000000
          76.067708333333320000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'Tipo'
        Mask = '#,0.00'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
    end
    object QRBand4: TQRBand
      Left = 30
      Top = 249
      Width = 593
      Height = 101
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        334.036458333333300000
        1961.223958333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
    end
    object QRGroup1: TQRGroup
      Left = 30
      Top = 166
      Width = 593
      Height = 64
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
        211.666666666666700000
        1961.223958333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'Query1.Id_transferencia'
      FooterBand = QRBand4
      Master = QuickRep1
      ReprintOnNewPage = False
      object QRLabel12: TQRLabel
        Left = 40
        Top = 46
        Width = 61
        Height = 13
        Size.Values = (
          42.994791666666670000
          132.291666666666700000
          152.135416666666700000
          201.744791666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Cod. Art'#237'culo'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel13: TQRLabel
        Left = 114
        Top = 46
        Width = 55
        Height = 14
        Size.Values = (
          46.302083333333330000
          377.031250000000000000
          152.135416666666700000
          181.901041666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Descripci'#243'n'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel15: TQRLabel
        Left = 307
        Top = 46
        Width = 42
        Height = 14
        Size.Values = (
          46.302083333333330000
          1015.338541666667000000
          152.135416666666700000
          138.906250000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Cantidad'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object NomElaborado: TQRLabel
        Left = 2
        Top = 7
        Width = 567
        Height = 15
        Size.Values = (
          49.609375000000000000
          6.614583333333332000
          23.151041666666670000
          1875.234375000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Art'#237'culo Elaborado:'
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
      object QRLabel10: TQRLabel
        Left = 371
        Top = 46
        Width = 38
        Height = 14
        Size.Values = (
          46.302083333333330000
          1227.005208333333000000
          152.135416666666700000
          125.677083333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Unidad'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel2: TQRLabel
        Left = 2
        Top = 46
        Width = 20
        Height = 13
        Size.Values = (
          42.994791666666670000
          6.614583333333333000
          152.135416666666700000
          66.145833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Tipo'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object CantElaborar: TQRLabel
        Left = 2
        Top = 23
        Width = 279
        Height = 15
        Size.Values = (
          49.609375000000000000
          6.614583333333332000
          76.067708333333320000
          922.734375000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Cantidad a Elaborar:'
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
    object QRBand2: TQRBand
      Left = 30
      Top = 139
      Width = 593
      Height = 27
      AlignToBottom = False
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
      Top = 350
      Width = 593
      Height = 125
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        413.411458333333300000
        1961.223958333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageFooter
      object QRSysData3: TQRSysData
        Left = 93
        Top = 109
        Width = 54
        Height = 15
        Size.Values = (
          49.609375000000000000
          307.578125000000000000
          360.494791666666700000
          178.593750000000000000)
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
        Left = 546
        Top = 109
        Width = 37
        Height = 14
        Size.Values = (
          46.302083333333330000
          1805.781250000000000000
          360.494791666666700000
          122.369791666666700000)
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
        Left = 536
        Top = 109
        Width = 26
        Height = 13
        Size.Values = (
          42.994791666666670000
          1772.708333333333000000
          360.494791666666700000
          85.989583333333330000)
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
        Left = 5
        Top = 109
        Width = 81
        Height = 13
        Size.Values = (
          42.994791666666670000
          16.536458333333330000
          360.494791666666700000
          267.890625000000000000)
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
        Left = 248
        Top = 109
        Width = 58
        Height = 13
        Size.Values = (
          42.994791666666670000
          820.208333333333300000
          360.494791666666700000
          191.822916666666700000)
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
      object QRLabel24: TQRLabel
        Left = 16
        Top = 74
        Width = 264
        Height = 16
        Size.Values = (
          52.916666666666670000
          52.916666666666670000
          244.739583333333300000
          873.125000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = '-----------------------------------------------'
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
      object QRLabel25: TQRLabel
        Left = 83
        Top = 87
        Width = 130
        Height = 14
        Size.Values = (
          46.302083333333330000
          274.505208333333300000
          287.734375000000000000
          429.947916666666700000)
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
      object QRLabel11: TQRLabel
        Left = 299
        Top = 74
        Width = 264
        Height = 16
        Size.Values = (
          52.916666666666670000
          988.880208333333300000
          244.739583333333300000
          873.125000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = '-----------------------------------------------'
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
      object QRLabel23: TQRLabel
        Left = 370
        Top = 87
        Width = 118
        Height = 14
        Size.Values = (
          46.302083333333330000
          1223.697916666667000000
          287.734375000000000000
          390.260416666666700000)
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
    end
  end
  object Query1: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    SQL.Strings = (
      
        'SELECT I  as Tipo, a.id_articulo as ID, a.nombre, ri.cantidad, r' +
        'i.unidad, '#39' '#39'  as porciones '
      
        'FROM articulo a left join receta_ingrediente ri on a.id_articulo' +
        '=ri.id_articulo '
      'WHERE ri.id_receta=1 and ri.id_articulo is not null '
      'UNION '
      
        'SELECT subreceta.NOMBRE, a.id_articulo as ID, a.nombre, sri.cant' +
        'idad * ri.cantidad, sri.unidad, ROUND(subreceta.porciones,2) '
      
        'FROM articulo a LEFT OUTER JOIN subreceta_ingrediente sri ON (a.' +
        'id_articulo = sri.id_articulo) '
      
        'INNER JOIN subreceta ON (sri.ID_SUBRECETA = subreceta.ID_SUBRECE' +
        'TA), receta_ingrediente ri '
      
        'WHERE (ri.id_receta = 1) AND (ri.id_subreceta = sri.id_subreceta' +
        ') ')
    Left = 4
    Top = 96
  end
  object Table1: TADOTable
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    TableName = 'Conf_Sistema'
    Left = 4
    Top = 56
    object Table1ID_CONF: TAutoIncField
      FieldName = 'ID_CONF'
      ReadOnly = True
    end
    object Table1RUT: TWideStringField
      FieldName = 'RUT'
      Size = 12
    end
    object Table1NOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Size = 50
    end
    object Table1DIRECCION: TWideStringField
      FieldName = 'DIRECCION'
      Size = 200
    end
    object Table1sincronizador: TIntegerField
      FieldName = 'sincronizador'
    end
    object Table1TELEFONO: TWideStringField
      FieldName = 'TELEFONO'
    end
    object Table1FAX: TWideStringField
      FieldName = 'FAX'
    end
    object Table1email: TWideStringField
      FieldName = 'email'
      Size = 250
    end
    object Table1LOGO: TBlobField
      FieldName = 'LOGO'
    end
    object Table1RUTCONTACTO: TWideStringField
      FieldName = 'RUTCONTACTO'
      Size = 12
    end
    object Table1CONTACTO: TWideStringField
      FieldName = 'CONTACTO'
      Size = 50
    end
    object Table1TEL_CONTACTO: TWideStringField
      FieldName = 'TEL_CONTACTO'
      Size = 15
    end
    object Table1OBSERVACION: TWideStringField
      FieldName = 'OBSERVACION'
      Size = 200
    end
    object Table1DIAFISCAL: TDateField
      FieldName = 'DIAFISCAL'
    end
    object Table1COMISION: TFloatField
      FieldName = 'COMISION'
    end
    object Table1ERROR: TWideStringField
      FieldName = 'ERROR'
      FixedChar = True
      Size = 1
    end
    object Table1IMP: TFloatField
      FieldName = 'IMP'
    end
    object Table1PIE1: TWideStringField
      FieldName = 'PIE1'
      Size = 50
    end
    object Table1PIE2: TWideStringField
      FieldName = 'PIE2'
      Size = 50
    end
    object Table1PIE3: TWideStringField
      FieldName = 'PIE3'
      Size = 50
    end
    object Table1PIE4: TWideStringField
      FieldName = 'PIE4'
      Size = 50
    end
    object Table1PIE5: TWideStringField
      FieldName = 'PIE5'
      Size = 50
    end
    object Table1PIE6: TWideStringField
      FieldName = 'PIE6'
      Size = 50
    end
    object Table1PIE7: TWideStringField
      FieldName = 'PIE7'
      Size = 50
    end
    object Table1PIE8: TWideStringField
      FieldName = 'PIE8'
      Size = 50
    end
    object Table1PIE9: TWideStringField
      FieldName = 'PIE9'
      Size = 200
    end
    object Table1PIE10: TWideStringField
      FieldName = 'PIE10'
      Size = 200
    end
    object Table1CUENTACIERRE: TIntegerField
      FieldName = 'CUENTACIERRE'
    end
    object Table1BD: TIntegerField
      FieldName = 'BD'
    end
    object Table1version: TIntegerField
      FieldName = 'version'
    end
    object Table1codigo: TWideStringField
      FieldName = 'codigo'
      Size = 5
    end
    object Table1w: TIntegerField
      FieldName = 'w'
    end
    object Table1costeo: TIntegerField
      FieldName = 'costeo'
    end
    object Table1arqueo: TIntegerField
      FieldName = 'arqueo'
    end
    object Table1IVA: TFloatField
      FieldName = 'IVA'
    end
    object Table1nservidor: TWideStringField
      FieldName = 'nservidor'
      Size = 12
    end
    object Table1id_local: TIntegerField
      FieldName = 'id_local'
    end
    object Table1glosa_convenio: TWideStringField
      FieldName = 'glosa_convenio'
      Size = 30
    end
    object Table1pie_adicional: TWideMemoField
      FieldName = 'pie_adicional'
      BlobType = ftWideMemo
    end
    object Table1FOLIO: TIntegerField
      FieldName = 'FOLIO'
    end
    object Table1CIERRE_INICIADO: TIntegerField
      FieldName = 'CIERRE_INICIADO'
    end
    object Table1cierre_turno: TIntegerField
      FieldName = 'cierre_turno'
    end
    object Table1cierre_diario: TIntegerField
      FieldName = 'cierre_diario'
    end
    object Table1PRECIERRE: TIntegerField
      FieldName = 'PRECIERRE'
    end
    object Table1NOMBRE_CLIENTE: TWideStringField
      FieldName = 'NOMBRE_CLIENTE'
      Size = 50
    end
    object Table1RUT_CLIENTE: TIntegerField
      FieldName = 'RUT_CLIENTE'
    end
    object Table1DV_CLIENTE: TWideStringField
      FieldName = 'DV_CLIENTE'
      FixedChar = True
      Size = 1
    end
    object Table1VALOR_TIPO_CAMBIO: TFloatField
      FieldName = 'VALOR_TIPO_CAMBIO'
    end
    object Table1FOLIO_MONITOR: TIntegerField
      FieldName = 'FOLIO_MONITOR'
    end
    object Table1COMUNA: TWideStringField
      FieldName = 'COMUNA'
      Size = 30
    end
    object Table1CIUDAD: TWideStringField
      FieldName = 'CIUDAD'
      Size = 30
    end
    object Table1ACTIVIDAD_ECONOMICA: TWideStringField
      FieldName = 'ACTIVIDAD_ECONOMICA'
      Size = 30
    end
    object Table1ID_LOCAL_SII: TIntegerField
      FieldName = 'ID_LOCAL_SII'
    end
    object Table1RUT_DOCTO_ELECTRONICO: TIntegerField
      FieldName = 'RUT_DOCTO_ELECTRONICO'
    end
    object Table1DV_DOCTO_ELECTRONICO: TWideStringField
      FieldName = 'DV_DOCTO_ELECTRONICO'
      FixedChar = True
      Size = 1
    end
    object Table1NOMBRE_DOCTO_ELECTRONICO: TWideStringField
      FieldName = 'NOMBRE_DOCTO_ELECTRONICO'
      Size = 200
    end
    object Table1GIRO_DOCTO_ELECTRONICO: TWideStringField
      FieldName = 'GIRO_DOCTO_ELECTRONICO'
      Size = 200
    end
    object Table1CARPETA_DOCTO_ELECTRONICO: TWideStringField
      FieldName = 'CARPETA_DOCTO_ELECTRONICO'
      Size = 250
    end
    object Table1OFICINA_SII_DOCTO_ELECTRONICO: TWideStringField
      FieldName = 'OFICINA_SII_DOCTO_ELECTRONICO'
      Size = 60
    end
    object Table1RESOLUCION_SII: TWideStringField
      FieldName = 'RESOLUCION_SII'
      Size = 60
    end
    object Table1URL_CONSULTA_BOLETA: TWideStringField
      FieldName = 'URL_CONSULTA_BOLETA'
      Size = 200
    end
    object Table1URL_SERVICIO_SCOTIAPESOS: TWideStringField
      FieldName = 'URL_SERVICIO_SCOTIAPESOS'
      Size = 200
    end
    object Table1CASA_MATRIZ_DTE: TWideStringField
      FieldName = 'CASA_MATRIZ_DTE'
      Size = 200
    end
    object Table1CALLE_CASA_MATRIZ_DTE: TWideStringField
      FieldName = 'CALLE_CASA_MATRIZ_DTE'
      Size = 200
    end
    object Table1COMUNA_CASA_MATRIZ_DTE: TWideStringField
      FieldName = 'COMUNA_CASA_MATRIZ_DTE'
      Size = 200
    end
    object Table1CIUDAD_CASA_MATRIZ_DTE: TWideStringField
      FieldName = 'CIUDAD_CASA_MATRIZ_DTE'
      Size = 200
    end
    object Table1URL_FACTURACION_ACEPTA: TWideStringField
      FieldName = 'URL_FACTURACION_ACEPTA'
      Size = 200
    end
    object Table1URL_ECOMMERCE: TWideStringField
      FieldName = 'URL_ECOMMERCE'
      Size = 200
    end
    object Table1URL_SERVIDOR_IMPRESION: TWideStringField
      FieldName = 'URL_SERVIDOR_IMPRESION'
      Size = 50
    end
    object Table1PUERTO_SERVIDOR_IMPRESION: TWideStringField
      FieldName = 'PUERTO_SERVIDOR_IMPRESION'
      Size = 10
    end
    object Table1URL_SERVIDOR_SUBE_CLOUD: TWideStringField
      FieldName = 'URL_SERVIDOR_SUBE_CLOUD'
      Size = 50
    end
    object Table1tiempo_alert_1: TIntegerField
      FieldName = 'tiempo_alert_1'
    end
    object Table1tiempo_alert_2: TIntegerField
      FieldName = 'tiempo_alert_2'
    end
    object Table1tiempo_alert_3: TIntegerField
      FieldName = 'tiempo_alert_3'
    end
    object Table1SUBE_COSTOS_STOCK: TIntegerField
      FieldName = 'SUBE_COSTOS_STOCK'
    end
    object Table1COMUNA_LOCAL: TWideStringField
      FieldName = 'COMUNA_LOCAL'
      Size = 200
    end
    object Table1CIUDAD_LOCAL: TWideStringField
      FieldName = 'CIUDAD_LOCAL'
      Size = 200
    end
    object Table1CODIGO_VERSION: TWideStringField
      FieldName = 'CODIGO_VERSION'
      Size = 10
    end
    object Table1ruta_transformacion: TWideStringField
      FieldName = 'ruta_transformacion'
      Size = 250
    end
    object Table1VERSION_MINIMA_TABLET: TWideStringField
      FieldName = 'VERSION_MINIMA_TABLET'
      Size = 50
    end
    object Table1VERSION_ACTUAL_TABLET: TWideStringField
      FieldName = 'VERSION_ACTUAL_TABLET'
      Size = 50
    end
    object Table1ESTADO_CLIENTE_PAGO: TIntegerField
      FieldName = 'ESTADO_CLIENTE_PAGO'
    end
    object Table1FBH_ID: TIntegerField
      FieldName = 'FBH_ID'
    end
    object Table1id_cloud: TWideStringField
      FieldName = 'id_cloud'
      Size = 700
    end
    object Table1v_servicios_bajada: TWideStringField
      FieldName = 'v_servicios_bajada'
    end
    object Table1v_servicios_subida: TWideStringField
      FieldName = 'v_servicios_subida'
    end
    object Table1url_onepay: TWideStringField
      FieldName = 'url_onepay'
      Size = 250
    end
    object Table1URL_SERVIDOR_BAJA_CLOUD: TWideStringField
      FieldName = 'URL_SERVIDOR_BAJA_CLOUD'
      Size = 150
    end
    object Table1estado_sincronizacion: TIntegerField
      FieldName = 'estado_sincronizacion'
    end
    object Table1ultima_sincronizacion: TDateTimeField
      FieldName = 'ultima_sincronizacion'
    end
    object Table1CONEX_CLOUD: TIntegerField
      FieldName = 'CONEX_CLOUD'
    end
    object Table1URL_SERVIDOR_WS: TWideStringField
      FieldName = 'URL_SERVIDOR_WS'
      Size = 200
    end
    object Table1CIERREDIAFISCAL: TDateField
      FieldName = 'CIERREDIAFISCAL'
    end
    object Table1KEY_AUTORIZACION_TBK: TWideStringField
      FieldName = 'KEY_AUTORIZACION_TBK'
      Size = 500
    end
    object Table1URL_POS_TBK: TWideStringField
      FieldName = 'URL_POS_TBK'
      Size = 200
    end
    object Table1CAMPO_DOCUMENTO_MAQUIPAN: TWideStringField
      FieldName = 'CAMPO_DOCUMENTO_MAQUIPAN'
      Size = 30
    end
    object Table1CAMPO_DOCUMENTO_TRANSBANK: TWideStringField
      FieldName = 'CAMPO_DOCUMENTO_TRANSBANK'
      Size = 30
    end
    object Table1SUBIDA_CLOUD: TIntegerField
      FieldName = 'SUBIDA_CLOUD'
    end
    object Table1ZONA_HORARIA: TWideStringField
      FieldName = 'ZONA_HORARIA'
      Size = 40
    end
    object Table1URL_TIMEZONE_API: TWideStringField
      FieldName = 'URL_TIMEZONE_API'
      Size = 200
    end
    object Table1DIFERENCIA_MIN_WAR: TIntegerField
      FieldName = 'DIFERENCIA_MIN_WAR'
    end
    object Table1DIFERENCIA_MIN_APK: TIntegerField
      FieldName = 'DIFERENCIA_MIN_APK'
    end
    object Table1URL_CENTRAL: TWideStringField
      FieldName = 'URL_CENTRAL'
      Size = 60
    end
    object Table1URL_SERVICIO_IMPRESION: TWideStringField
      FieldName = 'URL_SERVICIO_IMPRESION'
      Size = 200
    end
    object Table1URL_API_FUNCIONARIOS_PDV: TStringField
      FieldName = 'URL_API_FUNCIONARIOS_PDV'
      Size = 200
    end
    object Table1ID_COMISION: TStringField
      FieldName = 'ID_COMISION'
      Size = 100
    end
    object Table1API_KEY_FUNCIONARIOS: TStringField
      FieldName = 'API_KEY_FUNCIONARIOS'
      Size = 200
    end
    object Table1URL_API_HOTELES_PDV: TStringField
      FieldName = 'URL_API_HOTELES_PDV'
      Size = 200
    end
    object Table1API_KEY_HOTELES: TStringField
      FieldName = 'API_KEY_HOTELES'
      Size = 200
    end
    object Table1TOKEN_HOTELES: TStringField
      FieldName = 'TOKEN_HOTELES'
      Size = 200
    end
  end
end
