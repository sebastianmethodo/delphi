object FrmRptNotaPedido: TFrmRptNotaPedido
  Left = 0
  Top = 0
  Caption = 'FrmRptNotaPedido'
  ClientHeight = 631
  ClientWidth = 660
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Scaled = False
  TextHeight = 13
  object QuickRep1: TQuickRep
    Left = 8
    Top = 16
    Width = 635
    Height = 898
    ShowingPreview = False
    DataSet = Q1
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
    Page.PaperSize = A4
    Page.Continuous = False
    Page.Values = (
      100.000000000000000000
      2970.000000000000000000
      100.000000000000000000
      2100.000000000000000000
      100.000000000000000000
      100.000000000000000000
      0.000000000000000000)
    PrinterSettings.Copies = 1
    PrinterSettings.OutputBin = Auto
    PrinterSettings.Duplex = False
    PrinterSettings.FirstPage = 0
    PrinterSettings.LastPage = 0
    PrinterSettings.UseStandardprinter = True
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
    Zoom = 80
    PrevFormStyle = fsNormal
    PreviewInitialState = wsMaximized
    PreviewWidth = 500
    PreviewHeight = 500
    PrevInitialZoom = qrZoomToFit
    PreviewDefaultSaveType = stQRP
    PreviewLeft = 0
    PreviewTop = 0
    object QRBand3: TQRBand
      Left = 30
      Top = 248
      Width = 575
      Height = 22
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        72.760416666666670000
        1901.692708333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbDetail
      object QRDBText7: TQRDBText
        Left = 5
        Top = 5
        Width = 35
        Height = 14
        Size.Values = (
          46.302083333333330000
          16.536458333333330000
          16.536458333333330000
          115.755208333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Q1
        DataField = 'id'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRDBText8: TQRDBText
        Left = 45
        Top = 5
        Width = 270
        Height = 14
        Size.Values = (
          46.302083333333330000
          148.828125000000000000
          16.536458333333330000
          892.968750000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Q1
        DataField = 'nombre'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRDBText9: TQRDBText
        Left = 320
        Top = 5
        Width = 54
        Height = 14
        Size.Values = (
          46.302083333333330000
          1058.333333333333000000
          16.536458333333330000
          178.593750000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Q1
        DataField = 'cantidad'
        Mask = '###,##0.0#'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRDBText14: TQRDBText
        Left = 445
        Top = 5
        Width = 35
        Height = 14
        Size.Values = (
          46.302083333333330000
          1471.744791666667000000
          16.536458333333330000
          115.755208333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Q1
        DataField = 'unidad'
        Mask = '#,0.0'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRDBText17: TQRDBText
        Left = 485
        Top = 5
        Width = 40
        Height = 13
        Size.Values = (
          42.994791666666670000
          1604.036458333333000000
          16.536458333333330000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Q1
        DataField = 'costo'
        Mask = '#,0.00'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRDBText18: TQRDBText
        Left = 530
        Top = 5
        Width = 40
        Height = 13
        Size.Values = (
          42.994791666666670000
          1752.864583333333000000
          16.536458333333330000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Q1
        DataField = 'total'
        Mask = '#,0.00'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRDBText19: TQRDBText
        Left = 380
        Top = 5
        Width = 54
        Height = 14
        Size.Values = (
          46.302083333333330000
          1256.770833333333000000
          16.536458333333330000
          178.593750000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Q1
        DataField = 'cantidad_entregada'
        Mask = '###,##0.0#'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
    end
    object ChildBand1: TQRChildBand
      Left = 30
      Top = 270
      Width = 575
      Height = 0
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        0.000000000000000000
        1901.692708333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      ParentBand = QRBand3
      PrintOrder = cboAfterParent
    end
    object QRBand2: TQRBand
      Left = 30
      Top = 270
      Width = 575
      Height = 59
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        195.130208333333300000
        1901.692708333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbSummary
      object QRExpr1: TQRExpr
        Left = 498
        Top = 14
        Width = 70
        Height = 15
        Size.Values = (
          49.609375000000000000
          1647.031250000000000000
          46.302083333333330000
          231.510416666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(Q1.Total)'
        Mask = '#,0.00'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 11
      end
      object QRLabel20: TQRLabel
        Left = 359
        Top = 14
        Width = 26
        Height = 14
        Size.Values = (
          46.302083333333330000
          1187.317708333333000000
          46.302083333333330000
          85.989583333333330000)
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
    end
    object QRBand1: TQRBand
      Left = 30
      Top = 30
      Width = 575
      Height = 218
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        720.989583333333300000
        1901.692708333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = True
      BandType = rbPageHeader
      object QRDBText1: TQRDBText
        Left = 82
        Top = 3
        Width = 58
        Height = 16
        Size.Values = (
          52.916666666666670000
          271.197916666666700000
          9.921875000000000000
          191.822916666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Table1
        DataField = 'NOMBRE'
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
        VerticalAlignment = tlTop
        FontSize = 12
      end
      object QRDBText2: TQRDBText
        Left = 82
        Top = 22
        Width = 55
        Height = 24
        Size.Values = (
          79.375000000000000000
          271.197916666666700000
          72.760416666666670000
          181.901041666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Table1
        DataField = 'DIRECCION'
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
        VerticalAlignment = tlTop
        FontSize = 9
      end
      object QRDBText3: TQRDBText
        Left = 83
        Top = 38
        Width = 52
        Height = 14
        Size.Values = (
          46.302083333333330000
          274.505208333333300000
          125.677083333333300000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Table1
        DataField = 'TELEFONO'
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
        VerticalAlignment = tlTop
        FontSize = 9
      end
      object QRLabel8: TQRLabel
        Left = 314
        Top = 28
        Width = 178
        Height = 20
        Size.Values = (
          66.145833333333330000
          1038.489583333333000000
          92.604166666666670000
          588.697916666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Nota Pedido Bodega N'#176
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -20
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 15
      end
      object npedido: TQRDBText
        Left = 498
        Top = 28
        Width = 74
        Height = 20
        Size.Values = (
          66.145833333333330000
          1647.031250000000000000
          92.604166666666670000
          244.739583333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Q2
        DataField = 'id_pedido'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -20
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 15
      end
      object QRDBImage1: TQRDBImage
        Left = 7
        Top = 3
        Width = 62
        Height = 66
        Size.Values = (
          218.281250000000000000
          23.151041666666670000
          9.921875000000000000
          205.052083333333400000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        DataField = 'LOGO'
        DataSet = Table1
        Stretch = True
      end
      object QRLabel9: TQRLabel
        Left = 314
        Top = 50
        Width = 77
        Height = 13
        Size.Values = (
          42.994791666666670000
          1038.489583333333000000
          165.364583333333300000
          254.661458333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Fecha Emision :'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object fecha: TQRLabel
        Left = 397
        Top = 50
        Width = 76
        Height = 13
        Size.Values = (
          42.994791666666670000
          1312.994791666667000000
          165.364583333333300000
          251.354166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'fecha'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel2: TQRLabel
        Left = 7
        Top = 93
        Width = 78
        Height = 14
        Size.Values = (
          46.302083333333330000
          23.151041666666670000
          307.578125000000000000
          257.968750000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Bodega Origen'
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
      object QRLabel6: TQRLabel
        Left = 7
        Top = 111
        Width = 81
        Height = 14
        Size.Values = (
          46.302083333333330000
          23.151041666666670000
          367.109375000000000000
          267.890625000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Bodega Destino'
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
      object QRLabel13: TQRLabel
        Left = 7
        Top = 137
        Width = 55
        Height = 14
        Size.Values = (
          46.302083333333330000
          23.151041666666670000
          453.098958333333300000
          181.901041666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Descripcion'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel22: TQRLabel
        Left = 7
        Top = 157
        Width = 58
        Height = 16
        Size.Values = (
          52.916666666666670000
          23.151041666666670000
          519.244791666666700000
          191.822916666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Observaci'#243'n'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRDBText20: TQRDBText
        Left = 84
        Top = 157
        Width = 18
        Height = 16
        Size.Values = (
          52.916666666666670000
          277.812500000000000000
          519.244791666666700000
          59.531250000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Q2
        DataField = 'obs'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRDBText4: TQRDBText
        Left = 84
        Top = 137
        Width = 26
        Height = 14
        Size.Values = (
          46.302083333333330000
          277.812500000000000000
          453.098958333333300000
          85.989583333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Q2
        DataField = 'descr'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel3: TQRLabel
        Left = 5
        Top = 186
        Width = 35
        Height = 13
        Size.Values = (
          42.994791666666670000
          16.536458333333330000
          615.156250000000000000
          115.755208333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Codigo'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel4: TQRLabel
        Left = 45
        Top = 186
        Width = 36
        Height = 13
        Size.Values = (
          42.994791666666670000
          148.828125000000000000
          615.156250000000000000
          119.062500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Articulo'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel5: TQRLabel
        Left = 320
        Top = 186
        Width = 58
        Height = 26
        Size.Values = (
          85.989583333333330000
          1058.333333333333000000
          615.156250000000000000
          191.822916666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Cantidad Solicitada'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel1: TQRLabel
        Left = 445
        Top = 186
        Width = 35
        Height = 14
        Size.Values = (
          46.302083333333330000
          1471.744791666667000000
          615.156250000000000000
          115.755208333333300000)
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
      object QRLabel19: TQRLabel
        Left = 530
        Top = 186
        Width = 40
        Height = 13
        Size.Values = (
          42.994791666666670000
          1752.864583333333000000
          615.156250000000000000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Total'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRDBText16: TQRDBText
        Left = 509
        Top = 138
        Width = 62
        Height = 14
        Size.Values = (
          46.302083333333330000
          1683.411458333333000000
          456.406250000000000000
          205.052083333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Q2
        DataField = 'hautorizacion'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel16: TQRLabel
        Left = 406
        Top = 139
        Width = 92
        Height = 14
        Size.Values = (
          46.302083333333330000
          1342.760416666667000000
          459.713541666666700000
          304.270833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Hora Autorizacion'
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
      object QRLabel12: TQRLabel
        Left = 406
        Top = 124
        Width = 99
        Height = 14
        Size.Values = (
          46.302083333333330000
          1342.760416666667000000
          410.104166666666700000
          327.421875000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Fecha Autorizacion'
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
      object QRLabel7: TQRLabel
        Left = 224
        Top = 93
        Width = 39
        Height = 14
        Size.Values = (
          46.302083333333330000
          740.833333333333300000
          307.578125000000000000
          128.984375000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Solicita'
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
      object QRDBText11: TQRDBText
        Left = 271
        Top = 112
        Width = 56
        Height = 14
        Size.Values = (
          46.302083333333330000
          896.276041666666700000
          370.416666666666700000
          185.208333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Q2
        DataField = 'autorizacion'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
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
      object QRLabel10: TQRLabel
        Left = 224
        Top = 112
        Width = 43
        Height = 14
        Size.Values = (
          46.302083333333330000
          740.833333333333300000
          370.416666666666700000
          142.213541666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Autoriza'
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
      object QRDBText6: TQRDBText
        Left = 109
        Top = 112
        Width = 34
        Height = 14
        Size.Values = (
          46.302083333333330000
          360.494791666666700000
          370.416666666666700000
          112.447916666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Q2
        DataField = 'destino'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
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
      object QRDBText5: TQRDBText
        Left = 109
        Top = 93
        Width = 30
        Height = 14
        Size.Values = (
          46.302083333333330000
          360.494791666666700000
          307.578125000000000000
          99.218750000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Q2
        DataField = 'origen'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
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
      object QRDBText10: TQRDBText
        Left = 271
        Top = 93
        Width = 38
        Height = 14
        Size.Values = (
          46.302083333333330000
          896.276041666666700000
          307.578125000000000000
          125.677083333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Q2
        DataField = 'operado'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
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
      object QRDBText12: TQRDBText
        Left = 509
        Top = 93
        Width = 35
        Height = 14
        Size.Values = (
          46.302083333333330000
          1683.411458333333000000
          307.578125000000000000
          115.755208333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Q2
        DataField = 'Ingreso'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        Mask = 'dd-MM-yyyy'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRDBText15: TQRDBText
        Left = 509
        Top = 125
        Width = 31
        Height = 14
        Size.Values = (
          46.302083333333330000
          1683.411458333333000000
          413.411458333333300000
          102.526041666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Q2
        DataField = 'acepta'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        Mask = 'dd-MM-yyyy'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRDBText13: TQRDBText
        Left = 509
        Top = 109
        Width = 40
        Height = 14
        Size.Values = (
          46.302083333333330000
          1683.411458333333000000
          360.494791666666700000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Q2
        DataField = 'hingreso'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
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
      object QRLabel15: TQRLabel
        Left = 405
        Top = 109
        Width = 73
        Height = 14
        Size.Values = (
          46.302083333333330000
          1339.453125000000000000
          360.494791666666700000
          241.432291666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Hora Ingreso'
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
        Left = 405
        Top = 93
        Width = 86
        Height = 14
        Size.Values = (
          46.302083333333330000
          1339.453125000000000000
          307.578125000000000000
          284.427083333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Fecha Ingreso'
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
      object QRLabel14: TQRLabel
        Left = 314
        Top = 66
        Width = 22
        Height = 14
        Size.Values = (
          46.302083333333330000
          1038.489583333333000000
          218.281250000000000000
          72.760416666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Pag:'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRSysData2: TQRSysData
        Left = 342
        Top = 66
        Width = 68
        Height = 14
        Size.Values = (
          46.302083333333330000
          1131.093750000000000000
          218.281250000000000000
          224.895833333333300000)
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
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Text = ''
        Transparent = False
        ExportAs = exptText
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel17: TQRLabel
        Left = 485
        Top = 186
        Width = 40
        Height = 14
        Size.Values = (
          46.302083333333330000
          1604.036458333333000000
          615.156250000000000000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Costo'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel18: TQRLabel
        Left = 416
        Top = 66
        Width = 81
        Height = 14
        Size.Values = (
          46.302083333333330000
          1375.833333333333000000
          218.281250000000000000
          267.890625000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Bodega Destino'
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
      object QRLabel28: TQRLabel
        Left = 314
        Top = 81
        Width = 49
        Height = 14
        Size.Values = (
          46.302083333333330000
          1038.489583333333000000
          267.890625000000000000
          162.057291666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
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
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object qrlabelidcd: TQRLabel
        Left = 368
        Top = 81
        Width = 55
        Height = 14
        Size.Values = (
          46.302083333333330000
          1217.083333333333000000
          267.890625000000000000
          181.901041666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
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
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel29: TQRLabel
        Left = 384
        Top = 186
        Width = 50
        Height = 26
        Size.Values = (
          85.989583333333330000
          1270.000000000000000000
          615.156250000000000000
          165.364583333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Cantidad Entregada'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
    end
    object QRChildBand1: TQRChildBand
      Left = 30
      Top = 329
      Width = 575
      Height = 88
      AlignToBottom = True
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        291.041666666666700000
        1901.692708333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      ParentBand = QRBand2
      PrintOrder = cboAfterParent
      object QRLabel21: TQRLabel
        Left = 16
        Top = 22
        Width = 163
        Height = 16
        Size.Values = (
          52.916666666666670000
          52.916666666666670000
          72.760416666666670000
          539.088541666666700000)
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
      object QRLabel23: TQRLabel
        Left = 55
        Top = 44
        Width = 70
        Height = 14
        Size.Values = (
          46.302083333333330000
          181.901041666666700000
          145.520833333333300000
          231.510416666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'SOLICITANTE'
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
      object QRLabel27: TQRLabel
        Left = 200
        Top = 22
        Width = 163
        Height = 16
        Size.Values = (
          52.916666666666670000
          661.458333333333300000
          72.760416666666670000
          539.088541666666700000)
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
      object QRLabel25: TQRLabel
        Left = 211
        Top = 44
        Width = 130
        Height = 14
        Size.Values = (
          46.302083333333330000
          697.838541666666700000
          145.520833333333300000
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
      object QRLabel24: TQRLabel
        Left = 384
        Top = 22
        Width = 163
        Height = 16
        Size.Values = (
          52.916666666666670000
          1270.000000000000000000
          72.760416666666670000
          539.088541666666700000)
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
      object QRLabel26: TQRLabel
        Left = 405
        Top = 44
        Width = 118
        Height = 14
        Size.Values = (
          46.302083333333330000
          1339.453125000000000000
          145.520833333333300000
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
  object Table1: TADOTable
    Connection = ModuloBD.bd_sqlserver
    TableName = 'conf_sistema'
    Left = 104
    Top = 112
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
  object Q1: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT ar.id_articulo as id, ar.NOMBRE as nombre, np.cantidad as' +
        ' cantidad, np.cantidad_entregada, un.NOMBRE as unidad, np.costo ' +
        'as costo,(np.cantidad * np.costo) as total '
      
        'FROM articulo ar,unidad un,conversion_unid cu, nota_pedido_detal' +
        'le np '
      
        'WHERE ar.id_articulo=cu.ID_ARTICULO and id_unid_inventario=un.ID' +
        '_UNIDAD and np.id_Articulo=ar.id_Articulo and np.id_pedido=6547 '
      'ORDER BY ar.NOMBRE asc')
    Left = 312
    Top = 8
    object Q1id: TAutoIncField
      FieldName = 'id'
      ReadOnly = True
    end
    object Q1nombre: TWideStringField
      FieldName = 'nombre'
      Size = 200
    end
    object Q1cantidad: TBCDField
      FieldName = 'cantidad'
      Precision = 11
      Size = 2
    end
    object Q1unidad: TWideStringField
      FieldName = 'unidad'
      Size = 15
    end
    object Q1costo: TBCDField
      FieldName = 'costo'
      DisplayFormat = '0.00'
      EditFormat = '0.0'
      Precision = 12
      Size = 2
    end
    object Q1total: TFMTBCDField
      FieldName = 'total'
      ReadOnly = True
      DisplayFormat = '0.00'
      EditFormat = '0.00'
      Precision = 24
      Size = 4
    end
    object Q1cantidad_entregada: TBCDField
      FieldName = 'cantidad_entregada'
      Precision = 12
      Size = 2
    end
  end
  object Q2: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    SQL.Strings = (
      
        'select npd.id_pedido,b.NOMBRE as origen,bb.NOMBRE as destino,npd' +
        '.descripcion as descr,npd.observacion as obs,op.NOMBRE as operad' +
        'o,(Case When npd.op_autoriza=0 Then "Pendiente" ELSE opp.NOMBRE ' +
        'END) as autorizacion ,npd.fecha_ingreso as Ingreso,npd.fecha_ace' +
        'ptacion as acepta,(Case When npd.fecha_aceptacion is Null THEN "' +
        '" ELSE npd.fecha_aceptacion end) as estado, (Case When npd.Hora_' +
        'ingreso="00:00:00" THEN "" ELSE npd.hora_ingreso end) as hingres' +
        'o,(Case When npd.Hora_autorizacion="00:00:00" THEN "" ELSE npd.h' +
        'ora_autorizacion end) as hautorizacion from nota_pedido npd, bod' +
        'ega b, bodega bb,operador op,operador opp where npd.bodega_orige' +
        'n=b.id_bodega and npd.bodega_destino=bb.id_bodega  and op.ID_OPE' +
        'RADOR=npd.op_ingresa and opp.ID_OPERADOR=npd.op_ingresa ')
    Left = 272
    Top = 8
  end
  object DataSource1: TDataSource
    DataSet = Table1
    Left = 190
    Top = 6
  end
end
