object FrmGraficoVtaOp: TFrmGraficoVtaOp
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMaximize]
  Caption = 'Graficos Venta Operador'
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
  object cxImage1: TcxImage
    Left = 504
    Top = 13
    AutoSize = True
    Properties.FitMode = ifmProportionalStretch
    Properties.GraphicTransparency = gtTransparent
    TabOrder = 2
    Height = 100
    Width = 140
  end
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
        Categories.DisplayText = 'OPERADOR'
        DataController.DataSource = DataSource1
        DiagramArea.Values.VaryColorsByCategory = True
        DiagramBar.Values.VaryColorsByCategory = True
        DiagramColumn.Active = True
        DiagramColumn.Values.VaryColorsByCategory = True
        DiagramPie.Legend.Alignment = cpaCenter
        DiagramPie.Legend.Border = lbNone
        DiagramPie.Legend.KeyBorder = lbNone
        DiagramPie.Legend.Orientation = cpoVertical
        DiagramPie.Legend.Position = cppRight
        DiagramPie.Styles.ValueCaptions = cxStyle1
        DiagramPie.Values.CaptionPosition = pdvcpOutsideEndWithLeaderLines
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
          DisplayText = 'OPERADOR'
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
        Caption = 'Grafico Venta Operador'
        GridView = ChartView
      end
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    OnCustomDrawReportTitle = dxComponentPrinter1CustomDrawReportTitle
    Left = 576
    Top = 8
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
    DataSet = Q1
    Left = 392
    Top = 8
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '.xls'
    Left = 608
    Top = 4
  end
  object Q1: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select rpt.id_operador,o.nombre,sum(rpt.venta) as totalmas '
      'from rptpropoperador rpt,operador o '
      'where rpt.id_operador=o.id_operador '
      
        'group by rpt.id_operador, o.nombre, rpt.NOMBRE_CAJA, rpt.ID_TURN' +
        'O, o.ID_OPERADOR ')
    Left = 336
    Top = 8
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 712
    Top = 8
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svFont, svTextColor]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      TextColor = clNavy
    end
  end
end
