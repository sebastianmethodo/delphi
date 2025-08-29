object FrmGraficoVtaHorario: TFrmGraficoVtaHorario
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMaximize]
  Caption = 'Graficos Venta x Horario'
  ClientHeight = 629
  ClientWidth = 976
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
    Width = 976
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
      Left = 847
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
    Width = 976
    Height = 585
    Align = alClient
    TabOrder = 1
    object Grid: TcxGrid
      Left = 1
      Top = 49
      Width = 974
      Height = 535
      Align = alClient
      TabOrder = 0
      LevelTabs.Style = 10
      RootLevelOptions.DetailTabsPosition = dtpTop
      object ChartView: TcxGridDBChartView
        Categories.DataBinding.FieldName = 'PeriodoGlosa'
        Categories.DisplayText = 'PERIODO'
        DataController.DataSource = DataSource1
        DiagramArea.Values.VaryColorsByCategory = True
        DiagramBar.Values.VaryColorsByCategory = True
        DiagramColumn.Active = True
        DiagramColumn.Values.VaryColorsByCategory = True
        DiagramPie.Legend.Alignment = cpaCenter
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
          DataBinding.FieldName = 'PeriodoGlosa'
          DisplayText = 'PERIODO'
        end
        object ChartViewSeriesPaymentAmount: TcxGridDBChartSeries
          DataBinding.FieldName = 'Totalito'
          DisplayText = 'VENTA'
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
        DataController.DataSource = DataSource1
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = '$0,'
            Kind = skSum
          end
          item
            Format = '0'
            Kind = skSum
          end
          item
            Format = '0'
            Kind = skCount
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = 'Tot. Vta.=$ ,0.00'
            Kind = skSum
            FieldName = 'Totalito'
            Column = TableViewTotalito
          end
          item
            Format = 'Tot. Vta X Per.=$ ,0.00'
            Kind = skSum
            FieldName = 'TotalPeriodo'
            Column = TableViewTotalPeriodo
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnGrouping = False
        OptionsSelection.MultiSelect = True
        OptionsView.Footer = True
        OptionsView.GroupSummaryLayout = gslAlignWithColumns
        object TableViewPeriodoGlosa: TcxGridDBColumn
          Caption = 'PERIODO'
          DataBinding.FieldName = 'PeriodoGlosa'
          PropertiesClassName = 'TcxTextEditProperties'
          Width = 236
        end
        object TableViewTotalito: TcxGridDBColumn
          Caption = 'VENTA'
          DataBinding.FieldName = 'Totalito'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Width = 130
        end
        object TableViewTotalPeriodo: TcxGridDBColumn
          Caption = 'VENTA TOTAL X PERIODO'
          DataBinding.FieldName = 'TotalPeriodo'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Width = 144
        end
        object TableViewperiodo: TcxGridDBColumn
          DataBinding.FieldName = 'periodo'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Visible = False
        end
        object TableViewporcenta1: TcxGridDBColumn
          Caption = '% VTA. TOTAL EN RANGO HORARIO'
          DataBinding.FieldName = 'porcenta1'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = '0.00%'
          Properties.ReadOnly = True
          Width = 198
        end
        object TableViewporcenta2: TcxGridDBColumn
          Caption = '% SOBRE VTA. TOTAL EN PERIODO'
          DataBinding.FieldName = 'porcenta2'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = '0.00%'
          Properties.ReadOnly = True
          Width = 189
        end
      end
      object GridLevel1: TcxGridLevel
        Caption = 'Reporte Venta x Horario'
        GridView = TableView
      end
      object GridLevel2: TcxGridLevel
        Caption = 'Grafico Venta x Horario'
        GridView = ChartView
      end
    end
    object Panel3: TPanel
      Left = 1
      Top = 1
      Width = 974
      Height = 48
      Align = alTop
      TabOrder = 1
      object lbltotal: TLabel
        Left = 8
        Top = 5
        Width = 44
        Height = 16
        Caption = 'lbltotal'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Lblfecha: TLabel
        Left = 8
        Top = 26
        Width = 51
        Height = 16
        Caption = 'lblfecha'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblhora: TLabel
        Left = 576
        Top = 26
        Width = 45
        Height = 16
        Caption = 'lblhora'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblfam: TLabel
        Left = 344
        Top = 5
        Width = 40
        Height = 16
        Caption = 'lblfam'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lblprod: TLabel
        Left = 576
        Top = 5
        Width = 45
        Height = 16
        Caption = 'lblprod'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    DateFormat = 4
    Version = 0
    OnCustomDrawReportTitle = dxComponentPrinter1CustomDrawReportTitle
    Left = 432
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = Grid
      PageNumberFormat = pnfNumeral
      PrinterPage.DMPaper = 9
      PrinterPage.Footer = 6350
      PrinterPage.GrayShading = True
      PrinterPage.Header = 6350
      PrinterPage.Margins.Bottom = 12700
      PrinterPage.Margins.Left = 12700
      PrinterPage.Margins.Right = 12700
      PrinterPage.Margins.Top = 12700
      PrinterPage.PageFooter.LeftTitle.Strings = (
        'Fecha Impresion: [Date Printed]')
      PrinterPage.PageSize.X = 210000
      PrinterPage.PageSize.Y = 297000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 2
      ReportDocument.CreationDate = 45685.779121446760000000
      ShrinkToPageWidth = True
      TimeFormat = 0
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object DataSource1: TDataSource
    DataSet = Q1
    Left = 528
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
    OnCalcFields = Q1CalcFields
    Parameters = <>
    SQL.Strings = (
      ' SELECT periodo, '
      ' CASE '
      ' WHEN periodo=6 THEN '#39'De 06:00 a 07:00'#39'  '
      ' WHEN periodo=7 THEN '#39'De 07:00 a 08:00'#39'  '
      ' WHEN periodo=8 THEN '#39'De 08:00 a 09:00'#39'  '
      ' WHEN periodo=9 THEN '#39'De 09:00 a 10:00'#39'  '
      ' WHEN periodo=10 THEN '#39'De 10:00 a 11:00'#39'  '
      ' WHEN periodo=11 THEN '#39'De 11:00 a 12:00'#39' '
      ' WHEN periodo=12 THEN '#39'De 12:00 a 13:00'#39'  '
      ' WHEN periodo=13 THEN '#39'De 13:00 a 14:00'#39'  '
      ' WHEN periodo=14 THEN '#39'De 14:00 a 15:00'#39'  '
      ' WHEN periodo=15 THEN '#39'De 15:00 a 16:00'#39'  '
      ' WHEN periodo=16 THEN '#39'De 16:00 a 17:00'#39'  '
      ' WHEN periodo=17 THEN '#39'De 17:00 a 18:00'#39'  '
      ' WHEN periodo=18 THEN '#39'De 18:00 a 19:00'#39'  '
      ' WHEN periodo=19 THEN '#39'De 19:00 a 20:00'#39'  '
      ' WHEN periodo=20 THEN '#39'De 20:00 a 21:00'#39'  '
      ' WHEN periodo=21 THEN '#39'De 21:00 a 22:00'#39'  '
      ' WHEN periodo=22 THEN '#39'De 22:00 a 23:00'#39'  '
      ' WHEN periodo=23 THEN '#39'De 23:00 a 00:00'#39'  '
      ' WHEN periodo=24 THEN '#39'De 00:00 a 01:00'#39'  '
      ' WHEN periodo=25 THEN '#39'De 01:00 a 02:00'#39'  '
      ' WHEN periodo=26 THEN '#39'De 02:00 a 03:00'#39'  '
      ' WHEN periodo=27 THEN '#39'De 03:00 a 04:00'#39'  '
      ' WHEN periodo=28 THEN '#39'De 04:00 a 05:00'#39'  '
      ' WHEN periodo=29 THEN '#39'De 05:00 a 06:00'#39'  '
      ' END '
      
        ' AS PeriodoGlosa, SUM(total) as Totalito,TotalPeriodo FROM rptve' +
        'ntahorario WHERE periodo IS NOT NULL '
      ' GROUP BY periodo, totalperiodo'
      '')
    Left = 336
    object Q1periodo: TIntegerField
      FieldName = 'periodo'
    end
    object Q1PeriodoGlosa: TStringField
      FieldName = 'PeriodoGlosa'
      ReadOnly = True
      Size = 16
    end
    object Q1Totalito: TFloatField
      FieldName = 'Totalito'
      ReadOnly = True
    end
    object Q1TotalPeriodo: TFloatField
      FieldName = 'TotalPeriodo'
    end
    object Q1porcenta1: TFloatField
      FieldKind = fkCalculated
      FieldName = 'porcenta1'
      Calculated = True
    end
    object Q1porcenta2: TFloatField
      FieldKind = fkCalculated
      FieldName = 'porcenta2'
      Calculated = True
    end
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
