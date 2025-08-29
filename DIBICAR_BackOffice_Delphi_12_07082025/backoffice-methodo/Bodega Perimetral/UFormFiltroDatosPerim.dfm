object FrmFiltrarDatosPerim: TFrmFiltrarDatosPerim
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Filtrar Datos'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poMainFormCenter
  OnShow = FormShow
  TextHeight = 15
  object Panel1: TPanel
    Left = 0
    Top = 379
    Width = 624
    Height = 62
    Align = alBottom
    BevelOuter = bvLowered
    TabOrder = 0
    object btnsalir: TcxButton
      Left = 495
      Top = 1
      Width = 128
      Height = 60
      Align = alRight
      Caption = 'CANCELAR'
      ModalResult = 2
      OptionsImage.Glyph.SourceDPI = 96
      OptionsImage.Glyph.Data = {
        3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
        462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D224C
        617965725F312220786D6C6E733D22687474703A2F2F7777772E77332E6F7267
        2F323030302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F77
        77772E77332E6F72672F313939392F786C696E6B2220783D223070782220793D
        22307078222076696577426F783D223020302033322033322220656E61626C65
        2D6261636B67726F756E643D226E6577203020302033322033322220786D6C3A
        73706163653D227072657365727665223E262331333B262331303B3C70617468
        20643D224D31392E312C31366C362E362D362E3663302E342D302E342C302E34
        2D312C302D312E344C32342C362E33632D302E342D302E342D312D302E342D31
        2E342C304C31362C31322E394C392E342C362E3343392C352E392C382E342C35
        2E392C382C362E334C362E332C3820202623393B632D302E342C302E342D302E
        342C312C302C312E346C362E362C362E366C2D362E362C362E36632D302E342C
        302E342D302E342C312C302C312E344C382C32352E3763302E342C302E342C31
        2C302E342C312E342C306C362E362D362E366C362E362C362E3663302E342C30
        2E342C312C302E342C312E342C3020202623393B6C312E372D312E3763302E34
        2D302E342C302E342D312C302D312E344C31392E312C31367A222F3E0D0A3C2F
        7376673E0D0A}
      OptionsImage.ImageIndex = 13
      TabOrder = 0
    end
    object BTNACEPTA: TcxButton
      Left = 1
      Top = 1
      Width = 128
      Height = 60
      Align = alLeft
      Caption = 'ACEPTAR'
      ModalResult = 1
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
        63653D227072657365727665223E2E426C61636B7B66696C6C3A233732373237
        323B7D262331333B262331303B2623393B2E59656C6C6F777B66696C6C3A2346
        46423131353B7D262331333B262331303B2623393B2E426C75657B66696C6C3A
        233131373744373B7D262331333B262331303B2623393B2E5265647B66696C6C
        3A234431314331433B7D262331333B262331303B2623393B2E57686974657B66
        696C6C3A234646464646463B7D262331333B262331303B2623393B2E47726565
        6E7B66696C6C3A233033394332333B7D262331333B262331303B2623393B2E73
        74307B66696C6C3A233732373237323B7D262331333B262331303B2623393B2E
        7374317B6F7061636974793A302E353B7D262331333B262331303B2623393B2E
        7374327B6F7061636974793A302E37353B7D3C2F7374796C653E0D0A3C672069
        643D225061796D656E7450616964223E0D0A09093C706F6C79676F6E20636C61
        73733D22477265656E2220706F696E74733D2232372C342031312C323020352C
        313420322C31372031312C32362033302C37202623393B222F3E0D0A093C2F67
        3E0D0A3C2F7376673E0D0A}
      OptionsImage.ImageIndex = 13
      TabOrder = 1
      OnClick = BTNACEPTAClick
    end
  end
  object cxDBFilterControl1: TcxDBFilterControl
    Left = 0
    Top = 0
    Width = 624
    Height = 379
    Align = alClient
    DataSet = FrmBodegaPerimetral.QryBodegaPeri
    Items = <
      item
        Caption = 'Nombre Bodega'
        FieldName = 'NomBodega'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.KeyFieldNames = 'NomBodega'
        Properties.ListColumns = <
          item
            FieldName = 'NomBodega'
          end>
        Properties.ListSource = DataSource1
      end
      item
        Caption = 'Nombre Articulo'
        FieldName = 'NomArticulo'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.KeyFieldNames = 'NomArticulo'
        Properties.ListColumns = <
          item
            FieldName = 'NomArticulo'
          end>
        Properties.ListSource = DataSource2
      end
      item
        Caption = 'Unid Inventario'
        FieldName = 'ABREV'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.KeyFieldNames = 'ABREV'
        Properties.ListColumns = <
          item
            FieldName = 'ABREV'
          end>
        Properties.ListSource = DataSource3
      end
      item
        Caption = 'Cantidad'
        FieldName = 'cantidad'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
      end
      item
        Caption = 'Stock Inicial'
        FieldName = 'stockini'
        PropertiesClassName = 'TcxCalcEditProperties'
      end
      item
        Caption = 'Stock Min'
        FieldName = 'smin'
        PropertiesClassName = 'TcxCalcEditProperties'
      end
      item
        Caption = 'Stock Max.'
        FieldName = 'smax'
        PropertiesClassName = 'TcxCalcEditProperties'
      end
      item
        Caption = 'Stock Reposicion'
        FieldName = 'squiebre'
        PropertiesClassName = 'TcxCalcEditProperties'
      end>
    TabOrder = 1
  end
  object QryBodega: TFDQuery
    Connection = ModuloBD.FD_SqlServer
    SQL.Strings = (
      'select distinct b.NOMBRE as [NomBodega]'
      
        'from stock_bodega sb, articulo a, bodega b, conversion_unid cu, ' +
        'unidad u'
      'where sb.ID_BODEGA=b.id_bodega'
      'and sb.id_articulo=a.id_articulo'
      'and sb.id_articulo=cu.ID_ARTICULO'
      'and cu.ID_UNID_INVENTARIO=u.ID_UNIDAD'
      'and a.activo=1'
      '')
    Left = 280
    Top = 145
    object QryBodegaNomBodega: TWideStringField
      FieldName = 'NomBodega'
      Origin = 'NomBodega'
      Size = 60
    end
  end
  object DataSource1: TDataSource
    DataSet = QryBodega
    Left = 200
    Top = 145
  end
  object QryArticulos: TFDQuery
    Connection = ModuloBD.FD_SqlServer
    SQL.Strings = (
      
        'select distinct a.NOMBRE as [NomArticulo] from stock_bodega sb, ' +
        'articulo a, bodega b, conversion_unid cu, unidad u'
      'where sb.ID_BODEGA=b.id_bodega'
      'and sb.id_articulo=a.id_articulo'
      'and sb.id_articulo=cu.ID_ARTICULO'
      'and cu.ID_UNID_INVENTARIO=u.ID_UNIDAD'
      'and a.activo=1'
      ''
      '')
    Left = 283
    Top = 224
    object QryArticulosNomArticulo: TWideStringField
      FieldName = 'NomArticulo'
      Origin = 'NomArticulo'
      Size = 200
    end
  end
  object DataSource2: TDataSource
    DataSet = QryArticulos
    Left = 203
    Top = 224
  end
  object DataSource3: TDataSource
    DataSet = QryUnidad
    Left = 204
    Top = 303
  end
  object QryUnidad: TFDQuery
    Connection = ModuloBD.FD_SqlServer
    SQL.Strings = (
      
        'select distinct u.ABREV  from stock_bodega sb, articulo a, bodeg' +
        'a b, conversion_unid cu, unidad u'
      'where sb.ID_BODEGA=b.id_bodega'
      'and sb.id_articulo=a.id_articulo'
      'and sb.id_articulo=cu.ID_ARTICULO'
      'and cu.ID_UNID_INVENTARIO=u.ID_UNIDAD'
      'and a.activo=1'
      '')
    Left = 284
    Top = 303
    object QryUnidadABREV: TWideStringField
      FieldName = 'ABREV'
      Origin = 'ABREV'
    end
  end
end
