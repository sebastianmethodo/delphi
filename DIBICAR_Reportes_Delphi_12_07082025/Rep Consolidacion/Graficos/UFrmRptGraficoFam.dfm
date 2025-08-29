object FrmRptGraficoFam: TFrmRptGraficoFam
  Left = 189
  Top = 15
  Caption = 'Graficos Estad'#237'sticos'
  ClientHeight = 656
  ClientWidth = 713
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
    Left = 11
    Top = 4
    Width = 635
    Height = 898
    DataSet = Query2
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
    Options = [FirstPageHeader, Compression]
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
    Units = MM
    Zoom = 80
    PrevFormStyle = fsNormal
    PreviewInitialState = wsNormal
    PrevInitialZoom = qrZoomToFit
    PreviewDefaultSaveType = stQRP
    PreviewLeft = 0
    PreviewTop = 0
    object ColumnHeaderBand1: TQRBand
      Left = 30
      Top = 96
      Width = 575
      Height = 70
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = True
      Size.Values = (
        231.510416666666700000
        1901.692708333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbColumnHeader
    end
    object DetailBand1: TQRBand
      Left = 30
      Top = 166
      Width = 575
      Height = 0
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        0.000000000000000000
        1901.692708333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbDetail
      object QRDBText5: TQRDBText
        Left = 147
        Top = 6
        Width = 34
        Height = 14
        Size.Values = (
          44.979166666666700000
          486.833333333333000000
          21.166666666666700000
          113.770833333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Query2
        DataField = 'Familia'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 10
      end
      object QRDBText6: TQRDBText
        Left = 326
        Top = 6
        Width = 50
        Height = 14
        Size.Values = (
          44.979166666666700000
          1079.500000000000000000
          21.166666666666700000
          166.687500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taRightJustify
        AlignToBand = False
        Color = clWhite
        DataSet = Query2
        DataField = 'TotalVenta'
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 10
      end
    end
    object SummaryBand1: TQRBand
      Left = 30
      Top = 166
      Width = 575
      Height = 350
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
        1157.552083333333000000
        1901.692708333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbSummary
      object QRChart2: TQRChart
        Left = 18
        Top = 5
        Width = 546
        Height = 342
        Size.Values = (
          1129.770833333330000000
          58.208333333333300000
          15.875000000000000000
          1807.104166666670000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        object QRDBChart2: TQRDBChart
          Left = -1
          Top = -1
          Width = 1
          Height = 1
          BackWall.Brush.Style = bsClear
          BackWall.Pen.Visible = False
          Gradient.EndColor = 8454143
          MarginBottom = 0
          MarginLeft = 0
          MarginRight = 5
          MarginTop = 0
          Title.AutoSize = False
          Title.Font.Height = -19
          Title.Font.Style = [fsBold]
          Title.Text.Strings = (
            'Venta de Productos por Familia')
          Title.AdjustFrame = False
          AxisVisible = False
          Chart3DPercent = 20
          ClipPoints = False
          Frame.Visible = False
          LeftAxis.DateTimeFormat = 'h:mm'
          LeftAxis.GridCentered = True
          LeftAxis.LabelsSeparation = 60
          LeftAxis.TickLength = 1
          Legend.DividingLines.Width = 5
          Legend.HorizMargin = 16
          Legend.LegendStyle = lsValues
          Legend.Shadow.HorizSize = 2
          Legend.Shadow.VertSize = 2
          Legend.TextStyle = ltsRightValue
          Legend.TopPos = 25
          View3D = False
          View3DOptions.Elevation = 315
          View3DOptions.Orthogonal = False
          View3DOptions.Perspective = 0
          View3DOptions.Rotation = 360
          View3DWalls = False
          BevelOuter = bvRaised
          DefaultCanvas = 'TGDIPlusCanvas'
          ColorPaletteIndex = 0
          object Series1: TPieSeries
            Cursor = crHourGlass
            Marks.Font.Charset = ANSI_CHARSET
            Marks.Visible = False
            Marks.Style = smsValue
            Marks.Callout.Length = 50
            Marks.Clip = True
            DataSource = Query2
            Title = 'Venta de Productos por Familia'
            XLabelsSource = 'Descripcion'
            XValues.Order = loAscending
            YValues.Name = 'Pie'
            YValues.Order = loNone
            YValues.ValueSource = 'TotalMes'
            Frame.InnerBrush.BackColor = clRed
            Frame.InnerBrush.Gradient.EndColor = clGray
            Frame.InnerBrush.Gradient.MidColor = clWhite
            Frame.InnerBrush.Gradient.StartColor = 4210752
            Frame.InnerBrush.Gradient.Visible = True
            Frame.MiddleBrush.BackColor = clYellow
            Frame.MiddleBrush.Gradient.EndColor = 8553090
            Frame.MiddleBrush.Gradient.MidColor = clWhite
            Frame.MiddleBrush.Gradient.StartColor = clGray
            Frame.MiddleBrush.Gradient.Visible = True
            Frame.OuterBrush.BackColor = clGreen
            Frame.OuterBrush.Gradient.EndColor = 4210752
            Frame.OuterBrush.Gradient.MidColor = clWhite
            Frame.OuterBrush.Gradient.StartColor = clSilver
            Frame.OuterBrush.Gradient.Visible = True
            Frame.Width = 4
            OtherSlice.Legend.Visible = False
            OtherSlice.Text = 'Other'
          end
        end
      end
    end
    object PageFooterBand1: TQRBand
      Left = 30
      Top = 516
      Width = 575
      Height = 32
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        105.833333333333300000
        1901.692708333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbPageFooter
    end
    object TitleBand1: TQRBand
      Left = 30
      Top = 30
      Width = 575
      Height = 66
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = True
      Size.Values = (
        218.281250000000000000
        1901.692708333333000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbTitle
      object QRDBImage1: TQRDBImage
        Left = 6
        Top = 2
        Width = 80
        Height = 59
        Size.Values = (
          195.791666666667000000
          21.166666666666700000
          7.937500000000000000
          264.583333333333000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        DataField = 'Logo'
        DataSet = Table1
        Stretch = True
      end
      object QRDBText11: TQRDBText
        Left = 104
        Top = 4
        Width = 50
        Height = 16
        Frame.Color = clWhite
        Size.Values = (
          52.916666666666670000
          343.958333333333300000
          13.229166666666670000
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
      object QRDBText12: TQRDBText
        Left = 104
        Top = 23
        Width = 42
        Height = 13
        Frame.Color = clWhite
        Size.Values = (
          42.994791666666670000
          343.958333333333300000
          76.067708333333330000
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
      object QRDBText13: TQRDBText
        Left = 104
        Top = 39
        Width = 39
        Height = 13
        Frame.Color = clWhite
        Size.Values = (
          42.994791666666670000
          343.958333333333300000
          128.984375000000000000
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
      object QRLabel3: TQRLabel
        Left = 354
        Top = 4
        Width = 212
        Height = 19
        Frame.Color = clWhite
        Size.Values = (
          62.838541666666670000
          1170.781250000000000000
          13.229166666666670000
          701.145833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Gr'#225'fico de Venta de Familias'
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
    end
  end
  object Query2: TQuery
    DatabaseName = 'BDPos'
    SQL.Strings = (
      'Select F.Descripcion, SUM(PrecioUnit*cantidad) as TotalMes'
      
        '                                  From Familia F, Producto P, Ve' +
        'ntaHist V'
      
        '                                  Where F.Id_Familia=P.Id_Famili' +
        'a'
      
        '                                  And P.Id_Producto=V.Id_Product' +
        'o'
      '                                  And F.Clase=1'
      '                                  Group by F.Descripcion')
    Left = 8
    Top = 40
  end
  object Table1: TTable
    DatabaseName = 'BDPos'
    DefaultIndex = False
    TableName = 'Conf_Sistema'
    Left = 47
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
