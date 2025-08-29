object FrmGraficoVtaMay: TFrmGraficoVtaMay
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMaximize]
  Caption = 'Graficos Venta Grupo Mayor'
  ClientHeight = 631
  ClientWidth = 984
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poDesktopCenter
  WindowState = wsMaximized
  TextHeight = 15
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 984
    Height = 44
    Align = alTop
    TabOrder = 0
    object cxButton1: TcxButton
      Left = 1
      Top = 1
      Width = 128
      Height = 42
      Align = alLeft
      Caption = 'IMPRIMIR'
      OptionsImage.ImageIndex = 19
      OptionsImage.Images = MainForm.ilMedium
      TabOrder = 0
      OnClick = cxButton1Click
    end
    object btnsalir: TcxButton
      Left = 855
      Top = 1
      Width = 128
      Height = 42
      Align = alRight
      Caption = 'SALIR'
      OptionsImage.ImageIndex = 70
      OptionsImage.Images = MainForm.ilMedium
      TabOrder = 1
      OnClick = btnsalirClick
    end
    object btnexportxls: TcxButton
      Left = 129
      Top = 1
      Width = 128
      Height = 42
      Hint = 'Exportar a Excel'
      Align = alLeft
      Caption = 'EXCEL'
      LookAndFeel.NativeStyle = True
      OptionsImage.ImageIndex = 108
      OptionsImage.Images = MainForm.ilMedium
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = btnexportxlsClick
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 44
    Width = 984
    Height = 587
    Align = alClient
    TabOrder = 1
    object Grid: TcxGrid
      Left = 1
      Top = 1
      Width = 982
      Height = 585
      Align = alClient
      TabOrder = 0
      LevelTabs.Style = 10
      RootLevelOptions.DetailTabsPosition = dtpTop
      object ChartView: TcxGridDBChartView
        Categories.DataBinding.FieldName = 'nombre'
        Categories.DisplayText = 'GRUPO'
        DataController.DataSource = DataSource1
        DiagramArea.Values.VaryColorsByCategory = True
        DiagramBar.Values.VaryColorsByCategory = True
        DiagramColumn.Values.VaryColorsByCategory = True
        DiagramPie.Active = True
        DiagramPie.Legend.Position = cppNone
        DiagramPie.Values.CaptionPosition = pdvcpInsideEnd
        DiagramPie.Values.CaptionItems = [pdvciCategory, pdvciPercentage]
        DiagramStackedArea.Values.VaryColorsByCategory = True
        DiagramStackedBar.Values.VaryColorsByCategory = True
        DiagramStackedColumn.Values.VaryColorsByCategory = True
        Legend.Border = lbSingle
        Legend.Position = cppNone
        OptionsView.CategoriesPerPage = 10
        ToolBox.CustomizeButton = True
        ToolBox.DataLevelsInfoVisible = dlivAlways
        ToolBox.DiagramSelector = True
        object ChartViewDataGroupProduct: TcxGridDBChartDataGroup
          DataBinding.FieldName = 'nombre'
          DisplayText = 'GRUPO'
        end
        object ChartViewSeriesPaymentAmount: TcxGridDBChartSeries
          DataBinding.FieldName = 'totalmas'
          DisplayText = 'TOTAL VENTA'
          SortOrder = soDescending
        end
      end
      object TableView: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        Navigator.Buttons.First.Visible = True
        Navigator.Buttons.PriorPage.Visible = True
        Navigator.Buttons.Prior.Visible = True
        Navigator.Buttons.Next.Visible = True
        Navigator.Buttons.NextPage.Visible = True
        Navigator.Buttons.Last.Visible = True
        Navigator.Buttons.Insert.Visible = True
        Navigator.Buttons.Delete.Visible = True
        Navigator.Buttons.Edit.Visible = True
        Navigator.Buttons.Post.Visible = True
        Navigator.Buttons.Cancel.Visible = True
        Navigator.Buttons.Refresh.Visible = True
        Navigator.Buttons.SaveBookmark.Visible = True
        Navigator.Buttons.GotoBookmark.Visible = True
        Navigator.Buttons.Filter.Visible = True
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = '$0,'
            Kind = skSum
            Column = TableViewPaymentAmount
          end
          item
            Format = '0'
            Kind = skSum
            Column = TableViewQuantity
          end
          item
            Format = '0'
            Kind = skCount
            Column = TableViewOrderCount
          end>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnGrouping = False
        OptionsCustomize.ColumnSorting = False
        OptionsSelection.MultiSelect = True
        OptionsView.GroupSummaryLayout = gslAlignWithColumns
        object TableViewProduct: TcxGridDBColumn
          DataBinding.FieldName = 'Product'
          DataBinding.IsNullValueType = True
          Width = 131
        end
        object TableViewCustomer: TcxGridDBColumn
          DataBinding.FieldName = 'Customer'
          DataBinding.IsNullValueType = True
          Width = 131
        end
        object TableViewPaymentType: TcxGridDBColumn
          Caption = 'Payment Type'
          DataBinding.FieldName = 'PaymentType'
          DataBinding.IsNullValueType = True
          Width = 91
        end
        object TableViewPurchaseDate: TcxGridDBColumn
          Caption = 'Purchase Date'
          DataBinding.FieldName = 'PurchaseDate'
          DataBinding.IsNullValueType = True
        end
        object TableViewQuantity: TcxGridDBColumn
          DataBinding.FieldName = 'Quantity'
          DataBinding.IsNullValueType = True
          Width = 76
        end
        object TableViewPaymentAmount: TcxGridDBColumn
          Caption = 'Payment Amount'
          DataBinding.FieldName = 'PaymentAmount'
          DataBinding.IsNullValueType = True
          Width = 107
        end
        object TableViewOrderCount: TcxGridDBColumn
          Caption = 'Order Count'
          DataBinding.IsNullValueType = True
          GroupSummaryAlignment = taRightJustify
          Width = 83
        end
      end
      object GridLevelChart: TcxGridLevel
        Caption = 'Grafico Venta Grupo Mayor'
        GridView = ChartView
      end
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 544
    Top = 16
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = Grid
      PrinterPage.DMPaper = 9
      PrinterPage.Footer = 6350
      PrinterPage.GrayShading = True
      PrinterPage.Header = 6350
      PrinterPage.Margins.Bottom = 12700
      PrinterPage.Margins.Left = 12700
      PrinterPage.Margins.Right = 12700
      PrinterPage.Margins.Top = 12700
      PrinterPage.PageSize.X = 210000
      PrinterPage.PageSize.Y = 297000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 2
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object DataSource1: TDataSource
    DataSet = ADOQuery1
    Left = 336
    Top = 8
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '.xls'
    Left = 584
    Top = 12
  end
  object ADOQuery1: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select g.id_grupomayor,g.nombre,sum(v.preciounit*v.cantidad) as ' +
        'totalmas '
      'from ventahist v, familia f, grupomayor g, producto p '
      
        'where f.Id_familia = p.id_Familia AND p.Id_producto = v.Id_produ' +
        'cto AND f.id_grupomayor=g.id_grupomayor '
      'and v.fecha >= '#39'2024-10-01'#39' and v.fecha <= '#39'2025-01-10'#39'  '
      'group by g.id_grupomayor, g.nombre '
      'order by g.nombre')
    Left = 392
    Top = 8
  end
end
