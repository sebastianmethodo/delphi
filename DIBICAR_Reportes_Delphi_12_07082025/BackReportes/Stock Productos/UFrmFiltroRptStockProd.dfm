object FrmFiltroRptStockProd: TFrmFiltroRptStockProd
  Left = 508
  Top = 236
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Filtro Reporte Stock de Productos'
  ClientHeight = 239
  ClientWidth = 414
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  TextHeight = 13
  object Panel2: TPanel
    Left = 2
    Top = 2
    Width = 401
    Height = 55
    BevelInner = bvLowered
    TabOrder = 0
    object cbx_familia: TDBLookupComboBox
      Left = 136
      Top = 16
      Width = 241
      Height = 21
      DataField = 'Nombre'
      Enabled = False
      KeyField = 'id_familia'
      ListField = 'descripcion'
      ListSource = DataSource1
      TabOrder = 0
      OnClick = cbx_familiaClick
    end
    object chk_familia: TCheckBox
      Left = 8
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Por Familia'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = chk_familiaClick
    end
  end
  object Panel1: TPanel
    Left = 2
    Top = 58
    Width = 401
    Height = 55
    BevelInner = bvLowered
    TabOrder = 1
    object chk_producto: TCheckBox
      Left = 8
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Por Producto'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_productoClick
    end
    object cbx_producto: TDBLookupComboBox
      Left = 136
      Top = 16
      Width = 241
      Height = 21
      Enabled = False
      KeyField = 'id_producto'
      ListField = 'descripcion'
      ListSource = DataSource2
      TabOrder = 1
    end
  end
  object GroupBox1: TGroupBox
    Left = 1
    Top = 130
    Width = 402
    Height = 51
    Caption = 'Ordenado Por'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
    object rdb_nombre: TRadioButton
      Left = 7
      Top = 21
      Width = 113
      Height = 17
      Caption = 'Nombre'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      TabStop = True
    end
    object rdb_codigo: TRadioButton
      Left = 279
      Top = 21
      Width = 113
      Height = 17
      Caption = 'C'#243'digo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
  end
  object Button1: TButton
    Left = 74
    Top = 202
    Width = 75
    Height = 28
    Caption = '&Procesar'
    TabOrder = 3
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 238
    Top = 202
    Width = 75
    Height = 28
    Caption = '&Salir'
    TabOrder = 4
    OnClick = Button2Click
  end
  object Txt_IdFamilia: TEdit
    Left = 8
    Top = 240
    Width = 393
    Height = 21
    TabOrder = 5
    Visible = False
  end
  object DataSource1: TDataSource
    DataSet = qFamilia
    Left = 410
    Top = 18
  end
  object DataSource2: TDataSource
    DataSet = qProducto
    Left = 418
    Top = 74
  end
  object qFamilia: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_familia, descripcion from familia order by descripcion')
    Left = 472
    Top = 16
  end
  object qProducto: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select id_producto, descripcion from producto order by descripci' +
        'on')
    Left = 472
    Top = 72
  end
end
