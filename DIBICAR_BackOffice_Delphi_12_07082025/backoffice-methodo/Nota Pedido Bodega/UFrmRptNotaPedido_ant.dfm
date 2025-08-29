object FrmRptNotaPedido: TFrmRptNotaPedido
  Left = 205
  Top = 0
  Caption = 'FrmRptNotaPedido'
  ClientHeight = 874
  ClientWidth = 663
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = True
  Position = poDesigned
  Scaled = False
  PixelsPerInch = 96
  TextHeight = 13
  object QuickRep1: TQuickRep
    Left = 56
    Top = 21
    Width = 653
    Height = 845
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
    ReportTitle = 'Reporte nota Pedido'
    SnapToGrid = True
    Units = MM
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
      Height = 56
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
        185.208333333333300000
        1961.223958333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbTitle
      object QRDBText1: TQRDBText
        Left = 67
        Top = 3
        Width = 58
        Height = 25
        Size.Values = (
          82.682291666666670000
          221.588541666666700000
          9.921875000000000000
          191.822916666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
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
        FontSize = 12
      end
      object QRDBText2: TQRDBText
        Left = 67
        Top = 26
        Width = 55
        Height = 13
        Size.Values = (
          42.994791666666670000
          221.588541666666700000
          85.989583333333330000
          181.901041666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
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
        FontSize = 9
      end
      object QRDBText3: TQRDBText
        Left = 68
        Top = 38
        Width = 52
        Height = 14
        Size.Values = (
          46.302083333333330000
          224.895833333333300000
          125.677083333333300000
          171.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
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
        FontSize = 9
      end
      object QRLabel8: TQRLabel
        Left = 299
        Top = 7
        Width = 178
        Height = 20
        Size.Values = (
          66.145833333333330000
          988.880208333333300000
          23.151041666666670000
          588.697916666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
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
        FontSize = 15
      end
      object npedido: TQRDBText
        Left = 483
        Top = 7
        Width = 74
        Height = 20
        Size.Values = (
          66.145833333333330000
          1597.421875000000000000
          23.151041666666670000
          244.739583333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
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
        FontSize = 15
      end
      object QRDBImage1: TQRDBImage
        Left = 4
        Top = 3
        Width = 55
        Height = 47
        Size.Values = (
          155.442708333333300000
          13.229166666666670000
          9.921875000000000000
          181.901041666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        DataField = 'LOGO'
        DataSet = Table1
      end
    end
    object QRGroup1: TQRGroup
      Left = 30
      Top = 86
      Width = 593
      Height = 89
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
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
        294.348958333333300000
        1961.223958333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Master = QuickRep1
      ReprintOnNewPage = False
      object QRLabel3: TQRLabel
        Left = 14
        Top = 72
        Width = 22
        Height = 14
        Size.Values = (
          46.302083333333330000
          46.302083333333330000
          238.125000000000000000
          72.760416666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Cod.'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel4: TQRLabel
        Left = 112
        Top = 73
        Width = 36
        Height = 14
        Size.Values = (
          46.302083333333330000
          370.416666666666700000
          241.432291666666700000
          119.062500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Articulo'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel5: TQRLabel
        Left = 356
        Top = 74
        Width = 42
        Height = 14
        Size.Values = (
          46.302083333333330000
          1177.395833333333000000
          244.739583333333300000
          138.906250000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Cantidad'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel1: TQRLabel
        Left = 476
        Top = 72
        Width = 33
        Height = 14
        Size.Values = (
          46.302083333333330000
          1574.270833333333000000
          238.125000000000000000
          109.140625000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Unidad'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRDBText5: TQRDBText
        Left = 110
        Top = 5
        Width = 29
        Height = 14
        Size.Values = (
          46.302083333333330000
          363.802083333333300000
          16.536458333333330000
          95.911458333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Q2
        DataField = 'origen'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 10
      end
      object QRDBText6: TQRDBText
        Left = 110
        Top = 23
        Width = 34
        Height = 14
        Size.Values = (
          46.302083333333330000
          363.802083333333300000
          76.067708333333330000
          112.447916666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Q2
        DataField = 'destino'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 10
      end
      object QRLabel2: TQRLabel
        Left = 7
        Top = 5
        Width = 78
        Height = 14
        Size.Values = (
          46.302083333333330000
          23.151041666666670000
          16.536458333333330000
          257.968750000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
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
        FontSize = 10
      end
      object QRLabel6: TQRLabel
        Left = 7
        Top = 23
        Width = 81
        Height = 14
        Size.Values = (
          46.302083333333330000
          23.151041666666670000
          76.067708333333330000
          267.890625000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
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
        FontSize = 10
      end
      object QRLabel7: TQRLabel
        Left = 187
        Top = 5
        Width = 39
        Height = 14
        Size.Values = (
          46.302083333333330000
          618.463541666666700000
          16.536458333333330000
          128.984375000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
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
        FontSize = 10
      end
      object QRLabel10: TQRLabel
        Left = 187
        Top = 23
        Width = 43
        Height = 14
        Size.Values = (
          46.302083333333330000
          618.463541666666700000
          76.067708333333330000
          142.213541666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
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
        FontSize = 10
      end
      object QRLabel11: TQRLabel
        Left = 382
        Top = 5
        Width = 73
        Height = 14
        Size.Values = (
          46.302083333333330000
          1263.385416666667000000
          16.536458333333330000
          241.432291666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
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
        FontSize = 10
      end
      object QRLabel12: TQRLabel
        Left = 382
        Top = 23
        Width = 99
        Height = 14
        Size.Values = (
          46.302083333333330000
          1263.385416666667000000
          76.067708333333330000
          327.421875000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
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
        FontSize = 10
      end
      object QRLabel13: TQRLabel
        Left = 7
        Top = 49
        Width = 55
        Height = 14
        Size.Values = (
          46.302083333333330000
          23.151041666666670000
          162.057291666666700000
          181.901041666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Descripcion'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRDBText4: TQRDBText
        Left = 110
        Top = 49
        Width = 26
        Height = 14
        Size.Values = (
          46.302083333333330000
          363.802083333333300000
          162.057291666666700000
          85.989583333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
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
        FontSize = 10
      end
      object QRDBText10: TQRDBText
        Left = 247
        Top = 5
        Width = 38
        Height = 14
        Size.Values = (
          46.302083333333330000
          816.901041666666700000
          16.536458333333330000
          125.677083333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Q2
        DataField = 'operado'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 10
      end
      object QRDBText11: TQRDBText
        Left = 247
        Top = 23
        Width = 57
        Height = 14
        Size.Values = (
          46.302083333333330000
          816.901041666666700000
          76.067708333333330000
          188.515625000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Q2
        DataField = 'autorizacion'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 10
      end
      object QRDBText12: TQRDBText
        Left = 490
        Top = 5
        Width = 34
        Height = 14
        Size.Values = (
          46.302083333333330000
          1620.572916666667000000
          16.536458333333330000
          112.447916666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Q2
        DataField = 'Ingreso'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 10
      end
      object QRDBText15: TQRDBText
        Left = 490
        Top = 23
        Width = 32
        Height = 14
        Size.Values = (
          46.302083333333330000
          1620.572916666667000000
          76.067708333333330000
          105.833333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Q2
        DataField = 'acepta'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 10
      end
    end
    object QRBand3: TQRBand
      Left = 30
      Top = 175
      Width = 593
      Height = 22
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
        72.760416666666670000
        1961.223958333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbDetail
      object QRDBText7: TQRDBText
        Left = 22
        Top = 6
        Width = 9
        Height = 14
        Size.Values = (
          46.302083333333330000
          72.760416666666670000
          19.843750000000000000
          29.765625000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Q1
        DataField = 'id'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 10
      end
      object QRDBText8: TQRDBText
        Left = 112
        Top = 5
        Width = 35
        Height = 14
        Size.Values = (
          46.302083333333330000
          370.416666666666700000
          16.536458333333330000
          115.755208333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Q1
        DataField = 'nombre'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 10
      end
      object QRDBText9: TQRDBText
        Left = 358
        Top = 5
        Width = 40
        Height = 14
        Size.Values = (
          46.302083333333330000
          1184.010416666667000000
          16.536458333333330000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Q1
        DataField = 'cantidad'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 10
      end
      object QRDBText14: TQRDBText
        Left = 476
        Top = 5
        Width = 31
        Height = 14
        Size.Values = (
          46.302083333333330000
          1574.270833333333000000
          16.536458333333330000
          102.526041666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Q1
        DataField = 'unidad'
        Mask = '#,0.0'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 10
      end
    end
    object QRBand5: TQRBand
      Left = 30
      Top = 197
      Width = 593
      Height = 22
      Frame.DrawTop = True
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        72.760416666666670000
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
      object QRLabel14: TQRLabel
        Left = 530
        Top = 2
        Width = 22
        Height = 14
        Size.Values = (
          46.302083333333330000
          1752.864583333333000000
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
        AutoSize = False
        Color = clWhite
        Data = qrsReportTitle
        Text = ''
        Transparent = False
        ExportAs = exptText
        FontSize = 10
      end
    end
    object ChildBand1: TQRChildBand
      Left = 30
      Top = 197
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
      ParentBand = QRBand3
      PrintOrder = cboAfterParent
    end
  end
  object Table1: TTable
    Active = True
    DatabaseName = 'bdpos'
    TableName = 'conf_sistema'
    Left = 88
    Top = 160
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
    object Table1ERROR: TStringField
      FieldName = 'ERROR'
      FixedChar = True
      Size = 1
    end
    object Table1IMP: TFloatField
      FieldName = 'IMP'
    end
    object Table1PIE1: TStringField
      FieldName = 'PIE1'
      Size = 200
    end
    object Table1PIE2: TStringField
      FieldName = 'PIE2'
      Size = 200
    end
    object Table1PIE3: TStringField
      FieldName = 'PIE3'
      Size = 200
    end
    object Table1PIE4: TStringField
      FieldName = 'PIE4'
      Size = 200
    end
    object Table1PIE5: TStringField
      FieldName = 'PIE5'
      Size = 200
    end
    object Table1PIE6: TStringField
      FieldName = 'PIE6'
      Size = 200
    end
    object Table1PIE7: TStringField
      FieldName = 'PIE7'
      Size = 200
    end
    object Table1PIE8: TStringField
      FieldName = 'PIE8'
      Size = 200
    end
    object Table1PIE9: TStringField
      FieldName = 'PIE9'
      Size = 200
    end
    object Table1PIE10: TStringField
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
    object Table1codigo: TStringField
      FieldName = 'codigo'
      Size = 5
    end
    object Table1w: TIntegerField
      FieldName = 'w'
    end
    object Table1costeo: TIntegerField
      FieldName = 'costeo'
    end
    object Table1IVA: TFloatField
      FieldName = 'IVA'
    end
    object Table1nservidor: TStringField
      FieldName = 'nservidor'
    end
    object Table1arqueo: TIntegerField
      FieldName = 'arqueo'
    end
    object Table1id_local: TIntegerField
      FieldName = 'id_local'
    end
    object Table1glosa_convenio: TStringField
      FieldName = 'glosa_convenio'
      Required = True
      Size = 30
    end
    object Table1pie_adicional: TMemoField
      FieldName = 'pie_adicional'
      BlobType = ftMemo
      Size = 1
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
    object Table1sincronizador: TIntegerField
      FieldName = 'sincronizador'
    end
    object Table1NOMBRE_CLIENTE: TStringField
      FieldName = 'NOMBRE_CLIENTE'
      Size = 50
    end
    object Table1RUT_CLIENTE: TIntegerField
      FieldName = 'RUT_CLIENTE'
    end
    object Table1DV_CLIENTE: TStringField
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
    object Table1COMUNA: TStringField
      FieldName = 'COMUNA'
      Size = 30
    end
    object Table1CIUDAD: TStringField
      FieldName = 'CIUDAD'
      Size = 30
    end
    object Table1ACTIVIDAD_ECONOMICA: TStringField
      FieldName = 'ACTIVIDAD_ECONOMICA'
      Size = 30
    end
    object Table1ID_LOCAL_SII: TIntegerField
      FieldName = 'ID_LOCAL_SII'
    end
    object Table1RUT_DOCTO_ELECTRONICO: TIntegerField
      FieldName = 'RUT_DOCTO_ELECTRONICO'
    end
    object Table1DV_DOCTO_ELECTRONICO: TStringField
      FieldName = 'DV_DOCTO_ELECTRONICO'
      FixedChar = True
      Size = 1
    end
    object Table1NOMBRE_DOCTO_ELECTRONICO: TStringField
      FieldName = 'NOMBRE_DOCTO_ELECTRONICO'
      Size = 200
    end
    object Table1GIRO_DOCTO_ELECTRONICO: TStringField
      FieldName = 'GIRO_DOCTO_ELECTRONICO'
      Size = 200
    end
    object Table1CARPETA_DOCTO_ELECTRONICO: TStringField
      FieldName = 'CARPETA_DOCTO_ELECTRONICO'
      Size = 250
    end
    object Table1OFICINA_SII_DOCTO_ELECTRONICO: TStringField
      FieldName = 'OFICINA_SII_DOCTO_ELECTRONICO'
      Size = 60
    end
    object Table1RESOLUCION_SII: TStringField
      FieldName = 'RESOLUCION_SII'
      Size = 60
    end
    object Table1URL_CONSULTA_BOLETA: TStringField
      FieldName = 'URL_CONSULTA_BOLETA'
      Size = 200
    end
    object Table1URL_SERVICIO_SCOTIAPESOS: TStringField
      FieldName = 'URL_SERVICIO_SCOTIAPESOS'
      Size = 200
    end
    object Table1CASA_MATRIZ_DTE: TStringField
      FieldName = 'CASA_MATRIZ_DTE'
      Size = 200
    end
    object Table1CALLE_CASA_MATRIZ_DTE: TStringField
      FieldName = 'CALLE_CASA_MATRIZ_DTE'
      Size = 200
    end
    object Table1COMUNA_CASA_MATRIZ_DTE: TStringField
      FieldName = 'COMUNA_CASA_MATRIZ_DTE'
      Size = 200
    end
    object Table1CIUDAD_CASA_MATRIZ_DTE: TStringField
      FieldName = 'CIUDAD_CASA_MATRIZ_DTE'
      Size = 200
    end
    object Table1URL_FACTURACION_ACEPTA: TStringField
      FieldName = 'URL_FACTURACION_ACEPTA'
      Size = 200
    end
    object Table1URL_ECOMMERCE: TStringField
      FieldName = 'URL_ECOMMERCE'
      Size = 200
    end
    object Table1URL_SERVIDOR_IMPRESION: TStringField
      FieldName = 'URL_SERVIDOR_IMPRESION'
      Size = 50
    end
    object Table1PUERTO_SERVIDOR_IMPRESION: TStringField
      FieldName = 'PUERTO_SERVIDOR_IMPRESION'
      Size = 10
    end
    object Table1URL_SERVIDOR_SUBE_CLOUD: TStringField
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
  end
  object Q1: TQuery
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'SELECT ar.id_articulo as id,ar.NOMBRE as nombre,np.cantidad as c' +
        'antidad,un.NOMBRE as unidad '
      
        ' FROM articulo ar,unidad un,conversion_unid cu, nota_pedido_deta' +
        'lle np '
      
        ' WHERE ar.id_articulo=cu.ID_ARTICULO and id_unid_inventario=un.I' +
        'D_UNIDAD and np.id_Articulo=ar.id_Articulo '
      'and ar.id_articulo=11'
      ' ORDER BY ar.NOMBRE asc')
    Left = 248
    Top = 368
  end
  object Q2: TQuery
    DatabaseName = 'bdpos'
    Left = 216
    Top = 256
  end
end
