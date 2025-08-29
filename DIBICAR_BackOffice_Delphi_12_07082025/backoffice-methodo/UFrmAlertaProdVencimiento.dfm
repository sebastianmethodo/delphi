object FrmAlertaProdVencimiento: TFrmAlertaProdVencimiento
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Vencimiento Productos'
  ClientHeight = 441
  ClientWidth = 926
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poMainFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 926
    Height = 41
    Align = alTop
    BevelOuter = bvLowered
    TabOrder = 0
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 41
    Width = 926
    Height = 400
    Align = alClient
    TabOrder = 1
    object cxGrid1DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      Navigator.Buttons.First.Enabled = False
      Navigator.Buttons.First.Visible = False
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Enabled = False
      Navigator.Buttons.Insert.Visible = False
      Navigator.Buttons.Append.Enabled = False
      Navigator.Buttons.Delete.Enabled = False
      Navigator.Buttons.Delete.Visible = False
      Navigator.Buttons.Edit.Enabled = False
      Navigator.Buttons.Edit.Visible = False
      Navigator.Buttons.Post.Enabled = False
      Navigator.Buttons.Post.Visible = False
      Navigator.Buttons.Cancel.Enabled = False
      Navigator.Buttons.Cancel.Visible = False
      Navigator.Buttons.Refresh.Visible = False
      Navigator.Buttons.SaveBookmark.Enabled = False
      Navigator.Buttons.SaveBookmark.Visible = False
      Navigator.Buttons.GotoBookmark.Enabled = False
      Navigator.Buttons.GotoBookmark.Visible = False
      Navigator.Buttons.Filter.Enabled = False
      Navigator.Buttons.Filter.Visible = False
      Navigator.InfoPanel.Visible = True
      Navigator.Visible = True
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = DataSource1
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.GroupByBox = False
      object cxGrid1DBTableView1folio: TcxGridDBColumn
        Caption = 'FOLIO'
        DataBinding.FieldName = 'folio'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
      end
      object cxGrid1DBTableView1ID_ARTICULO: TcxGridDBColumn
        Caption = 'COD.'
        DataBinding.FieldName = 'ID_ARTICULO'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
      end
      object cxGrid1DBTableView1NOMBRE: TcxGridDBColumn
        Caption = 'NOMBRE ARTICULO'
        DataBinding.FieldName = 'NOMBRE'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        Width = 341
      end
      object cxGrid1DBTableView1ESTADO: TcxGridDBColumn
        DataBinding.FieldName = 'ESTADO'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        Width = 218
      end
      object cxGrid1DBTableView1cantidad: TcxGridDBColumn
        Caption = 'CANTIDAD'
        DataBinding.FieldName = 'cantidad'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        Width = 85
      end
      object cxGrid1DBTableView1unidad: TcxGridDBColumn
        Caption = 'UNIDAD'
        DataBinding.FieldName = 'unidad'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        Width = 56
      end
      object cxGrid1DBTableView1vencimiento: TcxGridDBColumn
        Caption = 'VENCIMIENTO'
        DataBinding.FieldName = 'vencimiento'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        Width = 90
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    ExplorerStubLink = dxComponentPrinter1Link1
    PrintTitle = 'LISTADO DE PROVEEDORES'
    Version = 0
    Left = 479
    Top = 101
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = cxGrid1
      DateFormat = 0
      PageNumberFormat = pnfNumeral
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 6350
      PrinterPage.GrayShading = True
      PrinterPage.Header = 6350
      PrinterPage.Margins.Bottom = 12700
      PrinterPage.Margins.Left = 12700
      PrinterPage.Margins.Right = 12700
      PrinterPage.Margins.Top = 12700
      PrinterPage.PageFooter.CenterTitle.Strings = (
        'Pagina:[Page #]   ')
      PrinterPage.PageFooter.Font.Charset = DEFAULT_CHARSET
      PrinterPage.PageFooter.Font.Color = clWindowText
      PrinterPage.PageFooter.Font.Height = -11
      PrinterPage.PageFooter.Font.Name = 'Tahoma'
      PrinterPage.PageFooter.Font.Style = []
      PrinterPage.PageHeader.CenterTitle.Strings = (
        '')
      PrinterPage.PageHeader.Font.Charset = DEFAULT_CHARSET
      PrinterPage.PageHeader.Font.Color = clWindowText
      PrinterPage.PageHeader.Font.Height = -11
      PrinterPage.PageHeader.Font.Name = 'Tahoma'
      PrinterPage.PageHeader.Font.Style = []
      PrinterPage.PageSize.X = 215900
      PrinterPage.PageSize.Y = 279400
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 2
      ReportDocument.Caption = 'New Report'
      ReportDocument.CreationDate = 45833.607109131950000000
      ReportTitle.Font.Charset = ANSI_CHARSET
      ReportTitle.Font.Color = clWindowText
      ReportTitle.Font.Height = -15
      ReportTitle.Font.Name = 'Arial'
      ReportTitle.Font.Style = [fsBold]
      ShrinkToPageWidth = True
      TimeFormat = 0
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Times New Roman'
      Font.Style = []
      OptionsCards.Shadow.Color = clBlack
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object DataSource1: TDataSource
    DataSet = qSS_Query1
    Left = 336
    Top = 144
  end
  object qSS_Query1: TFDQuery
    Connection = ModuloBD.FD_SqlServer
    SQL.Strings = (
      
        'select al.folio_produccion as folio, al.id_articulo as ID_ARTICU' +
        'LO,ar.nombre as NOMBRE, el.descripcion_elab as ESTADO,al.cantida' +
        'd as cantidad,'
      
        '        un.nombre as unidad, al.fecha_vencimiento as vencimiento' +
        ' '
      
        '        from almacenamiento al, articulo ar, estado_elaboracion ' +
        'el, conversion_unid cu, unidad un where '
      
        '        ar.id_articulo=al.id_articulo and el.id_elaboracion=al.t' +
        'ipo_elaboracion and cu.id_articulo=al.id_articulo and  un.id_uni' +
        'dad=cu.id_unid_inventario '
      '        order by al.folio_produccion asc ')
    Left = 240
    Top = 128
    object qSS_Query1folio: TIntegerField
      FieldName = 'folio'
      Origin = 'folio'
    end
    object qSS_Query1ID_ARTICULO: TIntegerField
      FieldName = 'ID_ARTICULO'
      Origin = 'ID_ARTICULO'
      Required = True
    end
    object qSS_Query1NOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Origin = 'NOMBRE'
      Size = 200
    end
    object qSS_Query1ESTADO: TWideStringField
      FieldName = 'ESTADO'
      Origin = 'ESTADO'
      Size = 200
    end
    object qSS_Query1cantidad: TSingleField
      FieldName = 'cantidad'
      Origin = 'cantidad'
      Required = True
    end
    object qSS_Query1unidad: TWideStringField
      FieldName = 'unidad'
      Origin = 'unidad'
      Size = 15
    end
    object qSS_Query1vencimiento: TDateField
      FieldName = 'vencimiento'
      Origin = 'vencimiento'
    end
  end
end
