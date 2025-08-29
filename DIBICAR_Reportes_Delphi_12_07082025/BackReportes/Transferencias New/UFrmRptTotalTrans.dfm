object FrmRptTotalTransfer: TFrmRptTotalTransfer
  Left = 205
  Top = 71
  Caption = 'FrmRptTotalTransfer'
  ClientHeight = 843
  ClientWidth = 1049
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Scaled = False
  TextHeight = 13
  object QuickRep1: TQuickRep
    Left = 0
    Top = 0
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
        Caption = 'Informe de Traspasos'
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
      Top = 326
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
        Left = 134
        Top = 5
        Width = 119
        Height = 23
        Size.Values = (
          47.625000000000000000
          283.104166666666700000
          10.583333333333330000
          251.354166666666700000)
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
      object QRDBText4: TQRDBText
        Left = 432
        Top = 5
        Width = 339
        Height = 23
        Size.Values = (
          47.625000000000000000
          915.458333333333300000
          10.583333333333330000
          717.020833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'descrip_traspaso'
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
      object QRExpr6: TQRExpr
        Left = 773
        Top = 5
        Width = 136
        Height = 21
        Size.Values = (
          44.979166666666670000
          1635.125000000000000000
          10.583333333333330000
          288.395833333333300000)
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
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'ADOQuery1.TOTAL'
        Mask = '#,0.00'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 9
      end
      object QRDBText10: TQRDBText
        Left = 11
        Top = 4
        Width = 100
        Height = 21
        Size.Values = (
          44.979166666666670000
          23.812500000000000000
          7.937500000000000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'NroFolio'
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
        Left = 255
        Top = 5
        Width = 176
        Height = 23
        Size.Values = (
          47.625000000000000000
          539.750000000000000000
          10.583333333333330000
          373.062500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'NOMBRE'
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
    end
    object QRBand4: TQRBand
      Left = 47
      Top = 438
      Width = 926
      Height = 83
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        175.683333333333300000
        1960.033333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRLabel4: TQRLabel
        Left = 675
        Top = 51
        Width = 64
        Height = 21
        Size.Values = (
          44.450000000000000000
          1428.750000000000000000
          107.950000000000000000
          135.466666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'SubTotal'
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
      object QRExpr2: TQRExpr
        Left = 773
        Top = 51
        Width = 136
        Height = 21
        Size.Values = (
          44.979166666666670000
          1635.125000000000000000
          108.479166666666700000
          288.395833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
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
        Expression = 'SUM(ADOQuery1.TOTAL)'
        Mask = '#,0.00'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRShape2: TQRShape
        Left = 0
        Top = 8
        Width = 919
        Height = 1
        Size.Values = (
          2.645833333333333000
          0.000000000000000000
          15.875000000000000000
          1944.687500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRDBText11: TQRDBText
        Left = 309
        Top = 51
        Width = 66
        Height = 21
        Size.Values = (
          44.450000000000000000
          654.050000000000000000
          107.950000000000000000
          139.700000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'BOrigen'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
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
        Left = 554
        Top = 16
        Width = 73
        Height = 21
        Size.Values = (
          44.450000000000000000
          1172.633333333333000000
          33.866666666666670000
          154.516666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'BDestino'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel7: TQRLabel
        Left = 379
        Top = 16
        Width = 159
        Height = 24
        Size.Values = (
          50.800000000000000000
          802.216666666666700000
          33.866666666666670000
          336.550000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Bodega que Recibe:'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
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
        Left = 4
        Top = 51
        Width = 282
        Height = 24
        Size.Values = (
          50.800000000000000000
          8.466666666666667000
          107.950000000000000000
          596.900000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Subtotal Traspasos desde Bodega :'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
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
      object QRShape5: TQRShape
        Left = 0
        Top = 76
        Width = 919
        Height = 1
        Size.Values = (
          2.645833333333333000
          0.000000000000000000
          161.395833333333300000
          1944.687500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsRectangle
        VertAdjust = 0
      end
    end
    object meth: TQRGroup
      Left = 47
      Top = 229
      Width = 926
      Height = 14
      Frame.Style = psInsideFrame
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        29.633333333333330000
        1960.033333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'ADOQuery1.bodorigen'
      FooterBand = QRBand4
      Master = QuickRep1
      ReprintOnNewPage = False
    end
    object QRBand2: TQRBand
      Left = 47
      Top = 179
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
      BandType = rbColumnHeader
      object Label1: TLabel
        Left = 320
        Top = 8
        Width = 38
        Height = 16
        Caption = 'Label1'
      end
      object fecha: TQRLabel
        Left = 140
        Top = 15
        Width = 631
        Height = 21
        Size.Values = (
          44.979166666666700000
          296.333333333333000000
          31.750000000000000000
          1336.145833333330000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'fecha'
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
    object QRBand5: TQRBand
      Left = 47
      Top = 707
      Width = 926
      Height = 27
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        57.150000000000000000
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
      Top = 521
      Width = 926
      Height = 101
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        213.783333333333300000
        1960.033333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbSummary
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
      object QRExpr4: TQRExpr
        Left = 750
        Top = 20
        Width = 161
        Height = 21
        Size.Values = (
          44.979166666666670000
          1587.500000000000000000
          42.333333333333330000
          341.312500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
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
        Expression = 'SUM(ADOQuery1.TOTAL)'
        Mask = '#,0.00'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel6: TQRLabel
        Left = 675
        Top = 20
        Width = 40
        Height = 21
        Size.Values = (
          44.450000000000000000
          1428.750000000000000000
          42.333333333333330000
          84.666666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Total:'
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
    object QRGroup1: TQRGroup
      Left = 47
      Top = 243
      Width = 926
      Height = 83
      Frame.Style = psInsideFrame
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        175.683333333333300000
        1960.033333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'ADOQuery1.boddestino'
      FooterBand = QRBand7
      Master = QuickRep1
      ReprintOnNewPage = False
      object QRShape4: TQRShape
        Left = 6
        Top = 48
        Width = 919
        Height = 30
        Size.Values = (
          63.500000000000000000
          13.229166666666670000
          100.541666666666700000
          1944.687500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLabel10: TQRLabel
        Left = 10
        Top = 53
        Width = 100
        Height = 24
        Size.Values = (
          50.270833333333330000
          21.166666666666670000
          111.125000000000000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'N'#186' Folio'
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
      object QRLabel14: TQRLabel
        Left = 132
        Top = 53
        Width = 48
        Height = 21
        Size.Values = (
          44.450000000000000000
          279.400000000000000000
          112.183333333333300000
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
      object QRLabel15: TQRLabel
        Left = 435
        Top = 53
        Width = 92
        Height = 21
        Size.Values = (
          44.450000000000000000
          920.750000000000000000
          112.183333333333300000
          194.733333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Comentario'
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
      object QRLabel18: TQRLabel
        Left = 6
        Top = 20
        Width = 159
        Height = 24
        Size.Values = (
          50.800000000000000000
          12.700000000000000000
          42.333333333333330000
          336.550000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Bodega que Recibe:'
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
      object QRDBText14: TQRDBText
        Left = 181
        Top = 20
        Width = 73
        Height = 21
        Size.Values = (
          44.450000000000000000
          383.116666666666700000
          42.333333333333330000
          154.516666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'BDestino'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel20: TQRLabel
        Left = 818
        Top = 53
        Width = 85
        Height = 21
        Size.Values = (
          44.450000000000000000
          1731.433333333333000000
          112.183333333333300000
          179.916666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Total c/IVA'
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
      object QRLabel21: TQRLabel
        Left = 254
        Top = 53
        Width = 76
        Height = 21
        Size.Values = (
          44.450000000000000000
          537.633333333333300000
          112.183333333333300000
          160.866666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Operador'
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
        Top = -1
        Width = 154
        Height = 24
        Size.Values = (
          50.800000000000000000
          12.700000000000000000
          -2.116666666666667000
          325.966666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Bodega que Envia :'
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
        Left = 181
        Top = -1
        Width = 66
        Height = 21
        Size.Values = (
          44.450000000000000000
          383.116666666666700000
          -2.116666666666667000
          139.700000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'BOrigen'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
    end
    object QRBand7: TQRBand
      Left = 47
      Top = 355
      Width = 926
      Height = 83
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        175.683333333333300000
        1960.033333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRLabel1: TQRLabel
        Left = 675
        Top = 51
        Width = 64
        Height = 21
        Size.Values = (
          44.450000000000000000
          1428.750000000000000000
          107.950000000000000000
          135.466666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'SubTotal'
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
      object QRExpr1: TQRExpr
        Left = 773
        Top = 54
        Width = 136
        Height = 21
        Size.Values = (
          44.979166666666670000
          1635.125000000000000000
          113.770833333333300000
          288.395833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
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
        Expression = 'SUM(ADOQuery1.TOTAL)'
        Mask = '#,0.00'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRShape3: TQRShape
        Left = 0
        Top = 8
        Width = 919
        Height = 1
        Size.Values = (
          2.645833333333333000
          0.000000000000000000
          15.875000000000000000
          1944.687500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRDBText3: TQRDBText
        Left = 181
        Top = 15
        Width = 66
        Height = 21
        Size.Values = (
          44.450000000000000000
          383.116666666666700000
          31.750000000000000000
          139.700000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'BOrigen'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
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
        Left = 181
        Top = 40
        Width = 73
        Height = 21
        Size.Values = (
          44.450000000000000000
          383.116666666666700000
          84.666666666666670000
          154.516666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'BDestino'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel3: TQRLabel
        Left = 6
        Top = 40
        Width = 159
        Height = 24
        Size.Values = (
          50.800000000000000000
          12.700000000000000000
          84.666666666666670000
          336.550000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Bodega que Recibe:'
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
        Left = 6
        Top = 15
        Width = 154
        Height = 24
        Size.Values = (
          50.800000000000000000
          12.700000000000000000
          31.750000000000000000
          325.966666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Bodega que Envia :'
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
      Top = 622
      Width = 926
      Height = 85
      AlignToBottom = True
      BeforePrint = ChildBand1BeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        179.916666666666700000
        1960.033333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      ParentBand = QRBand6
      PrintOrder = cboAfterParent
      object qrl_jefe: TQRLabel
        Left = 675
        Top = 45
        Width = 185
        Height = 21
        Size.Values = (
          44.450000000000000000
          1428.750000000000000000
          95.250000000000000000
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
        Left = 634
        Top = 25
        Width = 281
        Height = 25
        Size.Values = (
          52.916666666666670000
          1341.437500000000000000
          52.916666666666670000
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
        Left = 389
        Top = 45
        Width = 157
        Height = 21
        Size.Values = (
          44.450000000000000000
          823.383333333333300000
          95.250000000000000000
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
        Left = 324
        Top = 25
        Width = 281
        Height = 25
        Size.Values = (
          52.916666666666670000
          685.270833333333300000
          52.916666666666670000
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
        Left = 50
        Top = 45
        Width = 213
        Height = 21
        Size.Values = (
          44.450000000000000000
          105.833333333333300000
          95.250000000000000000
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
        Left = 14
        Top = 25
        Width = 281
        Height = 25
        Size.Values = (
          52.916666666666670000
          29.104166666666670000
          52.916666666666670000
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
  object ADOTable1: TADOTable
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    TableName = 'conf_sistema'
    Left = 96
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
  object ADOQuery1: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    CommandTimeout = 120
    Parameters = <>
    SQL.Strings = (
      
        'select t.id_transferencia as [NroFolio], t.fecha as [fecha], t.i' +
        'd_borigen AS bodorigen, t.id_bdestino as boddestino,t.id_mov, SU' +
        'M(d.Cant*((d.preciounit*0.19)+d.costounit)) AS TOTAL,'
      
        'b.NOMBRE as [BOrigen],b2.NOMBRE as [BDestino], p.NOMBRE,  CONCAT' +
        '(t.DESCRIPCION, '#39' - '#39', t.COMENTARIO) as [descrip_traspaso]'
      
        'from transferenciahist t, detmovart d, bodega b, bodega b2, oper' +
        'ador p'
      
        'where t.id_mov=d.ID_mov  and t.id_mov>883 and t.id_mov<1085 and ' +
        'd.Mov=1 and t.ID_BORIGEN=b.ID_BODEGA and t.ID_BDESTINO=b2.ID_BOD' +
        'EGA and t.ID_OPERADOR=p.ID_OPERADOR'
      
        'group by t.id_transferencia, t.fecha, t.id_mov, b.NOMBRE, b2.NOM' +
        'BRE, p.NOMBRE, t.DESCRIPCION, t.COMENTARIO,t.id_borigen, t.id_bd' +
        'estino'
      'UNION'
      
        'select t.id_transferencia as [NroFolio], t.fecha as [fecha], t.i' +
        'd_borigen AS bodorigen,t.id_bdestino as boddestino, t.id_mov,SUM' +
        '(d.Cant*((d.preciounit*0.19)+d.costounit)) AS TOTAL,'
      
        'b.NOMBRE as [BOrigen], b2.NOMBRE as [BDestino], p.NOMBRE, CONCAT' +
        '(t.DESCRIPCION, '#39' - '#39', t.COMENTARIO) as [descrip_traspaso]'
      
        'from transferenciahist t, detmovart d, bodega b, bodega b2, oper' +
        'ador p'
      
        'where t.id_mov=d.ID_mov  and t.id_mov>883 and t.id_mov<1085 and ' +
        'd.Mov=-1 and t.ID_BORIGEN=b.ID_BODEGA and t.ID_BDESTINO=b2.ID_BO' +
        'DEGA'
      'and t.ID_OPERADOR=p.ID_OPERADOR and t.ID_BDESTINO=2'
      
        'group by t.id_transferencia, t.fecha,  t.id_mov, b.NOMBRE, b2.NO' +
        'MBRE, p.NOMBRE, t.DESCRIPCION, t.COMENTARIO,t.id_borigen, t.id_b' +
        'destino'
      'UNION'
      
        'select t.id_pedido as [NroFolio], t.fecha_aceptacion as [fecha],' +
        ' t.bodega_origen AS bodorigen,t.bodega_destino as boddestino, t.' +
        'id_mov, SUM(d.Cant*((d.preciounit*0.19)+d.costounit)) AS TOTAL,'
      
        'b.NOMBRE as [BOrigen],  b2.NOMBRE as [BDestino], p.nombre, CONCA' +
        'T(t.DESCRIPCION, '#39' - '#39', t.observacion)'
      
        'from nota_pedido_hist t, detmovart d, bodega b, bodega b2, opera' +
        'dor p'
      
        'where t.id_mov=d.ID_mov and d.Mov=1 and t.id_mov>883 and t.id_mo' +
        'v<1085 and t.bodega_origen=b.ID_BODEGA and t.bodega_destino=b2.I' +
        'D_BODEGA'
      'and t.op_autoriza=p.ID_OPERADOR'
      
        'group by t.id_pedido, t.fecha_aceptacion, t.bodega_origen, t.bod' +
        'ega_destino, t.id_mov, b.NOMBRE, b2.NOMBRE, p.NOMBRE, t.OBSERVAC' +
        'ION, t.descripcion'
      'UNION'
      
        'select t.id_transferencia as [NroFolio], t.fecha as [fecha], t.i' +
        'd_borigen AS bodorigen, t.id_bdestino as boddestino,t.id_mov, SU' +
        'M(d.Cant*((d.preciounit*0.19)+d.costounit)) AS TOTAL,'
      
        'b.NOMBRE as [BOrigen],b2.NOMBRE as [BDestino], p.NOMBRE,  CONCAT' +
        '(t.DESCRIPCION, '#39' - '#39', t.COMENTARIO) as [descrip_traspaso]'
      
        'from transferencia t, detmovart d, bodega b, bodega b2, operador' +
        ' p'
      
        'where t.id_mov=d.ID_mov  and t.id_mov>883 and t.id_mov<1085 and ' +
        'd.Mov=1 and t.ID_BORIGEN=b.ID_BODEGA and t.ID_BDESTINO=b2.ID_BOD' +
        'EGA and t.ID_OPERADOR=p.ID_OPERADOR'
      
        'group by t.id_transferencia, t.fecha, t.id_mov, b.NOMBRE, b2.NOM' +
        'BRE, p.NOMBRE, t.DESCRIPCION, t.COMENTARIO, t.id_borigen, t.id_b' +
        'destino'
      'UNION'
      
        'select t.id_transferencia as [NroFolio], t.fecha as [fecha], t.i' +
        'd_borigen AS bodorigen,t.id_bdestino as boddestino, t.id_mov,SUM' +
        '(d.Cant*((d.preciounit*0.19)+d.costounit)) AS TOTAL,'
      
        'b.NOMBRE as [BOrigen], b2.NOMBRE as [BDestino], p.NOMBRE, CONCAT' +
        '(t.DESCRIPCION, '#39' - '#39', t.COMENTARIO) as [descrip_traspaso]'
      
        'from transferencia t, detmovart d, bodega b, bodega b2, operador' +
        ' p'
      
        'where t.id_mov=d.ID_mov  and t.id_mov>883 and t.id_mov<1085 and ' +
        'd.Mov=-1 and t.ID_BORIGEN=b.ID_BODEGA and t.ID_BDESTINO=b2.ID_BO' +
        'DEGA'
      'and t.ID_OPERADOR=p.ID_OPERADOR and t.ID_BDESTINO=2'
      
        'group by t.id_transferencia, t.fecha, t.id_mov, b.NOMBRE, b2.NOM' +
        'BRE, p.NOMBRE,t.DESCRIPCION, t.COMENTARIO, t.id_borigen, t.id_bd' +
        'estino'
      'UNION'
      
        'select t.id_pedido as [NroFolio], t.fecha_aceptacion as [fecha],' +
        ' t.bodega_origen AS bodorigen,t.bodega_destino as boddestino, t.' +
        'id_mov, SUM(d.Cant*((d.preciounit*0.19)+d.costounit)) AS TOTAL,'
      
        'b.NOMBRE as [BOrigen],  b2.NOMBRE as [BDestino], p.nombre, CONCA' +
        'T(t.DESCRIPCION, '#39' - '#39', t.observacion) as [descrip_traspaso]'
      'from nota_pedido t, detmovart d, bodega b, bodega b2, operador p'
      
        'where t.id_mov=d.ID_mov and d.Mov=1  and t.id_mov>883 and t.id_m' +
        'ov<1085 and t.bodega_origen=b.ID_BODEGA and t.bodega_destino=b2.' +
        'ID_BODEGA'
      'and t.op_autoriza=p.ID_OPERADOR'
      
        'group by t.id_pedido, t.fecha_aceptacion, t.bodega_origen, t.bod' +
        'ega_destino, t.id_mov, b.NOMBRE, b2.NOMBRE, p.NOMBRE, t.OBSERVAC' +
        'ION, t.descripcion'
      'order by bodorigen, boddestino, fecha'
      '')
    Left = 160
    Top = 8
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
    Left = 48
    Top = 8
  end
end
