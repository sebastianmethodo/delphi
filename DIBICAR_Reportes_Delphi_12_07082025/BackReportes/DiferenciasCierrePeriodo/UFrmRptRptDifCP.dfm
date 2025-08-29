object FrmRptRptDifCP: TFrmRptRptDifCP
  Left = 0
  Top = 0
  Caption = 'FrmRptRptDifCP'
  ClientHeight = 631
  ClientWidth = 1432
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Scaled = False
  TextHeight = 13
  object Cierre_A4: TQuickRep
    Left = 8
    Top = 8
    Width = 1403
    Height = 992
    Frame.DrawTop = True
    Frame.DrawBottom = True
    Frame.DrawLeft = True
    Frame.DrawRight = True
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
    Page.Orientation = poLandscape
    Page.PaperSize = A4
    Page.Continuous = False
    Page.Values = (
      150.000000000000000000
      2100.000000000000000000
      100.000000000000000000
      2970.000000000000000000
      100.000000000000000000
      150.000000000000000000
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
    ReportTitle = 'Diferencias Cierre de Periodo'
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
    PreviewController = QRPreviewController1
    object QRBand11: TQRBand
      Left = 47
      Top = 371
      Width = 1285
      Height = 24
      Frame.DrawBottom = True
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        50.800000000000000000
        2719.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbDetail
      object QRDBText19: TQRDBText
        Left = 0
        Top = 0
        Width = 39
        Height = 24
        Size.Values = (
          50.270833333333330000
          0.000000000000000000
          0.000000000000000000
          82.020833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'id_articulo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRExpr46: TQRExpr
        Left = 885
        Top = 0
        Width = 75
        Height = 19
        Size.Values = (
          39.687500000000000000
          1873.250000000000000000
          0.000000000000000000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 
          '(ADOQuery1.sinicial+ADOQuery1.scompras+ADOQuery1.ProduccionSTock' +
          '-ADOQuery1.consumo_directo-ADOQuery1.RebajeProduccion-(ADOQuery1' +
          '.sventas+ADOQuery1.rebaje_eventos))-ADOQuery1.mermas+(ADOQuery1.' +
          'CantAjusteBodega)'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRDBText20: TQRDBText
        Left = 46
        Top = 0
        Width = 216
        Height = 21
        Size.Values = (
          44.979166666666670000
          97.895833333333330000
          0.000000000000000000
          457.729166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'nombre'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText21: TQRDBText
        Left = 260
        Top = 0
        Width = 48
        Height = 21
        Size.Values = (
          44.979166666666670000
          550.333333333333300000
          0.000000000000000000
          100.541666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'abrev'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '##.##,##'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRExpr47: TQRExpr
        Left = 708
        Top = 0
        Width = 69
        Height = 19
        Size.Values = (
          39.687500000000000000
          1497.541666666667000000
          0.000000000000000000
          145.520833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'ADOQuery1.sventas+ADOQuery1.rebaje_eventos'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr48: TQRExpr
        Left = 364
        Top = 0
        Width = 63
        Height = 19
        Size.Values = (
          39.687500000000000000
          769.937500000000000000
          0.000000000000000000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'ADOQuery1.scompras'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr50: TQRExpr
        Left = 644
        Top = 0
        Width = 63
        Height = 19
        Size.Values = (
          39.687500000000000000
          1362.604166666667000000
          0.000000000000000000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'ADOQuery1.sfinal'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr51: TQRExpr
        Left = 309
        Top = 0
        Width = 54
        Height = 19
        Size.Values = (
          39.687500000000000000
          653.520833333333300000
          0.000000000000000000
          113.770833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'ADOQuery1.sinicial'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr53: TQRExpr
        Left = 1124
        Top = 0
        Width = 73
        Height = 19
        Size.Values = (
          39.687500000000000000
          2379.045138888889000000
          0.000000000000000000
          154.340277777777800000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'ADOQuery1.costo'
        Mask = '#,#.00'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr57: TQRExpr
        Left = 580
        Top = 0
        Width = 63
        Height = 19
        Size.Values = (
          39.687500000000000000
          1227.666666666667000000
          0.000000000000000000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'ADOQuery1.consumo_directo'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr77: TQRExpr
        Left = 1198
        Top = 0
        Width = 85
        Height = 19
        Size.Values = (
          39.687500000000000000
          2535.590277777778000000
          0.000000000000000000
          180.798611111111100000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 
          '(ADOQuery1.sfinal-((ADOQuery1.sinicial+ADOQuery1.scompras+ADOQue' +
          'ry1.ProduccionSTock-ADOQuery1.consumo_directo-ADOQuery1.RebajePr' +
          'oduccion-(ADOQuery1.sventas+ADOQuery1.rebaje_eventos))-ADOQuery1' +
          '.mermas+(ADOQuery1.CantAjusteBodega)))*ADOQuery1.costo'
        Mask = '#,#.00'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr56: TQRExpr
        Left = 428
        Top = 0
        Width = 75
        Height = 19
        Size.Values = (
          39.687500000000000000
          904.875000000000000000
          0.000000000000000000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'ADOQuery1.ProduccionSTock'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr64: TQRExpr
        Left = 504
        Top = 0
        Width = 75
        Height = 19
        Size.Values = (
          39.687500000000000000
          1066.270833333333000000
          0.000000000000000000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'ADOQuery1.RebajeProduccion'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr54: TQRExpr
        Left = 961
        Top = 0
        Width = 75
        Height = 19
        Size.Values = (
          39.687500000000000000
          2034.645833333333000000
          0.000000000000000000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 
          'ADOQuery1.sfinal-((ADOQuery1.sinicial+ADOQuery1.scompras+ADOQuer' +
          'y1.ProduccionSTock-ADOQuery1.consumo_directo-ADOQuery1.RebajePro' +
          'duccion-(ADOQuery1.sventas+ADOQuery1.rebaje_eventos))-ADOQuery1.' +
          'mermas+(ADOQuery1.CantAjusteBodega))'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr1: TQRExpr
        Left = 777
        Top = 0
        Width = 50
        Height = 19
        Size.Values = (
          39.687500000000000000
          1644.826388888889000000
          0.000000000000000000
          105.833333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'ADOQuery1.mermas'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr2: TQRExpr
        Left = 828
        Top = 0
        Width = 56
        Height = 19
        Size.Values = (
          39.687500000000000000
          1752.864583333333000000
          0.000000000000000000
          119.062500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'ADOQuery1.CantAjusteBodega'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr3: TQRExpr
        Left = 1038
        Top = 0
        Width = 85
        Height = 19
        Size.Values = (
          39.687500000000000000
          2196.041666666667000000
          0.000000000000000000
          180.798611111111100000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'ADOQuery1.CostoInvFinalReal-ADOQuery1.CostoInvFinalTeorico'
        Mask = '#,#.00'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object QRBand12: TQRBand
      Left = 47
      Top = 47
      Width = 1285
      Height = 151
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        319.616666666666700000
        2719.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbTitle
      object QRLabel28: TQRLabel
        Left = 1025
        Top = 12
        Width = 236
        Height = 70
        Size.Values = (
          148.166666666666700000
          2169.583333333333000000
          26.458333333333330000
          500.062500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'Costo Diferencias Cierre de Periodo'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -23
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 14
      end
      object QRDBImage3: TQRDBImage
        Left = 0
        Top = 1
        Width = 131
        Height = 104
        Size.Values = (
          219.604166666666700000
          0.000000000000000000
          2.645833333333333000
          277.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        DataField = 'Logo'
        DataSet = ADOTable1
        Stretch = True
      end
      object QRDBText22: TQRDBText
        Left = 162
        Top = 11
        Width = 63
        Height = 21
        Size.Values = (
          44.450000000000000000
          342.900000000000000000
          23.283333333333330000
          133.350000000000000000)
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
      object QRDBText23: TQRDBText
        Left = 162
        Top = 31
        Width = 55
        Height = 19
        Size.Values = (
          40.216666666666670000
          342.900000000000000000
          65.616666666666670000
          116.416666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = ADOTable1
        DataField = 'Direccion'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRDBText24: TQRDBText
        Left = 162
        Top = 50
        Width = 49
        Height = 19
        Size.Values = (
          40.216666666666670000
          342.900000000000000000
          105.833333333333300000
          103.716666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = ADOTable1
        DataField = 'Telefono'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel38: TQRLabel
        Left = 267
        Top = 50
        Width = 13
        Height = 19
        Size.Values = (
          40.216666666666670000
          565.150000000000000000
          105.833333333333300000
          27.516666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = ' - '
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
        FontSize = 8
      end
      object QRDBText25: TQRDBText
        Left = 280
        Top = 50
        Width = 23
        Height = 19
        Size.Values = (
          40.216666666666670000
          592.666666666666700000
          105.833333333333300000
          48.683333333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = ADOTable1
        DataField = 'Fax'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel52: TQRLabel
        Left = 1074
        Top = 115
        Width = 39
        Height = 19
        Size.Values = (
          40.216666666666670000
          2273.300000000000000000
          243.416666666666700000
          82.550000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Finicio'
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
        FontSize = 8
      end
      object QRLabel54: TQRLabel
        Left = 1173
        Top = 115
        Width = 87
        Height = 19
        Size.Values = (
          39.687500000000000000
          2481.791666666667000000
          243.416666666666700000
          185.208333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'ftermino'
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
        FontSize = 8
      end
      object QRLabel55: TQRLabel
        Left = 1070
        Top = 90
        Width = 71
        Height = 19
        Size.Values = (
          40.216666666666670000
          2264.833333333333000000
          190.500000000000000000
          150.283333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        Caption = 'Fecha Inicio'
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
        FontSize = 8
      end
      object QRLabel56: TQRLabel
        Left = 1174
        Top = 90
        Width = 87
        Height = 19
        Size.Values = (
          40.216666666666670000
          2484.966666666667000000
          190.500000000000000000
          184.150000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        Caption = 'Fecha Termino'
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
        FontSize = 8
      end
    end
    object QRBand13: TQRBand
      Left = 47
      Top = 198
      Width = 1285
      Height = 119
      Frame.DrawTop = True
      Frame.DrawBottom = True
      AlignToBottom = False
      Color = clSilver
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        251.883333333333300000
        2719.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbColumnHeader
      object QRLabel61: TQRLabel
        Left = 0
        Top = 0
        Width = 24
        Height = 19
        Size.Values = (
          40.216666666666670000
          0.000000000000000000
          0.000000000000000000
          50.800000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Cod'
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
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel62: TQRLabel
        Left = 50
        Top = 0
        Width = 121
        Height = 41
        Size.Values = (
          87.312500000000000000
          105.833333333333300000
          0.000000000000000000
          256.645833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'Nombre del Art'#237'culo'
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
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel63: TQRLabel
        Left = 309
        Top = 20
        Width = 54
        Height = 94
        Frame.DrawLeft = True
        Size.Values = (
          198.437500000000000000
          653.520833333333300000
          42.333333333333330000
          113.770833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Invent Inicial Real'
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
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel64: TQRLabel
        Left = 644
        Top = 20
        Width = 63
        Height = 94
        Frame.DrawLeft = True
        Size.Values = (
          198.437500000000000000
          1362.604166666667000000
          42.333333333333330000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Invent Final Declarado'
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
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel65: TQRLabel
        Left = 708
        Top = 20
        Width = 69
        Height = 94
        Frame.DrawLeft = True
        Size.Values = (
          198.437500000000000000
          1497.541666666667000000
          42.333333333333330000
          145.520833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Uso Ideal (Unid.Inv) Rebaje de Eventos y Ventas'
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
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel66: TQRLabel
        Left = 885
        Top = 18
        Width = 75
        Height = 94
        Frame.DrawLeft = True
        Size.Values = (
          198.437500000000000000
          1874.131944444444000000
          37.482638888888890000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Stock Final Sistema (A+B+C-D-E-G-H+I)  '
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
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel67: TQRLabel
        Left = 260
        Top = 0
        Width = 48
        Height = 41
        Size.Values = (
          87.312500000000000000
          550.333333333333300000
          0.000000000000000000
          100.541666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Unidad de Inv'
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
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel68: TQRLabel
        Left = 364
        Top = 20
        Width = 63
        Height = 94
        Frame.DrawLeft = True
        Size.Values = (
          198.437500000000000000
          769.937500000000000000
          42.333333333333330000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Compras (Unid Inv)'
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
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel71: TQRLabel
        Left = 1198
        Top = 18
        Width = 85
        Height = 94
        Frame.DrawTop = True
        Frame.DrawLeft = True
        Frame.DrawRight = True
        Size.Values = (
          198.437500000000000000
          2535.590277777778000000
          37.482638888888890000
          180.798611111111100000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Costo Diferencia Stock'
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
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel76: TQRLabel
        Left = 580
        Top = 20
        Width = 63
        Height = 94
        Frame.DrawLeft = True
        Size.Values = (
          198.437500000000000000
          1227.666666666667000000
          42.333333333333330000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        BiDiMode = bdLeftToRight
        ParentBiDiMode = False
        Caption = 'Consumos Directos'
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
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel46: TQRLabel
        Left = 309
        Top = 0
        Width = 54
        Height = 19
        Frame.DrawTop = True
        Frame.DrawBottom = True
        Frame.DrawLeft = True
        Size.Values = (
          39.687500000000000000
          653.520833333333300000
          0.000000000000000000
          113.770833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'A'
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
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel53: TQRLabel
        Left = 364
        Top = 0
        Width = 63
        Height = 19
        Frame.DrawTop = True
        Frame.DrawBottom = True
        Frame.DrawLeft = True
        Size.Values = (
          39.687500000000000000
          769.937500000000000000
          0.000000000000000000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'B'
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
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel57: TQRLabel
        Left = 428
        Top = 20
        Width = 75
        Height = 94
        Frame.DrawLeft = True
        Size.Values = (
          198.437500000000000000
          904.875000000000000000
          42.333333333333330000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Producci'#243'n  Stock AE'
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
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel58: TQRLabel
        Left = 504
        Top = 20
        Width = 75
        Height = 94
        Frame.DrawLeft = True
        Size.Values = (
          198.437500000000000000
          1066.270833333333000000
          42.333333333333330000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Rebajes para producir AE (Unid.Inv)'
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
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel83: TQRLabel
        Left = 428
        Top = 0
        Width = 75
        Height = 19
        Frame.DrawTop = True
        Frame.DrawBottom = True
        Frame.DrawLeft = True
        Size.Values = (
          39.687500000000000000
          904.875000000000000000
          0.000000000000000000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'C'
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
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel84: TQRLabel
        Left = 504
        Top = 0
        Width = 75
        Height = 19
        Frame.DrawTop = True
        Frame.DrawBottom = True
        Frame.DrawLeft = True
        Size.Values = (
          39.687500000000000000
          1066.270833333333000000
          0.000000000000000000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'D'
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
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel85: TQRLabel
        Left = 580
        Top = 0
        Width = 63
        Height = 19
        Frame.DrawTop = True
        Frame.DrawBottom = True
        Frame.DrawLeft = True
        Size.Values = (
          39.687500000000000000
          1227.666666666667000000
          0.000000000000000000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'E'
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
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel86: TQRLabel
        Left = 644
        Top = 0
        Width = 63
        Height = 19
        Frame.DrawTop = True
        Frame.DrawBottom = True
        Frame.DrawLeft = True
        Size.Values = (
          39.687500000000000000
          1362.604166666667000000
          0.000000000000000000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'F'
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
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel87: TQRLabel
        Left = 708
        Top = 0
        Width = 69
        Height = 19
        Frame.DrawTop = True
        Frame.DrawBottom = True
        Frame.DrawLeft = True
        Size.Values = (
          39.687500000000000000
          1497.541666666667000000
          0.000000000000000000
          145.520833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'G'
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
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel73: TQRLabel
        Left = 777
        Top = 0
        Width = 50
        Height = 19
        Frame.DrawTop = True
        Frame.DrawBottom = True
        Frame.DrawLeft = True
        Size.Values = (
          39.687500000000000000
          1644.826388888889000000
          0.000000000000000000
          105.833333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'H'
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
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel88: TQRLabel
        Left = 961
        Top = 18
        Width = 75
        Height = 94
        Frame.DrawTop = True
        Frame.DrawLeft = True
        Size.Values = (
          198.437500000000000000
          2035.086805555556000000
          37.482638888888890000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'Diferencias Stock (F-J) '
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
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel70: TQRLabel
        Left = 1124
        Top = 18
        Width = 73
        Height = 94
        Frame.DrawTop = True
        Frame.DrawLeft = True
        Size.Values = (
          198.437500000000000000
          2379.045138888889000000
          37.482638888888890000
          154.340277777777800000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Costo Unit Final c/IVA'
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
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel89: TQRLabel
        Left = 828
        Top = 20
        Width = 56
        Height = 94
        Frame.DrawLeft = True
        Size.Values = (
          198.437500000000000000
          1752.864583333333000000
          41.892361111111110000
          119.062500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Ajustes bodega'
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
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel69: TQRLabel
        Left = 777
        Top = 20
        Width = 50
        Height = 94
        Frame.DrawLeft = True
        Size.Values = (
          198.437500000000000000
          1645.708333333333000000
          42.333333333333330000
          105.833333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Mermas'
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
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel90: TQRLabel
        Left = 885
        Top = 0
        Width = 75
        Height = 19
        Frame.DrawTop = True
        Frame.DrawBottom = True
        Frame.DrawLeft = True
        Frame.DrawRight = True
        Size.Values = (
          39.687500000000000000
          1874.131944444444000000
          0.000000000000000000
          158.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'J'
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
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel1: TQRLabel
        Left = 828
        Top = 0
        Width = 56
        Height = 19
        Frame.DrawTop = True
        Frame.DrawBottom = True
        Frame.DrawLeft = True
        Size.Values = (
          39.687500000000000000
          1752.864583333333000000
          0.000000000000000000
          119.062500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        Caption = 'I'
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
        VerticalAlignment = tlTop
        FontSize = 8
      end
      object QRLabel2: TQRLabel
        Left = 1038
        Top = 18
        Width = 85
        Height = 94
        Frame.DrawTop = True
        Frame.DrawLeft = True
        Size.Values = (
          198.437500000000000000
          2196.041666666667000000
          37.482638888888890000
          180.798611111111100000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Diferencias en Costo (Costo Real - Costo Teorico)'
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
        VerticalAlignment = tlTop
        FontSize = 8
      end
    end
    object QRGroup5: TQRGroup
      Left = 47
      Top = 317
      Width = 1285
      Height = 30
      Frame.DrawBottom = True
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        63.500000000000000000
        2719.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'ADOQuery1.id_grupoMayor'
      FooterBand = QRBand15
      Master = Cierre_A4
      ReprintOnNewPage = False
      object QRDBText26: TQRDBText
        Left = 119
        Top = 0
        Width = 96
        Height = 21
        Size.Values = (
          44.450000000000000000
          251.883333333333300000
          0.000000000000000000
          203.200000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'grupoMayor'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold, fsItalic]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRLabel77: TQRLabel
        Left = 5
        Top = 0
        Width = 110
        Height = 21
        Size.Values = (
          44.450000000000000000
          10.583333333333330000
          0.000000000000000000
          232.833333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Grupo Mayor:'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold, fsItalic]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
    end
    object QRGroup6: TQRGroup
      Left = 47
      Top = 347
      Width = 1285
      Height = 24
      Frame.DrawBottom = True
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        50.800000000000000000
        2719.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'ADOQuery1.grupo'
      FooterBand = QRBand14
      Master = Cierre_A4
      ReprintOnNewPage = False
      object QRDBText27: TQRDBText
        Left = 45
        Top = 0
        Width = 48
        Height = 21
        Size.Values = (
          44.450000000000000000
          95.250000000000000000
          0.000000000000000000
          101.600000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = ADOQuery1
        DataField = 'grupo'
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
    object QRBand14: TQRBand
      Left = 47
      Top = 395
      Width = 1285
      Height = 30
      Frame.DrawBottom = True
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        63.500000000000000000
        2719.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRLabel78: TQRLabel
        Left = 683
        Top = 0
        Width = 162
        Height = 23
        Size.Values = (
          47.625000000000000000
          1444.625000000000000000
          0.000000000000000000
          343.958333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'SubTotal Costo:'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRExpr78: TQRExpr
        Left = 1198
        Top = 0
        Width = 85
        Height = 23
        Size.Values = (
          48.506944444444440000
          2535.590277777778000000
          0.000000000000000000
          180.798611111111100000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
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
        Transparent = True
        Expression = 
          'SUM((ADOQuery1.sfinal-((ADOQuery1.sinicial+ADOQuery1.scompras+AD' +
          'OQuery1.ProduccionSTock-ADOQuery1.consumo_directo-ADOQuery1.Reba' +
          'jeProduccion-(ADOQuery1.sventas+ADOQuery1.rebaje_eventos))-ADOQu' +
          'ery1.mermas+(ADOQuery1.CantAjusteBodega)))*ADOQuery1.costo)'
        Mask = '#,#.00'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr4: TQRExpr
        Left = 1038
        Top = 0
        Width = 85
        Height = 23
        Size.Values = (
          48.506944444444440000
          2196.041666666667000000
          0.000000000000000000
          180.798611111111100000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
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
        Transparent = True
        Expression = 'SUM(ADOQuery1.CostoInvFinalReal-ADOQuery1.CostoInvFinalTeorico)'
        Mask = '#,#.00'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object QRBand15: TQRBand
      Left = 47
      Top = 425
      Width = 1285
      Height = 26
      Frame.DrawBottom = True
      AlignToBottom = False
      Color = 11184810
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        55.033333333333330000
        2719.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRLabel79: TQRLabel
        Left = 683
        Top = 0
        Width = 162
        Height = 23
        Size.Values = (
          47.625000000000000000
          1444.625000000000000000
          0.000000000000000000
          343.958333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Total Grupo Mayor:'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRExpr79: TQRExpr
        Left = 1198
        Top = 0
        Width = 85
        Height = 23
        Size.Values = (
          48.506944444444440000
          2535.590277777778000000
          0.000000000000000000
          180.798611111111100000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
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
        Transparent = True
        Expression = 
          'SUM((ADOQuery1.sfinal-((ADOQuery1.sinicial+ADOQuery1.scompras+AD' +
          'OQuery1.ProduccionSTock-ADOQuery1.consumo_directo-ADOQuery1.Reba' +
          'jeProduccion-(ADOQuery1.sventas+ADOQuery1.rebaje_eventos))-ADOQu' +
          'ery1.mermas+(ADOQuery1.CantAjusteBodega)))*ADOQuery1.costo)'
        Mask = '#,#.00'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr5: TQRExpr
        Left = 1038
        Top = 0
        Width = 85
        Height = 23
        Size.Values = (
          48.506944444444440000
          2196.041666666667000000
          0.000000000000000000
          180.798611111111100000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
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
        Transparent = True
        Expression = 'SUM(ADOQuery1.CostoInvFinalReal-ADOQuery1.CostoInvFinalTeorico)'
        Mask = '#,#.00'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object QRBand17: TQRBand
      Left = 47
      Top = 591
      Width = 1285
      Height = 31
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        65.616666666666670000
        2719.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageFooter
      object QRSysData3: TQRSysData
        Left = 1222
        Top = 6
        Width = 58
        Height = 23
        Size.Values = (
          48.506944444444440000
          2586.302083333333000000
          13.229166666666670000
          123.472222222222200000)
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
      object QRLabel81: TQRLabel
        Left = 1188
        Top = 6
        Width = 35
        Height = 21
        Size.Values = (
          44.450000000000000000
          2514.600000000000000000
          12.700000000000000000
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
    object QRBand16: TQRBand
      Left = 47
      Top = 451
      Width = 1285
      Height = 50
      AlignToBottom = False
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        105.833333333333300000
        2719.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbSummary
      object QRLabel80: TQRLabel
        Left = 683
        Top = 4
        Width = 162
        Height = 23
        Size.Values = (
          47.625000000000000000
          1444.625000000000000000
          7.937500000000000000
          343.958333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Total General:'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        VerticalAlignment = tlTop
        FontSize = 10
      end
      object QRExpr80: TQRExpr
        Left = 1144
        Top = 6
        Width = 140
        Height = 23
        Size.Values = (
          48.506944444444440000
          2420.937500000000000000
          13.229166666666670000
          295.451388888888900000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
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
        Transparent = True
        Expression = 
          'SUM((ADOQuery1.sfinal-((ADOQuery1.sinicial+ADOQuery1.scompras+AD' +
          'OQuery1.ProduccionSTock-ADOQuery1.consumo_directo-ADOQuery1.Reba' +
          'jeProduccion-(ADOQuery1.sventas+ADOQuery1.rebaje_eventos))-ADOQu' +
          'ery1.mermas+(ADOQuery1.CantAjusteBodega)))*ADOQuery1.costo)'
        Mask = '#,#.00'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr6: TQRExpr
        Left = 983
        Top = 6
        Width = 140
        Height = 23
        Size.Values = (
          48.506944444444440000
          2081.388888888889000000
          13.229166666666670000
          295.451388888888900000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        ActiveInPreview = False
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
        Transparent = True
        Expression = 'SUM(ADOQuery1.CostoInvFinalReal-ADOQuery1.CostoInvFinalTeorico)'
        Mask = '#,#.00'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object ChildBand1: TQRChildBand
      Left = 47
      Top = 501
      Width = 1285
      Height = 90
      AlignToBottom = True
      BeforePrint = ChildBand1BeforePrint
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        190.500000000000000000
        2719.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      ParentBand = QRBand16
      PrintOrder = cboAfterParent
      object qrl_bodeguero: TQRLabel
        Left = 978
        Top = 46
        Width = 157
        Height = 21
        Size.Values = (
          44.450000000000000000
          2070.100000000000000000
          97.366666666666670000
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
      object QRLabel7: TQRLabel
        Left = 921
        Top = 23
        Width = 281
        Height = 25
        Size.Values = (
          52.916666666666670000
          1949.979166666667000000
          47.625000000000000000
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
      object qrl_jefe: TQRLabel
        Left = 535
        Top = 46
        Width = 185
        Height = 21
        Size.Values = (
          44.450000000000000000
          1132.416666666667000000
          97.366666666666670000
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
      object QRLabel8: TQRLabel
        Left = 495
        Top = 23
        Width = 281
        Height = 25
        Size.Values = (
          52.916666666666670000
          1047.750000000000000000
          47.625000000000000000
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
        Left = 80
        Top = 46
        Width = 213
        Height = 21
        Size.Values = (
          44.450000000000000000
          169.333333333333300000
          97.366666666666670000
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
      object QRLabel9: TQRLabel
        Left = 44
        Top = 23
        Width = 281
        Height = 25
        Size.Values = (
          52.916666666666670000
          92.604166666666670000
          47.625000000000000000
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
  object ADOQuery1: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    CommandTimeout = 120
    Parameters = <>
    SQL.Strings = (
      
        'select d.id_articulo, d.nombre, isnull(round(t.sventas,2),0) as ' +
        'sventas, isnull(round(t.sinicial,2),0) as sinicial,isnull(round(' +
        't.sfinal,2),0) as sfinal,'
      
        'isnull(round(((t.costo_inv_inicial/(1+(d.impuesto2/100)))*0.19)+' +
        't.costo_inv_inicial,2),0)as costo_inv_inicial,isnull(round(t.con' +
        'sumo_directo,2),0) as consumo_directo,'
      
        'isnull(round(transferOut,2),0) as transferout,isnull(round(t.can' +
        'tidad_ajuste_bodega,2),0) as CantAjusteBodega,u.abrev, c.invxcom' +
        'pra, c.recetaxinv,'
      
        'isnull(round(t.scompras,2),0) as scompras, isnull(round(d.precio' +
        ',2,1),0) as precio,ga.nombre as grupo, ga.id_grupoMayor,gm.nombr' +
        'e as grupoMayor,'
      
        'isnull(round(d.impuesto2,2),0) as impuesto2,isnull(round(d.costo' +
        'ini_anterior,2),0) as costoini_anterior,isnull(round(((t.costo/(' +
        '1+(d.impuesto2/100)))*0.19)+t.costo,2),0) as costo,'
      
        'isnull(round(t.costoini,2),0) as costoini, isnull(round(t.costo,' +
        '2),0) as costosiniva,'
      
        'isnull(round(((t.costoini/(1+(d.impuesto2/100)))*0.19)+t.costoin' +
        'i,2),0)*isnull(round(t.sinicial,2),0) as CostoInvInicial,'
      
        '(isnull(round(t.costo_rebaje_ventas,2),0))+(isnull(round(t.costo' +
        '_rebaje_eventos,2),0)) as CostoVentas,isnull(round(t.compras,2),' +
        '0) as Compras,'
      
        'isnull(round(t.rebaje_produccion,2),0) as RebajeProduccion,isnul' +
        'l(round(t.produccion_stock,2),0) as ProduccionSTock,isnull(round' +
        '(t.costo_consumo_directo,2),0) as CostoConsumoDirecto,'
      
        '(isnull(round(t.costo_diferencia_inventario,2),0)+isnull(round((' +
        '(t.costo/(1+(d.impuesto2/100)))*0.19)+t.costo,2),0)*isnull(round' +
        '(t.merma,2),0)) as CostoDiferenciaInventario,'
      
        'isnull(round(t.merma,2),0) as mermas,isnull(round(t.rebaje_event' +
        'os,2),0) as rebaje_eventos, isnull(round(t.costo_rebaje_producci' +
        'on,2),0) as CostoRebajeProduccion,'
      
        'isnull(round(t.costo_produccion,2),0) as CostoProduccion, ROUND(' +
        '(isnull(round(t.sfinal,2),0)*isnull(round(((t.costo/(1+(d.impues' +
        'to2/100)))*0.19)+t.costo,2),0)),2) as CostoInvFinalReal,'
      
        'ROUND((isnull(round(((t.costo_inv_inicial/(1+(d.impuesto2/100)))' +
        '*0.19)+t.costo_inv_inicial,2),0)+isnull(round(t.compras,2),0)+'
      
        'isnull(round(t.costo_produccion,2),0))-(isnull(round(t.costo_reb' +
        'aje_ventas,2),0)+isnull(round(t.costo_rebaje_eventos,2),0)+isnul' +
        'l(round(t.costo_diferencia_inventario,2),0)+'
      
        'isnull(round(((t.costo/(1+(d.impuesto2/100)))*0.19)+t.costo,2),0' +
        ')*isnull(round(t.merma,2),0)+isnull(round(t.costo_consumo_direct' +
        'o,2),0)+isnull(round(t.costo_rebaje_produccion,2),0))+'
      
        'isnull(round(t.costo_ajuste_bodega,2),0),2) as CostoInvFinalTeor' +
        'ico,'
      
        'ROUND(isnull(round(t.sinicial,2),0)+isnull(round(t.scompras,2),0' +
        ')+isnull(round(t.produccion_stock,2),0)-isnull(round(t.costo_con' +
        'sumo_directo,2),0)-isnull(round(t.rebaje_produccion,2),0)-'
      
        '(isnull(round(t.sventas,2),0)+isnull(round(t.rebaje_eventos,2),0' +
        '))-isnull(round(t.sfinal,2),0),2) as DIFERENCIA'
      
        'from RptStockPer t, articulo d, conversion_unid c, unidad u, gru' +
        'po_articulos ga, grupomayor gm where t.id_periodo=9 and d.id_art' +
        'iculo=t.id_articulo'
      
        'and u.id_unidad=c.id_unid_inventario and c.id_articulo=d.id_arti' +
        'culo and ga.id_grupo=d.id_grupo and gm.id_grupomayor=ga.id_grupo' +
        'Mayor and (t.costo <> 0 or t.costoini <> 0)'
      'order by grupoMayor,grupo,nombre')
    Left = 80
    Top = 8
  end
  object ADOTable1: TADOTable
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    TableName = 'conf_sistema'
    Left = 24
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
    Left = 128
    Top = 8
  end
end
