object FrmRptGraficoOpXProd: TFrmRptGraficoOpXProd
  Left = 254
  Top = 117
  Caption = 'FrmRptGraficoOpXProd'
  ClientHeight = 533
  ClientWidth = 849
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
  object OpXProdGrafico: TQuickRep
    Left = 0
    Top = 0
    Width = 816
    Height = 1056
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
      100.012500000000000000
      2794.000000000000000000
      100.012500000000000000
      2159.000000000000000000
      100.012500000000000000
      100.012500000000000000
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
    Units = Pixels
    Zoom = 100
    PrevFormStyle = fsNormal
    PreviewInitialState = wsNormal
    PrevInitialZoom = qrZoomToFit
    PreviewDefaultSaveType = stQRP
    PreviewLeft = 0
    PreviewTop = 0
    object QRBand4: TQRBand
      Left = 38
      Top = 38
      Width = 740
      Height = 85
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
        224.895833333333300000
        1957.916666666667000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbTitle
      object Ven: TQRLabel
        Left = 496
        Top = 8
        Width = 233
        Height = 25
        Size.Values = (
          66.145833333333330000
          1312.333333333333000000
          21.166666666666670000
          616.479166666666700000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Venta Operador por Producto'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 12
      end
      object QRDBImage1: TQRDBImage
        Left = 0
        Top = 0
        Width = 105
        Height = 81
        Size.Values = (
          214.312500000000000000
          0.000000000000000000
          0.000000000000000000
          277.812500000000000000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        DataField = 'Logo'
        DataSet = Table1
        Stretch = True
      end
      object QRDBText5: TQRDBText
        Left = 115
        Top = 11
        Width = 62
        Height = 20
        Size.Values = (
          52.916666666666670000
          304.270833333333300000
          29.104166666666670000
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
        Top = 40
        Width = 55
        Height = 18
        Size.Values = (
          47.625000000000000000
          304.270833333333300000
          105.833333333333300000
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
        Top = 56
        Width = 49
        Height = 18
        Size.Values = (
          47.625000000000000000
          304.270833333333300000
          148.166666666666700000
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
        Left = 211
        Top = 56
        Width = 23
        Height = 17
        Size.Values = (
          44.979166666666670000
          558.270833333333300000
          148.166666666666700000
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
      object QRLabel7: TQRLabel
        Left = 198
        Top = 56
        Width = 13
        Height = 18
        Size.Values = (
          47.625000000000000000
          523.875000000000000000
          148.166666666666700000
          34.395833333333330000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = ' - '
        Color = clWhite
        Transparent = True
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel9: TQRLabel
        Left = 480
        Top = 64
        Width = 247
        Height = 17
        Size.Values = (
          44.979166666666670000
          1270.000000000000000000
          169.333333333333300000
          653.520833333333300000)
        XLColumn = 0
        XLNumFormat = nfGeneral
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Fecha:'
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
    object grafico: TQRChart
      Left = 48
      Top = 144
      Width = 721
      Height = 313
      Size.Values = (
        828.145833333333300000
        127.000000000000000000
        381.000000000000000000
        1907.645833333333000000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      object QRDBChart1: TQRDBChart
        Left = -1
        Top = -1
        Width = 1
        Height = 1
        Title.Font.Height = -13
        Title.Text.Strings = (
          'Gr'#225'fico Venta Operador por Producto')
        LeftAxis.TickLength = 5
        View3DOptions.Elevation = 315
        View3DOptions.Orthogonal = False
        View3DOptions.Perspective = 0
        View3DOptions.Rotation = 360
        DefaultCanvas = 'TGDIPlusCanvas'
        ColorPaletteIndex = 0
        object Series1: TBarSeries
          ColorEachPoint = True
          DataSource = Query1
          Title = 'GRAFICO VENTA OPERADOR POR PRODUCTO'
          XLabelsSource = 'nombre'
          MultiBar = mbNone
          XValues.Name = 'X'
          XValues.Order = loAscending
          XValues.ValueSource = 'tot_prod'
          YValues.Name = 'Bar'
          YValues.Order = loNone
          YValues.ValueSource = 'tot_prod'
        end
      end
    end
    object Producto: TQRLabel
      Left = 272
      Top = 180
      Width = 58
      Height = 17
      Size.Values = (
        44.979166666666670000
        719.666666666666700000
        476.250000000000000000
        153.458333333333300000)
      XLColumn = 0
      XLNumFormat = nfGeneral
      Alignment = taLeftJustify
      AlignToBand = False
      Caption = 'Producto'
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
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
  object Table1: TTable
    Active = True
    DatabaseName = 'bdpos'
    DefaultIndex = False
    TableName = 'conf_sistema'
    Left = 214
    Top = 14
  end
  object Query1: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'select v.id_mesa,v.id_operador, v.id_producto, v.desc_prod, v.pr' +
        'eciounit, '
      'o.nombre, v.fecha,sum(v.cantidad) as tot_prod, '
      
        'sum(v.cantidad*v.preciounit) as total, f.descripcion from ventah' +
        'ist v, '
      'operador o, familia f where v.id_operador=o.id_operador '
      'and v.id_familia=f.id_familia  and v.fecha>="2011-10-01"  '
      'and v.fecha <="2011-10-01"  '
      'and v.id_producto=6203'
      'group by v.fecha, v.id_operador  order by v.fecha, v.desc_prod')
    Left = 40
    Top = 488
  end
end
