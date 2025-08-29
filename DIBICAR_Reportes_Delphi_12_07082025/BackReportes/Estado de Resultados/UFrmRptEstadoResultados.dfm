object FrmRptEstadoResultados: TFrmRptEstadoResultados
  Left = 309
  Top = 112
  Caption = 'FrmRptEstadoResultados'
  ClientHeight = 746
  ClientWidth = 876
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
  object QR1: TQuickRep
    Left = 16
    Top = 8
    Width = 794
    Height = 1123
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
    PrinterSettings.FirstPage = 1
    PrinterSettings.LastPage = 1
    PrinterSettings.UseStandardprinter = False
    PrinterSettings.UseCustomBinCode = True
    PrinterSettings.CustomBinCode = 15
    PrinterSettings.ExtendedDuplex = 1
    PrinterSettings.UseCustomPaperCode = False
    PrinterSettings.CustomPaperCode = 122
    PrinterSettings.PrintMetaFile = False
    PrinterSettings.MemoryLimit = 1000000
    PrinterSettings.PrintQuality = 0
    PrinterSettings.Collate = 0
    PrinterSettings.ColorOption = 2
    PrintIfEmpty = True
    SnapToGrid = True
    Units = MM
    Zoom = 100
    PrevFormStyle = fsNormal
    PreviewInitialState = wsNormal
    PrevInitialZoom = qrZoomToFit
    PreviewDefaultSaveType = stQRP
    PreviewLeft = 0
    PreviewTop = 0
    StartNewPageInComposite = True
    object QRBand1: TQRBand
      Left = 38
      Top = 38
      Width = 718
      Height = 83
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        219.604166666666700000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbTitle
      object QRLabel1: TQRLabel
        Left = 368
        Top = 6
        Width = 342
        Height = 27
        Size.Values = (
          71.437500000000000000
          973.666666666666700000
          15.875000000000000000
          904.875000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Estado de Resultados de un Periodo'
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
        Left = 2
        Top = 5
        Width = 99
        Height = 80
        Size.Values = (
          211.666666666667000000
          6.614583333333330000
          13.229166666666700000
          261.276041666667000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        DataField = 'Logo'
        DataSet = Table1
        Stretch = True
      end
      object QRDBText5: TQRDBText
        Left = 115
        Top = 6
        Width = 62
        Height = 20
        Size.Values = (
          52.916666666666670000
          304.270833333333300000
          15.875000000000000000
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
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 12
      end
      object QRDBText6: TQRDBText
        Left = 115
        Top = 34
        Width = 55
        Height = 18
        Size.Values = (
          47.625000000000000000
          304.270833333333300000
          89.958333333333330000
          145.520833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Table1
        DataField = 'Direccion'
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 10
      end
      object QRDBText7: TQRDBText
        Left = 115
        Top = 51
        Width = 49
        Height = 18
        Size.Values = (
          47.625000000000000000
          304.270833333333300000
          134.937500000000000000
          129.645833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Table1
        DataField = 'Telefono'
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 10
      end
      object QRDBText8: TQRDBText
        Left = 214
        Top = 51
        Width = 23
        Height = 18
        Size.Values = (
          47.625000000000000000
          566.208333333333300000
          134.937500000000000000
          60.854166666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Table1
        DataField = 'Fax'
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 10
      end
      object Lbl_Periodo: TQRLabel
        Left = 368
        Top = 40
        Width = 340
        Height = 17
        Size.Values = (
          44.979166666666670000
          973.666666666666700000
          105.833333333333300000
          899.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Lbl Periodo'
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
      object Lbl_Horas: TQRLabel
        Left = 248
        Top = 64
        Width = 460
        Height = 16
        Size.Values = (
          42.333333333333330000
          656.166666666666700000
          169.333333333333300000
          1217.083333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Lbl Tramos Almuerzo / Cena'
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
    object QRBand2: TQRBand
      Left = 38
      Top = 121
      Width = 718
      Height = 960
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        2540.000000000000000000
        1899.708333333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbDetail
      object QRShape1: TQRShape
        Left = 0
        Top = 0
        Width = 721
        Height = 22
        Size.Values = (
          58.208333333333330000
          0.000000000000000000
          0.000000000000000000
          1907.645833333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Brush.Color = clSilver
        Pen.Color = clSilver
        Pen.Mode = pmMask
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLabel2: TQRLabel
        Left = 4
        Top = 4
        Width = 54
        Height = 15
        Size.Values = (
          39.687500000000000000
          10.583333333333330000
          10.583333333333330000
          142.875000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'INGRESOS'
        Color = clSilver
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
        Left = 0
        Top = 24
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          0.000000000000000000
          63.500000000000000000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Alimentos Almuerzo Semana'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel3: TQRLabel
        Left = 0
        Top = 41
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          0.000000000000000000
          108.479166666666700000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Alimentos Almuerzo Fin de Semana'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel4: TQRLabel
        Left = 0
        Top = 58
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          0.000000000000000000
          153.458333333333300000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Alimentos Cena Semana'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel6: TQRLabel
        Left = 0
        Top = 75
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          0.000000000000000000
          198.437500000000000000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Alimentos Cena Fin de Semana'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel7: TQRLabel
        Left = 1
        Top = 130
        Width = 178
        Height = 15
        Size.Values = (
          39.687500000000000000
          2.645833333333333000
          343.958333333333300000
          470.958333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Total Ingresos Grupo Alimentos'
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
      object QRLabel8: TQRLabel
        Left = 360
        Top = 24
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          952.500000000000000000
          63.500000000000000000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Liquidos Almuerzo Semana'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel9: TQRLabel
        Left = 360
        Top = 41
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          952.500000000000000000
          108.479166666666700000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Liquidos Almuerzo Fin de Semana'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel10: TQRLabel
        Left = 360
        Top = 58
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          952.500000000000000000
          153.458333333333300000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Liquidos Cena Semana'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel11: TQRLabel
        Left = 360
        Top = 75
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          952.500000000000000000
          198.437500000000000000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Liquidos Cena Fin de Semana'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel13: TQRLabel
        Left = 361
        Top = 130
        Width = 169
        Height = 15
        Size.Values = (
          39.687500000000000000
          955.145833333333300000
          343.958333333333300000
          447.145833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Total Ingresos Grupo Liquidos'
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
        Left = 1
        Top = 155
        Width = 162
        Height = 15
        Size.Values = (
          39.687500000000000000
          2.645833333333333000
          410.104166666666700000
          428.625000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'TOTAL ALIMENTOS Y BEBIDAS'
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
        Left = 1
        Top = 177
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          2.645833333333333000
          468.312500000000000000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Ingresos Diferencias de Caja'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel16: TQRLabel
        Left = -1
        Top = 199
        Width = 94
        Height = 15
        Size.Values = (
          39.687500000000000000
          -2.645833333333333000
          526.520833333333300000
          248.708333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'TOTAL INGRESOS'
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
      object QRShape2: TQRShape
        Left = 0
        Top = 220
        Width = 721
        Height = 22
        Size.Values = (
          58.208333333333330000
          0.000000000000000000
          582.083333333333300000
          1907.645833333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Brush.Color = clYellow
        Pen.Color = clYellow
        Pen.Mode = pmMask
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLabel18: TQRLabel
        Left = 4
        Top = 223
        Width = 170
        Height = 15
        Size.Values = (
          39.687500000000000000
          10.583333333333330000
          590.020833333333300000
          449.791666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'COSTOS ALIMENTOS Y BEBIDAS'
        Color = clYellow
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
      object QRDBText1: TQRDBText
        Left = 216
        Top = 24
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          63.500000000000000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'ALIMENTOS_ALMUERZO_SEMANA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText2: TQRDBText
        Left = 216
        Top = 41
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          108.479166666666700000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'ALIMENTOS_ALMUERZO_FDS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText3: TQRDBText
        Left = 216
        Top = 58
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          153.458333333333300000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'ALIMENTOS_CENA_SEMANA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText4: TQRDBText
        Left = 216
        Top = 75
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          198.437500000000000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'ALIMENTOS_CENA_FDS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRExpr5: TQRExpr
        Left = 216
        Top = 130
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          343.958333333333300000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 'Query1.TOTAL_GRP_ALIMENTOS'
        Mask = '#,0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRDBText9: TQRDBText
        Left = 576
        Top = 24
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          1524.000000000000000000
          63.500000000000000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'LIQUIDOS_ALMUERZO_SEMANA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText10: TQRDBText
        Left = 576
        Top = 41
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          1524.000000000000000000
          108.479166666666700000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'LIQUIDOS_ALMUERZO_FDS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText11: TQRDBText
        Left = 576
        Top = 58
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          1524.000000000000000000
          153.458333333333300000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'LIQUIDOS_CENA_SEMANA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText12: TQRDBText
        Left = 576
        Top = 75
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          1524.000000000000000000
          198.437500000000000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'LIQUIDOS_CENA_FDS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRExpr1: TQRExpr
        Left = 576
        Top = 130
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          1524.000000000000000000
          343.958333333333300000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 'Query1.TOTAL_GRP_LIQUIDOS'
        Mask = '#,0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr2: TQRExpr
        Left = 216
        Top = 155
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          410.104166666666700000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 'Query1.TOTAL_GRP_ALIMENTOS+Query1.TOTAL_GRP_LIQUIDOS'
        Mask = '#,0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRDBText13: TQRDBText
        Left = 216
        Top = 177
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          468.312500000000000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'AJUSTE_CAJA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRExpr3: TQRExpr
        Left = 216
        Top = 199
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          526.520833333333300000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          'Query1.TOTAL_GRP_ALIMENTOS+Query1.TOTAL_GRP_LIQUIDOS+Query1.AJUS' +
          'TE_CAJA'
        Mask = '#,0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel19: TQRLabel
        Left = 0
        Top = 243
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          0.000000000000000000
          642.937500000000000000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Costos Alimentos'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRDBText14: TQRDBText
        Left = 216
        Top = 243
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          642.937500000000000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'COSTOS_ALIMENTOS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRLabel20: TQRLabel
        Left = 360
        Top = 243
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          952.500000000000000000
          642.937500000000000000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Costos Liquidos'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRDBText15: TQRDBText
        Left = 576
        Top = 243
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          1524.000000000000000000
          642.937500000000000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'COSTOS_LIQUIDOS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRLabel21: TQRLabel
        Left = 0
        Top = 273
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          0.000000000000000000
          722.312500000000000000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'TOTAL COSTOS ALIMENTOS Y LIQUIDOS'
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
      object QRExpr4: TQRExpr
        Left = 216
        Top = 273
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          722.312500000000000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 'Query1.TOTAL_COSTOS_GRP'
        Mask = '#,0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRShape3: TQRShape
        Left = 0
        Top = 303
        Width = 721
        Height = 22
        Size.Values = (
          58.208333333333330000
          0.000000000000000000
          801.687500000000000000
          1907.645833333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Brush.Color = clMoneyGreen
        Pen.Color = clMoneyGreen
        Pen.Mode = pmMask
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLabel22: TQRLabel
        Left = 4
        Top = 306
        Width = 89
        Height = 15
        Size.Values = (
          39.687500000000000000
          10.583333333333330000
          809.625000000000000000
          235.479166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'UTILIDAD BRUTA'
        Color = clMoneyGreen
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
      object QRExpr6: TQRExpr
        Left = 216
        Top = 306
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          809.625000000000000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clMoneyGreen
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.TOTAL_GRP_ALIMENTOS+Query1.TOTAL_GRP_LIQUIDOS+Query1.AJU' +
          'STE_CAJA)-Query1.TOTAL_COSTOS_GRP'
        Mask = '#,0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRShape4: TQRShape
        Left = 0
        Top = 335
        Width = 721
        Height = 22
        Size.Values = (
          58.208333333333330000
          0.000000000000000000
          886.354166666666700000
          1907.645833333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Brush.Color = clGradientActiveCaption
        Pen.Color = clGradientActiveCaption
        Pen.Mode = pmMask
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLabel23: TQRLabel
        Left = 4
        Top = 338
        Width = 156
        Height = 15
        Size.Values = (
          39.687500000000000000
          10.583333333333330000
          894.291666666666700000
          412.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'GASTOS PERSONAL Y AFINES'
        Color = clGradientActiveCaption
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
      object QRLabel24: TQRLabel
        Left = 0
        Top = 358
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          0.000000000000000000
          947.208333333333300000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Sueldos y Salarios'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel25: TQRLabel
        Left = 0
        Top = 375
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          0.000000000000000000
          992.187500000000000000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Bonos e Incentivos'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel26: TQRLabel
        Left = 0
        Top = 400
        Width = 122
        Height = 15
        Size.Values = (
          39.687500000000000000
          0.000000000000000000
          1058.333333333333000000
          322.791666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Total Salarios y Bonos'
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
      object QRLabel27: TQRLabel
        Left = 360
        Top = 358
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          952.500000000000000000
          947.208333333333300000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Horas Extras'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel28: TQRLabel
        Left = 360
        Top = 375
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          952.500000000000000000
          992.187500000000000000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Beneficios a Empleados'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel29: TQRLabel
        Left = 360
        Top = 400
        Width = 161
        Height = 15
        Size.Values = (
          39.687500000000000000
          952.500000000000000000
          1058.333333333333000000
          425.979166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Total Impuestos y Beneficios'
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
      object QRLabel30: TQRLabel
        Left = 0
        Top = 430
        Width = 196
        Height = 15
        Size.Values = (
          39.687500000000000000
          0.000000000000000000
          1137.708333333333000000
          518.583333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'TOTAL GASTOS PERSONAL Y AFINES'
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
      object QRShape5: TQRShape
        Left = 0
        Top = 460
        Width = 721
        Height = 22
        Size.Values = (
          58.208333333333330000
          0.000000000000000000
          1217.083333333333000000
          1907.645833333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Brush.Color = clGradientActiveCaption
        Pen.Color = clGradientActiveCaption
        Pen.Mode = pmMask
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLabel31: TQRLabel
        Left = 4
        Top = 463
        Width = 86
        Height = 15
        Size.Values = (
          39.687500000000000000
          10.583333333333330000
          1225.020833333333000000
          227.541666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'OTROS GASTOS'
        Color = clGradientActiveCaption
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
      object QRLabel32: TQRLabel
        Left = 0
        Top = 483
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          0.000000000000000000
          1277.937500000000000000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Vajilla'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel33: TQRLabel
        Left = 0
        Top = 500
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          0.000000000000000000
          1322.916666666667000000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Productos Aseo'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel34: TQRLabel
        Left = 0
        Top = 517
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          0.000000000000000000
          1367.895833333333000000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Regalos Clientes sin Cobro'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel35: TQRLabel
        Left = 0
        Top = 534
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          0.000000000000000000
          1412.875000000000000000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Decoraciones'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel36: TQRLabel
        Left = 0
        Top = 585
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          0.000000000000000000
          1547.812500000000000000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Gas / Carb'#243'n / Le'#241'a'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel37: TQRLabel
        Left = 0
        Top = 602
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          0.000000000000000000
          1592.791666666667000000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Licencias / Patentes'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel38: TQRLabel
        Left = 360
        Top = 483
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          952.500000000000000000
          1277.937500000000000000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Entretenci'#243'n / Karaoke / Recitales'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel39: TQRLabel
        Left = 360
        Top = 500
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          952.500000000000000000
          1322.916666666667000000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Papeleria y Libreria'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel40: TQRLabel
        Left = 360
        Top = 517
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          952.500000000000000000
          1367.895833333333000000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Comunicaciones'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel41: TQRLabel
        Left = 360
        Top = 534
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          952.500000000000000000
          1412.875000000000000000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Uniformes'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel42: TQRLabel
        Left = 360
        Top = 551
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          952.500000000000000000
          1457.854166666667000000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Utensilios'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRDBText16: TQRDBText
        Left = 216
        Top = 358
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          947.208333333333300000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'SUELDOS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText17: TQRDBText
        Left = 216
        Top = 375
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          992.187500000000000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'BONOS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText18: TQRDBText
        Left = 576
        Top = 358
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          1524.000000000000000000
          947.208333333333300000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'HORAS_EXTRAS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText19: TQRDBText
        Left = 576
        Top = 375
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          1524.000000000000000000
          992.187500000000000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'BENEFICIOS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText20: TQRDBText
        Left = 216
        Top = 483
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          1277.937500000000000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'VAJILLA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText21: TQRDBText
        Left = 216
        Top = 500
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          1322.916666666667000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'PRODUCTOS_ASEO'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText22: TQRDBText
        Left = 216
        Top = 517
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          1367.895833333333000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'REGALOS_CLIENTES'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText23: TQRDBText
        Left = 216
        Top = 534
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          1412.875000000000000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'DECORACIONES'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText24: TQRDBText
        Left = 216
        Top = 585
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          1547.812500000000000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'GAS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText25: TQRDBText
        Left = 216
        Top = 602
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          1592.791666666667000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'LICENCIAS_PATENTES'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText26: TQRDBText
        Left = 576
        Top = 483
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          1524.000000000000000000
          1277.937500000000000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'ENTRETENCION'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText27: TQRDBText
        Left = 576
        Top = 500
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          1524.000000000000000000
          1322.916666666667000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'PAPELERIA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText28: TQRDBText
        Left = 576
        Top = 517
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          1524.000000000000000000
          1367.895833333333000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'COMUNICACIONES'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText29: TQRDBText
        Left = 576
        Top = 534
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          1524.000000000000000000
          1412.875000000000000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'UNIFORMES'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText30: TQRDBText
        Left = 576
        Top = 551
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          1524.000000000000000000
          1457.854166666667000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'UTENSILIOS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRLabel43: TQRLabel
        Left = 0
        Top = 628
        Width = 126
        Height = 15
        Size.Values = (
          39.687500000000000000
          0.000000000000000000
          1661.583333333333000000
          333.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'TOTAL OTROS GASTOS'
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
      object QRShape6: TQRShape
        Left = 0
        Top = 658
        Width = 721
        Height = 22
        Size.Values = (
          58.208333333333330000
          0.000000000000000000
          1740.958333333333000000
          1907.645833333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Brush.Color = clGradientActiveCaption
        Pen.Color = clGradientActiveCaption
        Pen.Mode = pmMask
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLabel44: TQRLabel
        Left = 4
        Top = 661
        Width = 151
        Height = 15
        Size.Values = (
          39.687500000000000000
          10.583333333333330000
          1748.895833333333000000
          399.520833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'TOTAL GASTOS GENERALES'
        Color = clGradientActiveCaption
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
      object QRExpr7: TQRExpr
        Left = 216
        Top = 661
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          1748.895833333333000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clGradientActiveCaption
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          'Query1.TOTAL_SALARIOS+Query1.TOTAL_BENEFICIOS+Query1.TOTAL_OTROS' +
          '_GASTOS'
        Mask = '#,0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRShape7: TQRShape
        Left = 0
        Top = 690
        Width = 721
        Height = 22
        Size.Values = (
          58.208333333333330000
          0.000000000000000000
          1825.625000000000000000
          1907.645833333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Brush.Color = clMoneyGreen
        Pen.Color = clMoneyGreen
        Pen.Mode = pmMask
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLabel45: TQRLabel
        Left = 4
        Top = 693
        Width = 114
        Height = 15
        Size.Values = (
          39.687500000000000000
          10.583333333333330000
          1833.562500000000000000
          301.625000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'RESULTADO GESTION'
        Color = clMoneyGreen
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
      object QRShape8: TQRShape
        Left = 0
        Top = 722
        Width = 721
        Height = 22
        Size.Values = (
          58.208333333333330000
          0.000000000000000000
          1910.291666666667000000
          1907.645833333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Brush.Color = clTeal
        Pen.Color = clTeal
        Pen.Mode = pmMask
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLabel46: TQRLabel
        Left = 4
        Top = 725
        Width = 226
        Height = 15
        Size.Values = (
          39.687500000000000000
          10.583333333333330000
          1918.229166666667000000
          597.958333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'CONSUMO PROMEDIO COMENSALES (A&B)'
        Color = clTeal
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
      object QRLabel47: TQRLabel
        Left = 0
        Top = 745
        Width = 129
        Height = 15
        Size.Values = (
          39.687500000000000000
          0.000000000000000000
          1971.145833333333000000
          341.312500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Almuerzo Semana'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel48: TQRLabel
        Left = 264
        Top = 745
        Width = 105
        Height = 30
        Size.Values = (
          79.375000000000000000
          698.500000000000000000
          1971.145833333333000000
          277.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Cena y Trasnoche Semana'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRShape9: TQRShape
        Left = 0
        Top = 854
        Width = 721
        Height = 22
        Size.Values = (
          58.208333333333330000
          0.000000000000000000
          2259.541666666667000000
          1907.645833333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Brush.Color = clTeal
        Pen.Color = clTeal
        Pen.Mode = pmMask
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLabel49: TQRLabel
        Left = 0
        Top = 838
        Width = 169
        Height = 15
        Size.Values = (
          39.687500000000000000
          0.000000000000000000
          2217.208333333333000000
          447.145833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'TOTAL CUBIERTOS MENSUALES'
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
      object QRLabel50: TQRLabel
        Left = 4
        Top = 857
        Width = 127
        Height = 15
        Size.Values = (
          39.687500000000000000
          10.583333333333330000
          2267.479166666667000000
          336.020833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'COSTOS POR CUBIERTO'
        Color = clTeal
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
      object QRLabel54: TQRLabel
        Left = 0
        Top = 884
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          0.000000000000000000
          2338.916666666667000000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'TOTAL MENSUAL (GASTOS)'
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
      object QRLabel55: TQRLabel
        Left = 360
        Top = 884
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          952.500000000000000000
          2338.916666666667000000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'TOTAL MENSUAL (REMUNERACIONES)'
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
      object QRExpr8: TQRExpr
        Left = 216
        Top = 400
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          1058.333333333333000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 'Query1.TOTAL_SALARIOS'
        Mask = '#,0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr9: TQRExpr
        Left = 576
        Top = 400
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          1524.000000000000000000
          1058.333333333333000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 'Query1.TOTAL_BENEFICIOS'
        Mask = '#,0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr10: TQRExpr
        Left = 216
        Top = 430
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          1137.708333333333000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 'Query1.TOTAL_SALARIOS+Query1.TOTAL_BENEFICIOS'
        Mask = '#,0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr11: TQRExpr
        Left = 216
        Top = 628
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          1661.583333333333000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 'Query1.TOTAL_OTROS_GASTOS'
        Mask = '#,0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr12: TQRExpr
        Left = 216
        Top = 693
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          1833.562500000000000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clMoneyGreen
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.AJUSTE_CAJA+Query1.TOTAL_GRP_ALIMENTOS+Query1.TOTAL_GRP_' +
          'LIQUIDOS)-(Query1.TOTAL_COSTOS_GRP)-(Query1.TOTAL_SALARIOS+Query' +
          '1.TOTAL_BENEFICIOS)-(Query1.TOTAL_OTROS_GASTOS)'
        Mask = '#,0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr15: TQRExpr
        Left = 176
        Top = 838
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          465.666666666666700000
          2217.208333333333000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 'Query1.TOTAL_CUBIERTOS_ALMUERZO + Query1.TOTAL_CUBIERTOS_CENA'
        Mask = '#,0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr19: TQRExpr
        Left = 216
        Top = 884
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          2338.916666666667000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.TOTAL_SALARIOS+Query1.TOTAL_BENEFICIOS+Query1.TOTAL_OTRO' +
          'S_GASTOS) / (Query1.TOTAL_CUBIERTOS_ALMUERZO + Query1.TOTAL_CUBI' +
          'ERTOS_CENA)'
        Mask = '#,0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr20: TQRExpr
        Left = 576
        Top = 884
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          1524.000000000000000000
          2338.916666666667000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.TOTAL_SALARIOS+Query1.TOTAL_BENEFICIOS) / (Query1.TOTAL_' +
          'CUBIERTOS_ALMUERZO + Query1.TOTAL_CUBIERTOS_CENA)'
        Mask = '#,0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel12: TQRLabel
        Left = 0
        Top = 551
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          0.000000000000000000
          1457.854166666667000000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Cubiertos Mesa y Cocina'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel17: TQRLabel
        Left = 0
        Top = 568
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          0.000000000000000000
          1502.833333333333000000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Cristaleria'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRDBText31: TQRDBText
        Left = 216
        Top = 551
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          1457.854166666667000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'CUBIERTOS_MESA_COCINA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText32: TQRDBText
        Left = 216
        Top = 568
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          1502.833333333333000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'CRISTALERIA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRLabel56: TQRLabel
        Left = 0
        Top = 777
        Width = 129
        Height = 15
        Size.Values = (
          39.687500000000000000
          0.000000000000000000
          2055.812500000000000000
          341.312500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Almuerzo Fin de Semana'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel57: TQRLabel
        Left = 264
        Top = 777
        Width = 105
        Height = 30
        Size.Values = (
          79.375000000000000000
          698.500000000000000000
          2055.812500000000000000
          277.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Cena y Trasnoche Fin de Semana'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel58: TQRLabel
        Left = 0
        Top = 813
        Width = 85
        Height = 15
        Size.Values = (
          39.687500000000000000
          0.000000000000000000
          2151.062500000000000000
          224.895833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Total Almuerzo'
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
      object QRLabel59: TQRLabel
        Left = 264
        Top = 813
        Width = 105
        Height = 30
        Size.Values = (
          79.375000000000000000
          698.500000000000000000
          2151.062500000000000000
          277.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Caption = 'Total Cena y Trasnoche'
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
      object QRExpr23: TQRExpr
        Left = 128
        Top = 813
        Width = 70
        Height = 15
        Size.Values = (
          39.687500000000000000
          338.666666666666700000
          2151.062500000000000000
          185.208333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 'Query1.TOTAL_CUBIERTOS_ALMUERZO'
        Mask = '#,0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr24: TQRExpr
        Left = 368
        Top = 813
        Width = 70
        Height = 15
        Size.Values = (
          39.687500000000000000
          973.666666666666700000
          2151.062500000000000000
          185.208333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 'Query1.TOTAL_CUBIERTOS_CENA'
        Mask = '#,0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRShape10: TQRShape
        Left = 0
        Top = 906
        Width = 721
        Height = 22
        Size.Values = (
          58.208333333333330000
          0.000000000000000000
          2397.125000000000000000
          1907.645833333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Brush.Color = clSilver
        Pen.Color = clSilver
        Pen.Mode = pmMask
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape11: TQRShape
        Left = 0
        Top = 935
        Width = 721
        Height = 22
        Size.Values = (
          58.208333333333330000
          0.000000000000000000
          2473.854166666667000000
          1907.645833333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Brush.Color = clMoneyGreen
        Pen.Color = clMoneyGreen
        Pen.Mode = pmMask
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLabel51: TQRLabel
        Left = 4
        Top = 909
        Width = 214
        Height = 18
        Size.Values = (
          47.625000000000000000
          10.583333333333330000
          2405.062500000000000000
          566.208333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'OTROS INGRESOS FUERA DE LA GESTION'
        Color = clSilver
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
      object QRExpr16: TQRExpr
        Left = 216
        Top = 909
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          2405.062500000000000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clSilver
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 'Query1.OTROS_INGRESOS'
        Mask = '#,0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel52: TQRLabel
        Left = 4
        Top = 938
        Width = 99
        Height = 15
        Size.Values = (
          39.687500000000000000
          10.583333333333330000
          2481.791666666667000000
          261.937500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'RESULTADO FINAL'
        Color = clMoneyGreen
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
      object QRExpr17: TQRExpr
        Left = 216
        Top = 938
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          2481.791666666667000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clMoneyGreen
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.AJUSTE_CAJA+Query1.TOTAL_GRP_ALIMENTOS+Query1.TOTAL_GRP_' +
          'LIQUIDOS)-(Query1.TOTAL_COSTOS_GRP)-(Query1.TOTAL_SALARIOS+Query' +
          '1.TOTAL_BENEFICIOS)-(Query1.TOTAL_OTROS_GASTOS)+Query1.OTROS_ING' +
          'RESOS'
        Mask = '#,0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr18: TQRExpr
        Left = 301
        Top = 24
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          796.395833333333300000
          63.500000000000000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.ALIMENTOS_ALMUERZO_SEMANA / Query1.TOTAL_GRP_ALIMENTOS)*' +
          '100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel53: TQRLabel
        Left = 331
        Top = 24
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          875.770833333333300000
          63.500000000000000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr25: TQRExpr
        Left = 301
        Top = 41
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          796.395833333333300000
          108.479166666666700000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = '(Query1.ALIMENTOS_ALMUERZO_FDS/ Query1.TOTAL_GRP_ALIMENTOS)*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr26: TQRExpr
        Left = 301
        Top = 58
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          796.395833333333300000
          153.458333333333300000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = '(Query1.ALIMENTOS_CENA_SEMANA / Query1.TOTAL_GRP_ALIMENTOS)*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr27: TQRExpr
        Left = 301
        Top = 75
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          796.395833333333300000
          198.437500000000000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = '(Query1.ALIMENTOS_CENA_FDS / Query1.TOTAL_GRP_ALIMENTOS)*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel60: TQRLabel
        Left = 331
        Top = 41
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          875.770833333333300000
          108.479166666666700000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel61: TQRLabel
        Left = 331
        Top = 58
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          875.770833333333300000
          153.458333333333300000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel62: TQRLabel
        Left = 331
        Top = 75
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          875.770833333333300000
          198.437500000000000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel63: TQRLabel
        Left = 691
        Top = 24
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          1828.270833333333000000
          63.500000000000000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr28: TQRExpr
        Left = 661
        Top = 24
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          1748.895833333333000000
          63.500000000000000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.LIQUIDOS_ALMUERZO_SEMANA / Query1.TOTAL_GRP_LIQUIDOS)*10' +
          '0'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr29: TQRExpr
        Left = 661
        Top = 41
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          1748.895833333333000000
          108.479166666666700000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = '(Query1.LIQUIDOS_ALMUERZO_FDS / Query1.TOTAL_GRP_LIQUIDOS)*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel64: TQRLabel
        Left = 691
        Top = 41
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          1828.270833333333000000
          108.479166666666700000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr30: TQRExpr
        Left = 661
        Top = 58
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          1748.895833333333000000
          153.458333333333300000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = '(Query1.LIQUIDOS_CENA_SEMANA / Query1.TOTAL_GRP_LIQUIDOS)*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel65: TQRLabel
        Left = 691
        Top = 58
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          1828.270833333333000000
          153.458333333333300000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr31: TQRExpr
        Left = 661
        Top = 75
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          1748.895833333333000000
          198.437500000000000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = '(Query1.LIQUIDOS_CENA_FDS/ Query1.TOTAL_GRP_LIQUIDOS)*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel66: TQRLabel
        Left = 691
        Top = 75
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          1828.270833333333000000
          198.437500000000000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr32: TQRExpr
        Left = 301
        Top = 243
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          796.395833333333300000
          642.937500000000000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = '(Query1.COSTOS_ALIMENTOS / Query1.TOTAL_GRP_ALIMENTOS)*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel67: TQRLabel
        Left = 331
        Top = 243
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          875.770833333333300000
          642.937500000000000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr33: TQRExpr
        Left = 661
        Top = 243
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          1748.895833333333000000
          642.937500000000000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = '(Query1.COSTOS_LIQUIDOS / Query1.TOTAL_GRP_LIQUIDOS)*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel68: TQRLabel
        Left = 691
        Top = 243
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          1828.270833333333000000
          642.937500000000000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr34: TQRExpr
        Left = 301
        Top = 273
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          796.395833333333300000
          722.312500000000000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.TOTAL_COSTOS_GRP / (Query1.AJUSTE_CAJA+Query1.TOTAL_GRP_' +
          'ALIMENTOS+Query1.TOTAL_GRP_LIQUIDOS))*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel69: TQRLabel
        Left = 331
        Top = 273
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          875.770833333333300000
          722.312500000000000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel70: TQRLabel
        Left = 331
        Top = 306
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          875.770833333333300000
          809.625000000000000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clMoneyGreen
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr35: TQRExpr
        Left = 301
        Top = 306
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          796.395833333333300000
          809.625000000000000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clMoneyGreen
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(((Query1.AJUSTE_CAJA+Query1.TOTAL_GRP_ALIMENTOS+Query1.TOTAL_GR' +
          'P_LIQUIDOS)-Query1.TOTAL_COSTOS_GRP)/(Query1.AJUSTE_CAJA+Query1.' +
          'TOTAL_GRP_ALIMENTOS+Query1.TOTAL_GRP_LIQUIDOS))*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr36: TQRExpr
        Left = 301
        Top = 358
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          796.395833333333300000
          947.208333333333300000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.SUELDOS / (Query1.AJUSTE_CAJA+Query1.TOTAL_GRP_ALIMENTOS' +
          '+Query1.TOTAL_GRP_LIQUIDOS))*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel71: TQRLabel
        Left = 331
        Top = 358
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          875.770833333333300000
          947.208333333333300000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr37: TQRExpr
        Left = 301
        Top = 375
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          796.395833333333300000
          992.187500000000000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.BONOS / (Query1.AJUSTE_CAJA+Query1.TOTAL_GRP_ALIMENTOS+Q' +
          'uery1.TOTAL_GRP_LIQUIDOS))*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel72: TQRLabel
        Left = 331
        Top = 375
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          875.770833333333300000
          992.187500000000000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr38: TQRExpr
        Left = 301
        Top = 400
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          796.395833333333300000
          1058.333333333333000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.TOTAL_SALARIOS / (Query1.AJUSTE_CAJA+Query1.TOTAL_GRP_AL' +
          'IMENTOS+Query1.TOTAL_GRP_LIQUIDOS))*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel73: TQRLabel
        Left = 331
        Top = 400
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          875.770833333333300000
          1058.333333333333000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr39: TQRExpr
        Left = 661
        Top = 358
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          1748.895833333333000000
          947.208333333333300000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.HORAS_EXTRAS / (Query1.AJUSTE_CAJA+Query1.TOTAL_GRP_ALIM' +
          'ENTOS+Query1.TOTAL_GRP_LIQUIDOS))*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel74: TQRLabel
        Left = 691
        Top = 358
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          1828.270833333333000000
          947.208333333333300000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr40: TQRExpr
        Left = 661
        Top = 375
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          1748.895833333333000000
          992.187500000000000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.BENEFICIOS / (Query1.AJUSTE_CAJA+Query1.TOTAL_GRP_ALIMEN' +
          'TOS+Query1.TOTAL_GRP_LIQUIDOS))*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel75: TQRLabel
        Left = 691
        Top = 375
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          1828.270833333333000000
          992.187500000000000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr41: TQRExpr
        Left = 661
        Top = 400
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          1748.895833333333000000
          1058.333333333333000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.TOTAL_BENEFICIOS / (Query1.AJUSTE_CAJA+Query1.TOTAL_GRP_' +
          'ALIMENTOS+Query1.TOTAL_GRP_LIQUIDOS))*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel76: TQRLabel
        Left = 691
        Top = 400
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          1828.270833333333000000
          1058.333333333333000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr42: TQRExpr
        Left = 301
        Top = 430
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          796.395833333333300000
          1137.708333333333000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '((Query1.TOTAL_SALARIOS+Query1.TOTAL_BENEFICIOS) /  (Query1.AJUS' +
          'TE_CAJA+Query1.TOTAL_GRP_ALIMENTOS+Query1.TOTAL_GRP_LIQUIDOS))*1' +
          '00'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel77: TQRLabel
        Left = 331
        Top = 430
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          875.770833333333300000
          1137.708333333333000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr43: TQRExpr
        Left = 301
        Top = 483
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          796.395833333333300000
          1277.937500000000000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.VAJILLA / (Query1.AJUSTE_CAJA+Query1.TOTAL_GRP_ALIMENTOS' +
          '+Query1.TOTAL_GRP_LIQUIDOS))*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel78: TQRLabel
        Left = 331
        Top = 483
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          875.770833333333300000
          1277.937500000000000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr44: TQRExpr
        Left = 301
        Top = 500
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          796.395833333333300000
          1322.916666666667000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.PRODUCTOS_ASEO / (Query1.AJUSTE_CAJA+Query1.TOTAL_GRP_AL' +
          'IMENTOS+Query1.TOTAL_GRP_LIQUIDOS))*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel79: TQRLabel
        Left = 331
        Top = 500
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          875.770833333333300000
          1322.916666666667000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr45: TQRExpr
        Left = 301
        Top = 517
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          796.395833333333300000
          1367.895833333333000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.REGALOS_CLIENTES / (Query1.AJUSTE_CAJA+Query1.TOTAL_GRP_' +
          'ALIMENTOS+Query1.TOTAL_GRP_LIQUIDOS))*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel80: TQRLabel
        Left = 331
        Top = 517
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          875.770833333333300000
          1367.895833333333000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr46: TQRExpr
        Left = 301
        Top = 534
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          796.395833333333300000
          1412.875000000000000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.DECORACIONES / (Query1.AJUSTE_CAJA+Query1.TOTAL_GRP_ALIM' +
          'ENTOS+Query1.TOTAL_GRP_LIQUIDOS))*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel81: TQRLabel
        Left = 331
        Top = 534
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          875.770833333333300000
          1412.875000000000000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr47: TQRExpr
        Left = 301
        Top = 551
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          796.395833333333300000
          1457.854166666667000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.CUBIERTOS_MESA_COCINA/ (Query1.AJUSTE_CAJA+Query1.TOTAL_' +
          'GRP_ALIMENTOS+Query1.TOTAL_GRP_LIQUIDOS))*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel82: TQRLabel
        Left = 331
        Top = 551
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          875.770833333333300000
          1457.854166666667000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr48: TQRExpr
        Left = 301
        Top = 568
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          796.395833333333300000
          1502.833333333333000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.CRISTALERIA / (Query1.AJUSTE_CAJA+Query1.TOTAL_GRP_ALIME' +
          'NTOS+Query1.TOTAL_GRP_LIQUIDOS))*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel83: TQRLabel
        Left = 331
        Top = 568
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          875.770833333333300000
          1502.833333333333000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr49: TQRExpr
        Left = 301
        Top = 585
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          796.395833333333300000
          1547.812500000000000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.GAS / (Query1.AJUSTE_CAJA+Query1.TOTAL_GRP_ALIMENTOS+Que' +
          'ry1.TOTAL_GRP_LIQUIDOS))*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel84: TQRLabel
        Left = 331
        Top = 585
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          875.770833333333300000
          1547.812500000000000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr50: TQRExpr
        Left = 301
        Top = 602
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          796.395833333333300000
          1592.791666666667000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.LICENCIAS_PATENTES / (Query1.AJUSTE_CAJA+Query1.TOTAL_GR' +
          'P_ALIMENTOS+Query1.TOTAL_GRP_LIQUIDOS))*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel85: TQRLabel
        Left = 331
        Top = 602
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          875.770833333333300000
          1592.791666666667000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr51: TQRExpr
        Left = 661
        Top = 483
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          1748.895833333333000000
          1277.937500000000000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.ENTRETENCION/ (Query1.AJUSTE_CAJA+Query1.TOTAL_GRP_ALIME' +
          'NTOS+Query1.TOTAL_GRP_LIQUIDOS))*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel86: TQRLabel
        Left = 691
        Top = 483
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          1828.270833333333000000
          1277.937500000000000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr52: TQRExpr
        Left = 661
        Top = 500
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          1748.895833333333000000
          1322.916666666667000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.PAPELERIA/ (Query1.AJUSTE_CAJA+Query1.TOTAL_GRP_ALIMENTO' +
          'S+Query1.TOTAL_GRP_LIQUIDOS))*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel87: TQRLabel
        Left = 691
        Top = 500
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          1828.270833333333000000
          1322.916666666667000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr53: TQRExpr
        Left = 661
        Top = 517
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          1748.895833333333000000
          1367.895833333333000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.COMUNICACIONES / (Query1.AJUSTE_CAJA+Query1.TOTAL_GRP_AL' +
          'IMENTOS+Query1.TOTAL_GRP_LIQUIDOS))*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel88: TQRLabel
        Left = 691
        Top = 517
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          1828.270833333333000000
          1367.895833333333000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr54: TQRExpr
        Left = 661
        Top = 534
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          1748.895833333333000000
          1412.875000000000000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.UNIFORMES / (Query1.AJUSTE_CAJA+Query1.TOTAL_GRP_ALIMENT' +
          'OS+Query1.TOTAL_GRP_LIQUIDOS))*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel89: TQRLabel
        Left = 691
        Top = 534
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          1828.270833333333000000
          1412.875000000000000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr55: TQRExpr
        Left = 661
        Top = 551
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          1748.895833333333000000
          1457.854166666667000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.UTENSILIOS / (Query1.AJUSTE_CAJA+Query1.TOTAL_GRP_ALIMEN' +
          'TOS+Query1.TOTAL_GRP_LIQUIDOS))*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel90: TQRLabel
        Left = 691
        Top = 551
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          1828.270833333333000000
          1457.854166666667000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr56: TQRExpr
        Left = 301
        Top = 628
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          796.395833333333300000
          1661.583333333333000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.TOTAL_OTROS_GASTOS / (Query1.AJUSTE_CAJA+Query1.TOTAL_GR' +
          'P_ALIMENTOS+Query1.TOTAL_GRP_LIQUIDOS))*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel91: TQRLabel
        Left = 331
        Top = 628
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          875.770833333333300000
          1661.583333333333000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr57: TQRExpr
        Left = 301
        Top = 661
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          796.395833333333300000
          1748.895833333333000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clGradientActiveCaption
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '((Query1.TOTAL_SALARIOS+Query1.TOTAL_BENEFICIOS+Query1.TOTAL_OTR' +
          'OS_GASTOS)/(Query1.AJUSTE_CAJA+Query1.TOTAL_GRP_ALIMENTOS+Query1' +
          '.TOTAL_GRP_LIQUIDOS))*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel92: TQRLabel
        Left = 331
        Top = 661
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          875.770833333333300000
          1748.895833333333000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clGradientActiveCaption
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr59: TQRExpr
        Left = 301
        Top = 693
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          796.395833333333300000
          1833.562500000000000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clMoneyGreen
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(((Query1.AJUSTE_CAJA+Query1.TOTAL_GRP_ALIMENTOS+Query1.TOTAL_GR' +
          'P_LIQUIDOS)-(Query1.TOTAL_COSTOS_GRP)-(Query1.TOTAL_SALARIOS+Que' +
          'ry1.TOTAL_BENEFICIOS)-(Query1.TOTAL_OTROS_GASTOS))/(Query1.AJUST' +
          'E_CAJA+Query1.TOTAL_GRP_ALIMENTOS+Query1.TOTAL_GRP_LIQUIDOS))*10' +
          '0'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel93: TQRLabel
        Left = 331
        Top = 693
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          875.770833333333300000
          1833.562500000000000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clMoneyGreen
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRDBText33: TQRDBText
        Left = 128
        Top = 745
        Width = 70
        Height = 15
        Size.Values = (
          39.687500000000000000
          338.666666666666700000
          1971.145833333333000000
          185.208333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'CUBIERTOS_ALMUERZO_SEMANA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText34: TQRDBText
        Left = 128
        Top = 777
        Width = 70
        Height = 15
        Size.Values = (
          39.687500000000000000
          338.666666666666700000
          2055.812500000000000000
          185.208333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'CUBIERTOS_ALMUERZO_FDS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText35: TQRDBText
        Left = 368
        Top = 745
        Width = 70
        Height = 15
        Size.Values = (
          39.687500000000000000
          973.666666666666700000
          1971.145833333333000000
          185.208333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'CUBIERTOS_CENA_SEMANA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText36: TQRDBText
        Left = 368
        Top = 777
        Width = 70
        Height = 15
        Size.Values = (
          39.687500000000000000
          973.666666666666700000
          2055.812500000000000000
          185.208333333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'CUBIERTOS_CENA_FDS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRLabel94: TQRLabel
        Left = 360
        Top = 568
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          952.500000000000000000
          1502.833333333333000000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Arriendo Local'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel95: TQRLabel
        Left = 360
        Top = 585
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          952.500000000000000000
          1547.812500000000000000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Reparaci'#243'n y Mantenci'#243'n Equipos'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRDBText37: TQRDBText
        Left = 576
        Top = 568
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          1524.000000000000000000
          1502.833333333333000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'ARRIENDO_LOCAL'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText38: TQRDBText
        Left = 576
        Top = 585
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          1524.000000000000000000
          1547.812500000000000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'REPARACIONES'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRExpr13: TQRExpr
        Left = 661
        Top = 568
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          1748.895833333333000000
          1502.833333333333000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.ARRIENDO_LOCAL / (Query1.AJUSTE_CAJA+Query1.TOTAL_GRP_AL' +
          'IMENTOS+Query1.TOTAL_GRP_LIQUIDOS))*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel96: TQRLabel
        Left = 691
        Top = 568
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          1828.270833333333000000
          1502.833333333333000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr14: TQRExpr
        Left = 661
        Top = 585
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          1748.895833333333000000
          1547.812500000000000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.REPARACIONES/ (Query1.AJUSTE_CAJA+Query1.TOTAL_GRP_ALIME' +
          'NTOS+Query1.TOTAL_GRP_LIQUIDOS))*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel97: TQRLabel
        Left = 691
        Top = 585
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          1828.270833333333000000
          1547.812500000000000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr21: TQRExpr
        Left = 260
        Top = 838
        Width = 50
        Height = 15
        Size.Values = (
          39.687500000000000000
          687.916666666666700000
          2217.208333333333000000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.AJUSTE_CAJA+Query1.TOTAL_GRP_ALIMENTOS+Query1.TOTAL_GRP_' +
          'LIQUIDOS) / (Query1.TOTAL_CUBIERTOS_ALMUERZO + Query1.TOTAL_CUBI' +
          'ERTOS_CENA)'
        Mask = '#,0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel99: TQRLabel
        Left = 240
        Top = 725
        Width = 14
        Height = 15
        Size.Values = (
          39.687500000000000000
          635.000000000000000000
          1918.229166666667000000
          37.041666666666670000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '$'
        Color = clTeal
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
      object QRExpr22: TQRExpr
        Left = 204
        Top = 745
        Width = 50
        Height = 15
        Size.Values = (
          39.687500000000000000
          539.750000000000000000
          1971.145833333333000000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(ALIMENTOS_ALMUERZO_SEMANA+LIQUIDOS_ALMUERZO_SEMANA)/ Query1.CUB' +
          'IERTOS_ALMUERZO_SEMANA'
        Mask = '#,0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr58: TQRExpr
        Left = 204
        Top = 777
        Width = 50
        Height = 15
        Size.Values = (
          39.687500000000000000
          539.750000000000000000
          2055.812500000000000000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(ALIMENTOS_ALMUERZO_FDS+LIQUIDOS_ALMUERZO_FDS) / Query1.CUBIERTO' +
          'S_ALMUERZO_FDS'
        Mask = '#,0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr60: TQRExpr
        Left = 204
        Top = 813
        Width = 50
        Height = 15
        Size.Values = (
          39.687500000000000000
          539.750000000000000000
          2151.062500000000000000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(ALIMENTOS_ALMUERZO_SEMANA+LIQUIDOS_ALMUERZO_SEMANA+ALIMENTOS_AL' +
          'MUERZO_FDS+LIQUIDOS_ALMUERZO_FDS) / Query1.TOTAL_CUBIERTOS_ALMUE' +
          'RZO'
        Mask = '#,0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel101: TQRLabel
        Left = 444
        Top = 725
        Width = 50
        Height = 15
        Size.Values = (
          39.687500000000000000
          1174.750000000000000000
          1918.229166666667000000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '$'
        Color = clTeal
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
      object QRExpr61: TQRExpr
        Left = 444
        Top = 745
        Width = 50
        Height = 15
        Size.Values = (
          39.687500000000000000
          1174.750000000000000000
          1971.145833333333000000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(ALIMENTOS_CENA_SEMANA+LIQUIDOS_CENA_SEMANA+ALIMENTOS_TRASNOCHE_' +
          'SEMANA+LIQUIDOS_TRASNOCHE_SEMANA) / Query1.CUBIERTOS_CENA_SEMANA'
        Mask = '#,0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr62: TQRExpr
        Left = 444
        Top = 777
        Width = 50
        Height = 15
        Size.Values = (
          39.687500000000000000
          1174.750000000000000000
          2055.812500000000000000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(ALIMENTOS_CENA_FDS+LIQUIDOS_CENA_FDS+ALIMENTOS_TRASNOCHE_FDS+LI' +
          'QUIDOS_TRASNOCHE_FDS)/ Query1.CUBIERTOS_CENA_FDS'
        Mask = '#,0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr63: TQRExpr
        Left = 444
        Top = 813
        Width = 50
        Height = 15
        Size.Values = (
          39.687500000000000000
          1174.750000000000000000
          2151.062500000000000000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(ALIMENTOS_CENA_SEMANA+LIQUIDOS_CENA_SEMANA+ALIMENTOS_CENA_FDS+L' +
          'IQUIDOS_CENA_FDS+ALIMENTOS_TRASNOCHE_SEMANA+LIQUIDOS_TRASNOCHE_S' +
          'EMANA+ALIMENTOS_TRASNOCHE_FDS+LIQUIDOS_TRASNOCHE_FDS) / Query1.T' +
          'OTAL_CUBIERTOS_CENA'
        Mask = '#,0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel102: TQRLabel
        Left = 216
        Top = 857
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          2267.479166666667000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '$'
        Color = clTeal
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
      object QRLabel103: TQRLabel
        Left = 576
        Top = 857
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          1524.000000000000000000
          2267.479166666667000000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '$'
        Color = clTeal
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
      object QRLabel98: TQRLabel
        Left = 504
        Top = 745
        Width = 73
        Height = 15
        Size.Values = (
          39.687500000000000000
          1333.500000000000000000
          1971.145833333333000000
          193.145833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Total Semana'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel100: TQRLabel
        Left = 504
        Top = 777
        Width = 73
        Height = 15
        Size.Values = (
          39.687500000000000000
          1333.500000000000000000
          2055.812500000000000000
          193.145833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Total FDS'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr64: TQRExpr
        Left = 652
        Top = 745
        Width = 50
        Height = 15
        Size.Values = (
          39.687500000000000000
          1725.083333333333000000
          1971.145833333333000000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(ALIMENTOS_ALMUERZO_SEMANA+LIQUIDOS_ALMUERZO_SEMANA+ALIMENTOS_CE' +
          'NA_SEMANA+LIQUIDOS_CENA_SEMANA+ALIMENTOS_TRASNOCHE_SEMANA+LIQUID' +
          'OS_TRASNOCHE_SEMANA)/(CUBIERTOS_ALMUERZO_SEMANA+CUBIERTOS_CENA_S' +
          'EMANA)'
        Mask = '#,0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr65: TQRExpr
        Left = 652
        Top = 777
        Width = 50
        Height = 15
        Size.Values = (
          39.687500000000000000
          1725.083333333333000000
          2055.812500000000000000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(ALIMENTOS_ALMUERZO_FDS+LIQUIDOS_ALMUERZO_FDS+ALIMENTOS_CENA_FDS' +
          '+LIQUIDOS_CENA_FDS+ALIMENTOS_TRASNOCHE_FDS+LIQUIDOS_TRASNOCHE_FD' +
          'S)/(CUBIERTOS_ALMUERZO_FDS+CUBIERTOS_CENA_FDS)'
        Mask = '#,0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel104: TQRLabel
        Left = 652
        Top = 725
        Width = 50
        Height = 15
        Size.Values = (
          39.687500000000000000
          1725.083333333333000000
          1918.229166666667000000
          132.291666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '$'
        Color = clTeal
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
      object QRExpr66: TQRExpr
        Left = 576
        Top = 745
        Width = 70
        Height = 15
        Size.Values = (
          39.687500000000000000
          1524.000000000000000000
          1971.145833333333000000
          185.208333333333300000)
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
        ResetAfterPrint = True
        Transparent = True
        Expression = 'CUBIERTOS_ALMUERZO_SEMANA+CUBIERTOS_CENA_SEMANA'
        Mask = '#,0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr67: TQRExpr
        Left = 576
        Top = 777
        Width = 70
        Height = 15
        Size.Values = (
          39.687500000000000000
          1524.000000000000000000
          2055.812500000000000000
          185.208333333333300000)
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
        ResetAfterPrint = True
        Transparent = True
        Expression = 'CUBIERTOS_ALMUERZO_FDS+CUBIERTOS_CENA_FDS'
        Mask = '#,0'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRExpr68: TQRExpr
        Left = 301
        Top = 938
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          796.395833333333300000
          2481.791666666667000000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clMoneyGreen
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(((Query1.AJUSTE_CAJA+Query1.TOTAL_GRP_ALIMENTOS+Query1.TOTAL_GR' +
          'P_LIQUIDOS)-(Query1.TOTAL_COSTOS_GRP)-(Query1.TOTAL_SALARIOS+Que' +
          'ry1.TOTAL_BENEFICIOS)-(Query1.TOTAL_OTROS_GASTOS)+Query1.OTROS_I' +
          'NGRESOS)/(Query1.AJUSTE_CAJA+Query1.TOTAL_GRP_ALIMENTOS+Query1.T' +
          'OTAL_GRP_LIQUIDOS))*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel105: TQRLabel
        Left = 331
        Top = 938
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          875.770833333333300000
          2481.791666666667000000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clMoneyGreen
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel106: TQRLabel
        Left = 0
        Top = 92
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          0.000000000000000000
          243.416666666666700000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Alimentos Trasnoche Semana'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel107: TQRLabel
        Left = 0
        Top = 109
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          0.000000000000000000
          288.395833333333300000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Alimentos Trasnoche Fin de Semana'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRDBText39: TQRDBText
        Left = 216
        Top = 92
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          243.416666666666700000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'ALIMENTOS_TRASNOCHE_SEMANA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRExpr69: TQRExpr
        Left = 301
        Top = 92
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          796.395833333333300000
          243.416666666666700000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.ALIMENTOS_TRASNOCHE_SEMANA / Query1.TOTAL_GRP_ALIMENTOS)' +
          '*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel108: TQRLabel
        Left = 331
        Top = 92
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          875.770833333333300000
          243.416666666666700000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel109: TQRLabel
        Left = 360
        Top = 92
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          952.500000000000000000
          243.416666666666700000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Liquidos Trasnoche Semana'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRDBText40: TQRDBText
        Left = 576
        Top = 92
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          1524.000000000000000000
          243.416666666666700000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'LIQUIDOS_TRASNOCHE_SEMANA'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRExpr70: TQRExpr
        Left = 661
        Top = 92
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          1748.895833333333000000
          243.416666666666700000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.LIQUIDOS_TRASNOCHE_SEMANA / Query1.TOTAL_GRP_LIQUIDOS)*1' +
          '00'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel110: TQRLabel
        Left = 691
        Top = 92
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          1828.270833333333000000
          243.416666666666700000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRDBText41: TQRDBText
        Left = 216
        Top = 109
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          571.500000000000000000
          288.395833333333300000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'ALIMENTOS_TRASNOCHE_FDS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRExpr71: TQRExpr
        Left = 301
        Top = 109
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          796.395833333333300000
          288.395833333333300000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = 
          '(Query1.ALIMENTOS_TRASNOCHE_FDS / Query1.TOTAL_GRP_ALIMENTOS)*10' +
          '0'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel111: TQRLabel
        Left = 331
        Top = 109
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          875.770833333333300000
          288.395833333333300000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel112: TQRLabel
        Left = 360
        Top = 109
        Width = 215
        Height = 15
        Size.Values = (
          39.687500000000000000
          952.500000000000000000
          288.395833333333300000
          568.854166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Liquidos Trasnoche Fin de Semana'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRDBText42: TQRDBText
        Left = 576
        Top = 109
        Width = 80
        Height = 15
        Size.Values = (
          39.687500000000000000
          1524.000000000000000000
          288.395833333333300000
          211.666666666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        DataSet = Query1
        DataField = 'LIQUIDOS_TRASNOCHE_FDS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Mask = '#,0'
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRExpr72: TQRExpr
        Left = 661
        Top = 109
        Width = 30
        Height = 15
        Size.Values = (
          39.687500000000000000
          1748.895833333333000000
          288.395833333333300000
          79.375000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        Expression = '(Query1.LIQUIDOS_TRASNOCHE_FDS / Query1.TOTAL_GRP_LIQUIDOS)*100'
        Mask = '#,0.##'
        ExportAs = exptNumeric
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel113: TQRLabel
        Left = 691
        Top = 109
        Width = 12
        Height = 15
        Size.Values = (
          39.687500000000000000
          1828.270833333333000000
          288.395833333333300000
          31.750000000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Caption = '%'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
  end
  object Query1: TQuery
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select * from rptestado_resultado')
    Left = 168
    Top = 5
  end
  object Table1: TTable
    Active = True
    DatabaseName = 'BDPos'
    DefaultIndex = False
    TableName = 'Conf_Sistema'
    Left = 197
    Top = 5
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
