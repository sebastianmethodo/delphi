object FrmRptGraficoVta: TFrmRptGraficoVta
  Left = 210
  Top = 183
  Width = 858
  Height = 724
  Caption = 'FrmRptGraficoVta'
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
    Left = 20
    Top = 12
    Width = 635
    Height = 898
    Frame.Color = clBlack
    Frame.DrawTop = False
    Frame.DrawBottom = False
    Frame.DrawLeft = False
    Frame.DrawRight = False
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
    Page.Values = (
      100
      2970
      100
      2100
      100
      100
      0)
    PrinterSettings.Copies = 1
    PrinterSettings.Duplex = False
    PrinterSettings.FirstPage = 0
    PrinterSettings.LastPage = 0
    PrinterSettings.OutputBin = Auto
    PrintIfEmpty = True
    SnapToGrid = True
    Units = MM
    Zoom = 80
    object ColumnHeaderBand1: TQRBand
      Left = 30
      Top = 96
      Width = 575
      Height = 77
      Frame.Color = clBlack
      Frame.DrawTop = True
      Frame.DrawBottom = False
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = True
      Size.Values = (
        254.661458333333
        1901.69270833333)
      BandType = rbColumnHeader
      object QRDBImage1: TQRDBImage
        Left = 6
        Top = 2
        Width = 78
        Height = 59
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          195.791666666667
          21.1666666666667
          7.9375
          256.645833333333)
        DataField = 'Logo'
        DataSet = Table1
        Stretch = True
      end
      object QRDBText11: TQRDBText
        Left = 110
        Top = 4
        Width = 50
        Height = 16
        Frame.Color = clWhite
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.9166666666667
          363.802083333333
          13.2291666666667
          165.364583333333)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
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
        WordWrap = True
        FontSize = 12
      end
      object QRDBText12: TQRDBText
        Left = 110
        Top = 23
        Width = 42
        Height = 13
        Frame.Color = clWhite
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.9947916666667
          363.802083333333
          76.0677083333333
          138.90625)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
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
        WordWrap = True
        FontSize = 9
      end
      object QRDBText13: TQRDBText
        Left = 110
        Top = 39
        Width = 39
        Height = 13
        Frame.Color = clWhite
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.9947916666667
          363.802083333333
          128.984375
          128.984375)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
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
        WordWrap = True
        FontSize = 9
      end
      object QRLabel3: TQRLabel
        Left = 398
        Top = 4
        Width = 171
        Height = 19
        Frame.Color = clWhite
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          62.8385416666667
          1316.30208333333
          13.2291666666667
          565.546875)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Gráfico de Venta Diaria'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -19
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 14
      end
    end
    object DetailBand1: TQRBand
      Left = 30
      Top = 173
      Width = 575
      Height = 0
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        0
        1901.69270833333)
      BandType = rbDetail
      object QRDBText5: TQRDBText
        Left = 147
        Top = 6
        Width = 34
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          486.833333333333
          21.1666666666667
          113.770833333333)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataField = 'Familia'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText6: TQRDBText
        Left = 326
        Top = 6
        Width = 50
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.9791666666667
          1079.5
          21.1666666666667
          166.6875)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataField = 'TotalVenta'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
    end
    object SummaryBand1: TQRBand
      Left = 30
      Top = 173
      Width = 575
      Height = 350
      Frame.Color = clBlack
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = True
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        1157.55208333333
        1901.69270833333)
      BandType = rbSummary
      object QRChart2: TQRChart
        Left = 19
        Top = 3
        Width = 545
        Height = 322
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          1064.94791666667
          62.8385416666667
          9.921875
          1802.47395833333)
        object QRDBChart2: TQRDBChart
          Left = -1
          Top = -1
          Width = 1
          Height = 1
          BackWall.Brush.Color = clWhite
          Gradient.EndColor = 8454143
          MarginBottom = 0
          MarginLeft = 0
          MarginRight = 0
          MarginTop = 0
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clBlue
          Title.Font.Height = -19
          Title.Font.Name = 'Arial'
          Title.Font.Style = [fsBold]
          Title.Frame.Visible = True
          Title.Text.Strings = (
            'Venta Diaria')
          Chart3DPercent = 20
          LeftAxis.DateTimeFormat = 'h:mm'
          LeftAxis.GridCentered = True
          LeftAxis.LabelsSeparation = 60
          LeftAxis.StartPosition = 1
          LeftAxis.TickLength = 1
          Legend.DividingLines.Width = 5
          Legend.HorizMargin = 16
          Legend.LegendStyle = lsValues
          Legend.ShadowSize = 2
          Legend.TextStyle = ltsRightValue
          Legend.TopPos = 36
          View3D = False
          View3DOptions.Elevation = 315
          View3DOptions.Orthogonal = False
          View3DOptions.Perspective = 0
          View3DOptions.Rotation = 360
          BevelOuter = bvRaised
          object Series1: TBarSeries
            Marks.ArrowLength = 20
            Marks.Visible = True
            DataSource = Query1
            SeriesColor = clRed
            ShowInLegend = False
            Title = 'venta'
            XLabelsSource = 'Fecha'
            XValues.DateTime = True
            XValues.Name = 'X'
            XValues.Multiplier = 1
            XValues.Order = loAscending
            XValues.ValueSource = 'Fecha'
            YValues.DateTime = False
            YValues.Name = 'Bar'
            YValues.Multiplier = 1
            YValues.Order = loNone
            YValues.ValueSource = 'TotalVenta'
          end
        end
      end
    end
    object PageFooterBand1: TQRBand
      Left = 30
      Top = 523
      Width = 575
      Height = 32
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        105.833333333333
        1901.69270833333)
      BandType = rbPageFooter
    end
    object TitleBand1: TQRBand
      Left = 30
      Top = 30
      Width = 575
      Height = 66
      Frame.Color = clBlack
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = True
      Size.Values = (
        218.28125
        1901.69270833333)
      BandType = rbTitle
    end
  end
  object Table1: TTable
    Active = True
    DatabaseName = 'BDPos'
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
  object Query1: TQuery
    DatabaseName = 'BDPOS'
    SQL.Strings = (
      'Select Fecha,SUM(PrecioUnit*Cantidad) As TotalVenta '
      '                    From VentaHist '
      'group by fecha')
    Left = 74
    Top = 66
  end
end
