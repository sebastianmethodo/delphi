object frmCierreCiego: TfrmCierreCiego
  Left = 167
  Top = 112
  BorderStyle = bsNone
  Caption = 'Ingrese los montos'
  ClientHeight = 503
  ClientWidth = 502
  Color = clSilver
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  OnActivate = FormActivate
  TextHeight = 13
  object Label1: TLabel
    Left = 8
    Top = 8
    Width = 111
    Height = 13
    Caption = 'Ingrese los montos:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Txt_TipoCierre: TEdit
    Left = 192
    Top = 8
    Width = 121
    Height = 21
    TabOrder = 0
    Visible = False
  end
  object cxgrilla_respuestas: TcxGrid
    Left = 8
    Top = 35
    Width = 473
    Height = 399
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    object cxGridDBTableView2: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = ds_memCierreCiego
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnAddValueItems = False
      Filtering.ColumnFilteredItemsListShowFilteredItemsOnly = False
      Filtering.ColumnMRUItemsList = False
      OptionsCustomize.ColumnFiltering = False
      OptionsCustomize.ColumnGrouping = False
      OptionsCustomize.ColumnMoving = False
      OptionsCustomize.ColumnSorting = False
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsView.GroupByBox = False
      object cxGridDBTableView2id: TcxGridDBColumn
        Caption = 'C'#243'digo'
        DataBinding.FieldName = 'id'
        Options.Editing = False
        Width = 70
      end
      object cxGridDBTableView2nombre: TcxGridDBColumn
        Caption = 'Nombre'
        DataBinding.FieldName = 'nombre'
        Options.Editing = False
        Width = 284
      end
      object cxGridDBTableView2monto: TcxGridDBColumn
        Caption = 'Monto'
        DataBinding.FieldName = 'monto'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Width = 100
      end
      object cxGridDBTableView2monto_sistema: TcxGridDBColumn
        DataBinding.FieldName = 'monto_sistema'
        Visible = False
        Options.Editing = False
      end
    end
    object cxGridLevel2: TcxGridLevel
      GridView = cxGridDBTableView2
    end
  end
  object bt_cancela: TcxButton
    Left = 231
    Top = 440
    Width = 50
    Height = 50
    OptionsImage.Glyph.SourceDPI = 96
    OptionsImage.Glyph.SourceHeight = 50
    OptionsImage.Glyph.SourceWidth = 50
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
      63653D227072657365727665223E2E57686974657B66696C6C3A234646464646
      463B7D262331333B262331303B2623393B2E5265647B66696C6C3A2344313143
      31433B7D3C2F7374796C653E0D0A3C672069643D224C617965725F32223E0D0A
      09093C7061746820636C6173733D225265642220643D224D31362C3263372E37
      2C302C31342C362E332C31342C313463302C372E372D362E332C31342D31342C
      313453322C32332E372C322C313643322C382E332C382E332C322C31362C327A
      222F3E0D0A09093C7061746820636C6173733D2257686974652220643D224D32
      342C32326C2D322C326C2D362D366C2D362C366C2D322D326C362D366C2D362D
      366C322D326C362C366C362D366C322C326C2D362C364C32342C32327A222F3E
      0D0A093C2F673E0D0A3C2F7376673E0D0A}
    TabOrder = 2
    OnClick = bt_cancelaClick
  end
  object bt_graba: TcxButton
    Left = 166
    Top = 440
    Width = 50
    Height = 50
    OptionsImage.Glyph.SourceDPI = 96
    OptionsImage.Glyph.SourceHeight = 50
    OptionsImage.Glyph.SourceWidth = 50
    OptionsImage.Glyph.Data = {
      3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554
      462D38223F3E0D0A3C7376672076657273696F6E3D22312E31222069643D2253
      6176652220786D6C6E733D22687474703A2F2F7777772E77332E6F72672F3230
      30302F7376672220786D6C6E733A786C696E6B3D22687474703A2F2F7777772E
      77332E6F72672F313939392F786C696E6B2220783D223070782220793D223070
      78222076696577426F783D2230203020333220333222207374796C653D22656E
      61626C652D6261636B67726F756E643A6E6577203020302033322033323B2220
      786D6C3A73706163653D227072657365727665223E262331333B262331303B3C
      7374796C6520747970653D22746578742F637373223E2E426C61636B7B66696C
      6C3A233732373237323B7D3C2F7374796C653E0D0A3C7061746820636C617373
      3D22426C61636B2220643D224D32372C34682D3376313048385634483543342E
      342C342C342C342E342C342C3576323263302C302E362C302E342C312C312C31
      68323263302E362C302C312D302E342C312D3156354332382C342E342C32372E
      362C342C32372C347A204D32342C32344838762D3620202623393B6831365632
      347A204D31302C34763868313056344831307A204D31342C3130682D32563668
      325631307A222F3E0D0A3C2F7376673E0D0A}
    TabOrder = 3
    OnClick = bt_grabaClick
  end
  object ds_memCierreCiego: TDataSource
    DataSet = mem_CierreCiego
    Left = 502
    Top = 260
  end
  object qCierreCiego: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select '#39'1000'#39' ID, '#39'Efectivo'#39' NOMBRE, '#39#39' Monto, '#39'10000'#39' MontoSist' +
        'ema from fpago_mesa where id_tipopago>=1000 and id_tipopago<=199' +
        '9 '
      'union all '
      
        'select id_tipopago ID, nombre NOMBRE,'#39#39' Monto,'#39#39' MontoSistema fr' +
        'om tipo_pago where id_tipopago >= 2000 and id_tipopago <= 5999 '
      
        'and id_tipopago in (select distinct(id_tipopago) from fpago_mesa' +
        ') order by id;')
    Left = 504
    Top = 160
  end
  object mem_CierreCiego: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 536
    Top = 256
    object mem_CierreCiegoid: TIntegerField
      FieldName = 'id'
    end
    object mem_CierreCiegonombre: TStringField
      FieldName = 'nombre'
      Size = 200
    end
    object mem_CierreCiegomonto: TFloatField
      FieldName = 'monto'
    end
    object mem_CierreCiegomonto_sistema: TFloatField
      FieldName = 'monto_sistema'
    end
  end
end
