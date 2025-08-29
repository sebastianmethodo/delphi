object FrmBodegaPerimetral: TFrmBodegaPerimetral
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Bodega Perimetral'
  ClientHeight = 686
  ClientWidth = 1056
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poMainFormCenter
  OnCreate = FormCreate
  TextHeight = 15
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1056
    Height = 55
    Align = alTop
    TabOrder = 0
    object btnobtenerdatos: TcxButton
      Left = 1
      Top = 1
      Width = 130
      Height = 53
      Align = alLeft
      Caption = 'Obtener Datos'
      LookAndFeel.NativeStyle = False
      LookAndFeel.SkinName = 'WXICompact'
      OptionsImage.ImageIndex = 68
      TabOrder = 0
      ExplicitHeight = 62
    end
    object btnimprimir: TcxButton
      Left = 131
      Top = 1
      Width = 112
      Height = 53
      Hint = 'Imprimir'
      Align = alLeft
      Caption = 'Imprimir'
      LookAndFeel.NativeStyle = False
      LookAndFeel.SkinName = 'Office2019Colorful'
      OptionsImage.Glyph.SourceDPI = 96
      OptionsImage.Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
        462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2251
        7569636B5F5072696E742220786D6C6E733D22687474703A2F2F7777772E7733
        2E6F72672F323030302F7376672220786D6C6E733A786C696E6B3D2268747470
        3A2F2F7777772E77332E6F72672F313939392F786C696E6B2220783D22307078
        2220793D22307078222076696577426F783D2230203020333220333222207374
        796C653D22656E61626C652D6261636B67726F756E643A6E6577203020302033
        322033323B2220786D6C3A73706163653D227072657365727665223E26233133
        3B262331303B3C7374796C6520747970653D22746578742F637373223E2E426C
        61636B7B66696C6C3A233732373237323B7D3C2F7374796C653E0D0A3C706174
        6820636C6173733D22426C61636B2220643D224D31302C326831327638683256
        304838763130683256327A204D32382C38682D32763363302C302E362D302E34
        2C312D312C314837632D302E362C302D312D302E342D312D3156384834632D31
        2E312C302D322C302E392D322C3276313220202623393B63302C312E312C302E
        392C322C322C3268347636683136762D36683463312E312C302C322D302E392C
        322D325631304333302C382E392C32392E312C382C32382C387A204D32322C32
        3276327634483130762D34762D32762D346831325632327A204D32302C323468
        2D38763268385632347A204D32302C3230682D38763220202623393B68385632
        307A222F3E0D0A3C2F7376673E0D0A}
      OptionsImage.ImageIndex = 19
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = btnimprimirClick
      ExplicitLeft = 880
      ExplicitHeight = 39
    end
    object btnexportxls: TcxButton
      Left = 243
      Top = 1
      Width = 144
      Height = 53
      Hint = 'Exportar a Excel'
      Align = alLeft
      Caption = 'Exportar a Excel'
      LookAndFeel.NativeStyle = False
      LookAndFeel.SkinName = 'WXICompact'
      OptionsImage.Glyph.SourceDPI = 96
      OptionsImage.Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
        462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
        617965725F312220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
        2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
        77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
        22307078222076696577426F783D2230203020333220333222207374796C653D
        22656E61626C652D6261636B67726F756E643A6E657720302030203332203332
        3B2220786D6C3A73706163653D227072657365727665223E262331333B262331
        303B3C7374796C6520747970653D22746578742F6373732220786D6C3A737061
        63653D227072657365727665223E2E59656C6C6F777B66696C6C3A2346464231
        31353B7D262331333B262331303B2623393B2E5265647B66696C6C3A23443131
        4331433B7D262331333B262331303B2623393B2E426C61636B7B66696C6C3A23
        3732373237323B7D262331333B262331303B2623393B2E426C75657B66696C6C
        3A233131373744373B7D262331333B262331303B2623393B2E57686974657B66
        696C6C3A234646464646463B7D262331333B262331303B2623393B2E47726565
        6E7B66696C6C3A233033394332333B7D262331333B262331303B2623393B2E73
        74307B6F7061636974793A302E37353B7D262331333B262331303B2623393B2E
        7374317B6F7061636974793A302E353B7D262331333B262331303B2623393B2E
        7374327B6F7061636974793A302E32353B7D262331333B262331303B2623393B
        2E7374337B66696C6C3A234646423131353B7D3C2F7374796C653E0D0A3C672F
        3E0D0A3C672069643D22456469745175657279223E0D0A09093C6720636C6173
        733D22737431223E0D0A0909093C7061746820636C6173733D22426C61636B22
        20643D224D302C32346838762D3648305632347A204D32302C3868385632682D
        3856387A204D31382C32312E32563138682D38763668352E324C31382C32312E
        327A204D32302C3130683876312E324C32332E322C31364832305631307A222F
        3E0D0A09093C2F673E0D0A09093C7061746820636C6173733D22426C75652220
        643D224D32392C32316C2D382C386C2D342D346C382D384C32392C32317A204D
        33302C32306C312E372D312E3763302E342D302E342C302E342D312C302D312E
        334C32392C31342E33632D302E342D302E342D312D302E342D312E332C304C32
        362C31364C33302C32307A20202623393B2623393B204D31362C323676346834
        4C31362C32367A222F3E0D0A09093C7061746820636C6173733D22477265656E
        2220643D224D382C31304830763668385631307A204D382C3248307636683856
        327A204D31382C32682D387636683856327A204D31382C3130682D3876366838
        5631307A222F3E0D0A093C2F673E0D0A3C2F7376673E0D0A}
      OptionsImage.ImageIndex = 108
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = btnexportxlsClick
      ExplicitLeft = 736
      ExplicitHeight = 39
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 55
    Width = 1056
    Height = 631
    Align = alClient
    TabOrder = 1
    ExplicitTop = 80
    ExplicitHeight = 606
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 55
    Width = 1056
    Height = 631
    Align = alClient
    TabOrder = 2
    LockedStateImageOptions.Effect = lsieLight
    LockedStateImageOptions.ShowText = True
    LockedStateImageOptions.Text = 'Por Favor Espere....'
    LookAndFeel.NativeStyle = False
    LookAndFeel.SkinName = 'WXICompact'
    ExplicitLeft = 1
    ExplicitTop = 1
    ExplicitWidth = 997
    ExplicitHeight = 543
    object cxGrid1DBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      Navigator.Buttons.Insert.Visible = False
      Navigator.Buttons.Delete.Visible = False
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = False
      Navigator.Buttons.SaveBookmark.Visible = False
      Navigator.Buttons.GotoBookmark.Visible = False
      Navigator.Buttons.Filter.Visible = False
      Navigator.InfoPanel.Visible = True
      Navigator.Visible = True
      FilterBox.Visible = fvNever
      FindPanel.DisplayMode = fpdmAlways
      FindPanel.InfoText = 'Texto a Buscar...'
      FindPanel.Layout = fplCompact
      FindPanel.Position = fppBottom
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = DataSource1
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnPopupMode = fpmClassic
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.IncSearch = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsSelection.MultiSelect = True
      OptionsSelection.CheckBoxVisibility = [cbvDataRow, cbvGroupRow, cbvColumnHeader]
      OptionsSelection.MultiSelectMode = msmPersistent
      OptionsSelection.ShowCheckBoxesDynamically = True
      object cxGrid1DBTableView1ID_BODEGA: TcxGridDBColumn
        DataBinding.FieldName = 'ID_BODEGA'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        Width = 114
      end
      object cxGrid1DBTableView1nombrebodega: TcxGridDBColumn
        Caption = 'NOMBRE BODEGA'
        DataBinding.FieldName = 'nombrebodega'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
      end
      object cxGrid1DBTableView1ID_ARTICULO: TcxGridDBColumn
        DataBinding.FieldName = 'ID_ARTICULO'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        Width = 104
      end
      object cxGrid1DBTableView1nombrearticulo: TcxGridDBColumn
        Caption = 'NOMBRE ARTICULO'
        DataBinding.FieldName = 'nombrearticulo'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
      end
      object cxGrid1DBTableView1cantidad: TcxGridDBColumn
        DataBinding.FieldName = 'cantidad'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
      end
      object cxGrid1DBTableView1UNID: TcxGridDBColumn
        DataBinding.FieldName = 'UNID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
      end
      object cxGrid1DBTableView1NOMBRE: TcxGridDBColumn
        DataBinding.FieldName = 'NOMBRE'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
      end
      object cxGrid1DBTableView1SECUENCIA: TcxGridDBColumn
        DataBinding.FieldName = 'SECUENCIA'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
      end
      object cxGrid1DBTableView1ID_SUBRECETA: TcxGridDBColumn
        DataBinding.FieldName = 'ID_SUBRECETA'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
      end
      object cxGrid1DBTableView1stockini: TcxGridDBColumn
        DataBinding.FieldName = 'stockini'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
      end
      object cxGrid1DBTableView1costoini: TcxGridDBColumn
        DataBinding.FieldName = 'costoini'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
      end
      object cxGrid1DBTableView1SUBIDA_CLOUD: TcxGridDBColumn
        DataBinding.FieldName = 'SUBIDA_CLOUD'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
      end
      object cxGrid1DBTableView1SMIN: TcxGridDBColumn
        DataBinding.FieldName = 'SMIN'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '0.00'
      end
      object cxGrid1DBTableView1SMAX: TcxGridDBColumn
        DataBinding.FieldName = 'SMAX'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '0.00'
      end
      object cxGrid1DBTableView1SQUIEBRE: TcxGridDBColumn
        DataBinding.FieldName = 'SQUIEBRE'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
      end
      object cxGrid1DBTableView1CENTRALIZADO: TcxGridDBColumn
        DataBinding.FieldName = 'CENTRALIZADO'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
      end
      object cxGrid1DBTableView1ID_COMISION: TcxGridDBColumn
        DataBinding.FieldName = 'ID_COMISION'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = cxGrid1DBTableView1
    end
  end
  object QryBodegaPeri: TFDQuery
    Connection = ModuloBD.FD_SqlServer
    SQL.Strings = (
      'select * from stock_bodega')
    Left = 136
    Top = 121
    object QryBodegaPeriID_BODEGA: TIntegerField
      FieldName = 'ID_BODEGA'
      Origin = 'ID_BODEGA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QryBodegaPerinombrebodega: TStringField
      FieldKind = fkLookup
      FieldName = 'nombrebodega'
      LookupDataSet = qrybodega
      LookupKeyFields = 'ID_BODEGA'
      LookupResultField = 'NOMBRE'
      KeyFields = 'ID_BODEGA'
      Size = 50
      Lookup = True
    end
    object QryBodegaPeriID_ARTICULO: TIntegerField
      FieldName = 'ID_ARTICULO'
      Origin = 'ID_ARTICULO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object QryBodegaPericantidad: TBCDField
      FieldName = 'cantidad'
      Origin = 'cantidad'
      Precision = 12
      Size = 2
    end
    object QryBodegaPeriUNID: TWideStringField
      FieldName = 'UNID'
      Origin = 'UNID'
    end
    object QryBodegaPeriNOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Origin = 'NOMBRE'
      Size = 40
    end
    object QryBodegaPeriSECUENCIA: TIntegerField
      FieldName = 'SECUENCIA'
      Origin = 'SECUENCIA'
    end
    object QryBodegaPeriID_SUBRECETA: TIntegerField
      FieldName = 'ID_SUBRECETA'
      Origin = 'ID_SUBRECETA'
    end
    object QryBodegaPeristockini: TBCDField
      FieldName = 'stockini'
      Origin = 'stockini'
      Precision = 12
      Size = 2
    end
    object QryBodegaPericostoini: TBCDField
      FieldName = 'costoini'
      Origin = 'costoini'
      Precision = 12
      Size = 2
    end
    object QryBodegaPeriSUBIDA_CLOUD: TIntegerField
      FieldName = 'SUBIDA_CLOUD'
      Origin = 'SUBIDA_CLOUD'
    end
    object QryBodegaPeriSMIN: TBCDField
      FieldName = 'SMIN'
      Origin = 'SMIN'
      Required = True
      Precision = 12
      Size = 2
    end
    object QryBodegaPeriSMAX: TBCDField
      FieldName = 'SMAX'
      Origin = 'SMAX'
      Required = True
      Precision = 12
      Size = 2
    end
    object QryBodegaPeriSQUIEBRE: TBCDField
      FieldName = 'SQUIEBRE'
      Origin = 'SQUIEBRE'
      Required = True
      Precision = 12
      Size = 2
    end
    object QryBodegaPeriCENTRALIZADO: TIntegerField
      FieldName = 'CENTRALIZADO'
      Origin = 'CENTRALIZADO'
    end
    object QryBodegaPeriID_COMISION: TStringField
      FieldName = 'ID_COMISION'
      Origin = 'ID_COMISION'
      Size = 100
    end
    object QryBodegaPerinombrearticulo: TStringField
      FieldKind = fkLookup
      FieldName = 'nombrearticulo'
      LookupDataSet = QryArticulos
      LookupKeyFields = 'ID_ARTICULO'
      LookupResultField = 'NOMBRE'
      KeyFields = 'ID_ARTICULO'
      Size = 80
      Lookup = True
    end
  end
  object DataSource1: TDataSource
    DataSet = QryBodegaPeri
    Left = 240
    Top = 113
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    ExplorerStubLink = dxComponentPrinter1Link1
    PrintTitle = 'LISTADO DE PROVEEDORES'
    Version = 0
    Left = 247
    Top = 181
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
      ReportDocument.CreationDate = 45649.407352581020000000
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
  object ArchivoSeleccion: TdxSaveFileDialog
    Left = 360
    Top = 157
  end
  object qrybodega: TFDQuery
    Connection = ModuloBD.FD_SqlServer
    SQL.Strings = (
      'select * from bodega')
    Left = 112
    Top = 249
    object qrybodegaID_BODEGA: TIntegerField
      FieldName = 'ID_BODEGA'
      Origin = 'ID_BODEGA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qrybodegaNOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Origin = 'NOMBRE'
      Size = 60
    end
    object qrybodegaDESCRIPCION: TWideStringField
      FieldName = 'DESCRIPCION'
      Origin = 'DESCRIPCION'
      Size = 60
    end
    object qrybodegaEXTERNA: TIntegerField
      FieldName = 'EXTERNA'
      Origin = 'EXTERNA'
    end
    object qrybodegaID_CLIENTE: TIntegerField
      FieldName = 'ID_CLIENTE'
      Origin = 'ID_CLIENTE'
    end
    object qrybodegaID_LOCAL: TIntegerField
      FieldName = 'ID_LOCAL'
      Origin = 'ID_LOCAL'
    end
    object qrybodegaMERMA: TIntegerField
      FieldName = 'MERMA'
      Origin = 'MERMA'
    end
    object qrybodegaBODEGA_SOFTLAND: TWideStringField
      FieldName = 'BODEGA_SOFTLAND'
      Origin = 'BODEGA_SOFTLAND'
      Size = 60
    end
    object qrybodegaFBH_ID: TIntegerField
      FieldName = 'FBH_ID'
      Origin = 'FBH_ID'
    end
    object qrybodegaSUBIDA_CLOUD: TIntegerField
      FieldName = 'SUBIDA_CLOUD'
      Origin = 'SUBIDA_CLOUD'
    end
    object qrybodegaELIMINADO: TIntegerField
      FieldName = 'ELIMINADO'
      Origin = 'ELIMINADO'
    end
    object qrybodegaCENTRALIZADO: TIntegerField
      FieldName = 'CENTRALIZADO'
      Origin = 'CENTRALIZADO'
    end
    object qrybodegaID_COMISION: TStringField
      FieldName = 'ID_COMISION'
      Origin = 'ID_COMISION'
      Size = 100
    end
  end
  object QryArticulos: TFDQuery
    Connection = ModuloBD.FD_SqlServer
    SQL.Strings = (
      'select * from articulo')
    Left = 192
    Top = 241
    object QryArticulosID_ARTICULO: TFDAutoIncField
      FieldName = 'ID_ARTICULO'
      Origin = 'ID_ARTICULO'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object QryArticulosNOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Origin = 'NOMBRE'
      Size = 200
    end
    object QryArticulosprecio: TBCDField
      FieldName = 'precio'
      Origin = 'precio'
      Precision = 12
      Size = 2
    end
    object QryArticulosSINICIAL: TSingleField
      FieldName = 'SINICIAL'
      Origin = 'SINICIAL'
    end
    object QryArticulosSMIN: TSingleField
      FieldName = 'SMIN'
      Origin = 'SMIN'
    end
    object QryArticulosSMAX: TSingleField
      FieldName = 'SMAX'
      Origin = 'SMAX'
    end
    object QryArticulosID_BODEGA: TIntegerField
      FieldName = 'ID_BODEGA'
      Origin = 'ID_BODEGA'
    end
    object QryArticulosID_GRUPO: TIntegerField
      FieldName = 'ID_GRUPO'
      Origin = 'ID_GRUPO'
    end
    object QryArticulosDESCRIPCION: TWideStringField
      FieldName = 'DESCRIPCION'
      Origin = 'DESCRIPCION'
      Size = 200
    end
    object QryArticulosSFINAL: TSingleField
      FieldName = 'SFINAL'
      Origin = 'SFINAL'
    end
    object QryArticulosPERIODO: TIntegerField
      FieldName = 'PERIODO'
      Origin = 'PERIODO'
    end
    object QryArticulosMARCA: TIntegerField
      FieldName = 'MARCA'
      Origin = 'MARCA'
    end
    object QryArticulosIMPUESTO1: TSingleField
      FieldName = 'IMPUESTO1'
      Origin = 'IMPUESTO1'
    end
    object QryArticulosIMPUESTO2: TSingleField
      FieldName = 'IMPUESTO2'
      Origin = 'IMPUESTO2'
    end
    object QryArticulosactivo: TIntegerField
      FieldName = 'activo'
      Origin = 'activo'
    end
    object QryArticulosULTPRECIO: TSingleField
      FieldName = 'ULTPRECIO'
      Origin = 'ULTPRECIO'
    end
    object QryArticulosID_RECETA: TIntegerField
      FieldName = 'ID_RECETA'
      Origin = 'ID_RECETA'
    end
    object QryArticuloscostoini: TBCDField
      FieldName = 'costoini'
      Origin = 'costoini'
      Precision = 12
      Size = 2
    end
    object QryArticuloscostoini_anterior: TBCDField
      FieldName = 'costoini_anterior'
      Origin = 'costoini_anterior'
      Precision = 12
      Size = 2
    end
    object QryArticulosid_artpadre: TIntegerField
      FieldName = 'id_artpadre'
      Origin = 'id_artpadre'
    end
    object QryArticulosCODIGO_BARRA_UCOMPRA: TWideStringField
      FieldName = 'CODIGO_BARRA_UCOMPRA'
      Origin = 'CODIGO_BARRA_UCOMPRA'
      Size = 50
    end
    object QryArticulosCODIGO_BARRA_UINVENTARIO: TWideStringField
      FieldName = 'CODIGO_BARRA_UINVENTARIO'
      Origin = 'CODIGO_BARRA_UINVENTARIO'
      Size = 50
    end
    object QryArticulosDIAS_REFRIGERADO: TIntegerField
      FieldName = 'DIAS_REFRIGERADO'
      Origin = 'DIAS_REFRIGERADO'
    end
    object QryArticulosDIAS_DESCONGELACION: TIntegerField
      FieldName = 'DIAS_DESCONGELACION'
      Origin = 'DIAS_DESCONGELACION'
    end
    object QryArticulosDIAS_CONGELACION: TIntegerField
      FieldName = 'DIAS_CONGELACION'
      Origin = 'DIAS_CONGELACION'
    end
    object QryArticulosDIAS_SECO: TIntegerField
      FieldName = 'DIAS_SECO'
      Origin = 'DIAS_SECO'
    end
    object QryArticuloscodigo_softland: TWideStringField
      FieldName = 'codigo_softland'
      Origin = 'codigo_softland'
      Size = 50
    end
    object QryArticulosflete: TBCDField
      FieldName = 'flete'
      Origin = 'flete'
      Precision = 12
      Size = 2
    end
    object QryArticulosTRANSFORMADO: TIntegerField
      FieldName = 'TRANSFORMADO'
      Origin = 'TRANSFORMADO'
    end
    object QryArticulosreduce_imp: TIntegerField
      FieldName = 'reduce_imp'
      Origin = 'reduce_imp'
      Required = True
    end
    object QryArticulosSUBIDA_CLOUD: TIntegerField
      FieldName = 'SUBIDA_CLOUD'
      Origin = 'SUBIDA_CLOUD'
    end
    object QryArticulosELIMINADO: TIntegerField
      FieldName = 'ELIMINADO'
      Origin = 'ELIMINADO'
    end
    object QryArticulosDIAS_VENCIMIENTO: TIntegerField
      FieldName = 'DIAS_VENCIMIENTO'
      Origin = 'DIAS_VENCIMIENTO'
    end
    object QryArticulosFECHA_CREACION: TDateField
      FieldName = 'FECHA_CREACION'
      Origin = 'FECHA_CREACION'
    end
    object QryArticulosCENTRALIZADO: TIntegerField
      FieldName = 'CENTRALIZADO'
      Origin = 'CENTRALIZADO'
    end
    object QryArticulosID_COMISION: TStringField
      FieldName = 'ID_COMISION'
      Origin = 'ID_COMISION'
      Size = 100
    end
  end
end
