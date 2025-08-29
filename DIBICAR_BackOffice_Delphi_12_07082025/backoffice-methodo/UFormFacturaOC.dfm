object FrmFacturaconOC: TFrmFacturaconOC
  Left = 264
  Top = 129
  Caption = 'Nueva Factura con Orden de Compra'
  ClientHeight = 473
  ClientWidth = 1029
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnActivate = FormActivate
  TextHeight = 13
  object Label1: TLabel
    Left = 5
    Top = 60
    Width = 120
    Height = 16
    Caption = 'Ordenes de compra'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object DBOrden: TDBGrid
    Left = 5
    Top = 84
    Width = 569
    Height = 297
    DataSource = DOrden
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnCellClick = DBOrdenCellClick
    OnDblClick = BAceptarClick
    Columns = <
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'norden'
        Title.Alignment = taCenter
        Title.Caption = 'N'#176' Orden'
        Width = 56
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'nombre'
        Title.Alignment = taCenter
        Title.Caption = 'Proveedor'
        Width = 220
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'fecha_creacion'
        Title.Alignment = taCenter
        Title.Caption = 'Fecha Compra'
        Width = 86
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'fecha_modificacion'
        Title.Alignment = taCenter
        Title.Caption = 'Fecha Modificaci'#243'n'
        Visible = False
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'estado'
        Title.Alignment = taCenter
        Title.Caption = 'Estado'
        Width = 46
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'total_orden'
        Title.Alignment = taCenter
        Title.Caption = 'Total Compra'
        Width = 80
        Visible = True
      end>
  end
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 574
    Height = 52
    TabOrder = 1
    object Label2: TLabel
      Left = 8
      Top = 20
      Width = 110
      Height = 16
      Caption = 'Ingrese N'#176' Factura'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      Visible = False
    end
    object Buscar: TLabel
      Left = 349
      Top = 20
      Width = 97
      Height = 16
      Caption = 'Buscar orden N'#176
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Factura: TEdit
      Left = 123
      Top = 17
      Width = 223
      Height = 21
      TabOrder = 0
      Visible = False
    end
    object Busca: TEdit
      Left = 452
      Top = 17
      Width = 113
      Height = 21
      TabOrder = 1
      OnChange = BuscaChange
    end
  end
  object DBGrid1: TDBGrid
    Left = 580
    Top = 84
    Width = 437
    Height = 297
    DataSource = DetOrdenData
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'norden'
        Title.Caption = 'Orden'
        Width = 45
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'id_articulo'
        Title.Caption = 'Cod.'
        Width = 50
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NOMBRE'
        Title.Caption = 'Nombre'
        Width = 169
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CANTIDAD'
        Title.Caption = 'Cantidad'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PRECIO'
        Title.Caption = 'Precio'
        Visible = True
      end>
  end
  object CheckBox1: TCheckBox
    Left = 366
    Top = 58
    Width = 164
    Height = 17
    Caption = 'Asociaci'#243'n por Art'#237'culo'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
    Visible = False
    OnClick = CheckBox1Click
  end
  object GroupBox2: TGroupBox
    Left = 8
    Top = 387
    Width = 566
    Height = 70
    Caption = 'Acciones'
    TabOrder = 4
    object BCancelar: TcxButton
      Left = 116
      Top = 19
      Width = 82
      Height = 32
      Caption = 'Salir'
      TabOrder = 0
      OnClick = BCancelarClick
    end
    object Button2: TcxButton
      Left = 235
      Top = 19
      Width = 81
      Height = 32
      Caption = 'Ayuda'
      TabOrder = 1
      OnClick = Button2Click
    end
    object BAceptar: TcxButton
      Left = 12
      Top = 19
      Width = 82
      Height = 32
      Caption = 'Aceptar'
      Default = True
      TabOrder = 2
      OnClick = BAceptarClick
    end
    object Button1: TcxButton
      Left = 400
      Top = 19
      Width = 82
      Height = 32
      Caption = '&Segmentada'
      TabOrder = 3
      Visible = False
      OnClick = Button1Click
    end
  end
  object Edit1: TEdit
    Left = 192
    Top = 58
    Width = 121
    Height = 21
    TabOrder = 5
    Text = 'Edit1'
    Visible = False
  end
  object DOrden: TDataSource
    DataSet = qSS_ConOC
    Left = 40
    Top = 200
  end
  object DetOrdenData: TDataSource
    DataSet = DetOrden
    Left = 656
    Top = 360
  end
  object qSS_ConOC: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select o.id_orden, o.norden, o.id_proveedor, '
      
        'o.fecha_creacion, o.estado, o.observacion, o.fecha_modificacion,' +
        ' '
      'o.id_operador, o.total_orden, p.nombre'
      'from orden o, proveedor p, detalle_orden dot'
      
        'where (guia = '#39'N'#39' or guia is null) and factura is null and dot.i' +
        'd_orden=o.ID_ORDEN and  dot.estado=0'
      'and o.id_proveedor=p.id_proveedor'
      
        ' group by o.ID_ORDEN,  norden, o.id_proveedor, o.fecha_creacion,' +
        ' o.estado,'
      
        'o.observacion, o.fecha_modificacion, o.id_operador, o.total_orde' +
        'n, p.nombre'
      ';')
    Left = 48
    Top = 272
    object qSS_ConOCid_orden: TIntegerField
      FieldName = 'id_orden'
    end
    object qSS_ConOCnorden: TIntegerField
      FieldName = 'norden'
    end
    object qSS_ConOCid_proveedor: TIntegerField
      FieldName = 'id_proveedor'
    end
    object qSS_ConOCfecha_creacion: TDateField
      FieldName = 'fecha_creacion'
      DisplayFormat = 'dd-mm-yyyy'
      EditMask = 'dd-mm-yyyy'
    end
    object qSS_ConOCestado: TWideStringField
      FieldName = 'estado'
      FixedChar = True
      Size = 1
    end
    object qSS_ConOCobservacion: TWideStringField
      FieldName = 'observacion'
      Size = 250
    end
    object qSS_ConOCfecha_modificacion: TDateField
      FieldName = 'fecha_modificacion'
      DisplayFormat = 'dd-mm-yyyy'
      EditMask = 'dd-mm-yyyy'
    end
    object qSS_ConOCid_operador: TIntegerField
      FieldName = 'id_operador'
    end
    object qSS_ConOCtotal_orden: TFloatField
      FieldName = 'total_orden'
      DisplayFormat = '0.00'
      EditFormat = '0.00'
    end
    object qSS_ConOCnombre: TWideStringField
      FieldName = 'nombre'
      Size = 200
    end
  end
  object DetOrden: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Filtered = True
    Parameters = <>
    SQL.Strings = (
      
        'select cast(o.norden as char) as norden,ar.id_articulo,ar.NOMBRE' +
        ',dot.CANTIDAD,dot.PRECIO'
      'from orden o,detalle_orden dot,articulo ar'
      
        'where  (guia = '#39'N'#39' or guia is null) and   factura is null and do' +
        't.id_orden=o.ID_ORDEN and dot.estado=0'
      'and ar.id_articulo=dot.id_articulo'
      '')
    Left = 608
    Top = 360
  end
end
