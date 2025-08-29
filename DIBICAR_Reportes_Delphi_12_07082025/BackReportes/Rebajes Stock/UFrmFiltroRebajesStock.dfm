object FrmFiltroRebajesStock: TFrmFiltroRebajesStock
  Left = 292
  Top = 179
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Filtro Rebajes v/s Stock'
  ClientHeight = 285
  ClientWidth = 408
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnCreate = FormCreate
  TextHeight = 13
  object Panel3: TPanel
    Left = 3
    Top = 4
    Width = 401
    Height = 74
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 222
      Top = 15
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label2: TLabel
      Left = 222
      Top = 45
      Width = 31
      Height = 13
      Caption = 'Hasta:'
    end
    object Label5: TLabel
      Left = 10
      Top = 51
      Width = 158
      Height = 13
      Caption = 'Seleccione la fecha de inicio y fin'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object desde: TDateTimePicker
      Left = 264
      Top = 10
      Width = 121
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.462368981498002500
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 264
      Top = 40
      Width = 121
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.463322569397860200
      TabOrder = 1
    end
    object Chk_Fecha: TCheckBox
      Left = 8
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Por Fecha'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      State = cbChecked
      TabOrder = 2
    end
  end
  object Panel1: TPanel
    Left = 3
    Top = 84
    Width = 401
    Height = 65
    BevelInner = bvLowered
    TabOrder = 1
    object Label3: TLabel
      Left = 184
      Top = 16
      Width = 164
      Height = 13
      Caption = 'Seleccione el nombre del operador'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_bodega: TCheckBox
      Left = 8
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Bodega'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_bodegaClick
    end
    object cbx_bodega: TDBLookupComboBox
      Left = 176
      Top = 32
      Width = 210
      Height = 21
      Enabled = False
      KeyField = 'id_bodega'
      ListField = 'nombre'
      ListSource = DataSource1
      TabOrder = 1
    end
  end
  object Panel2: TPanel
    Left = 3
    Top = 156
    Width = 401
    Height = 65
    BevelInner = bvLowered
    TabOrder = 2
    object Label4: TLabel
      Left = 184
      Top = 16
      Width = 153
      Height = 13
      Caption = 'Seleccione el producto a buscar'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object cbx_articulo: TDBLookupComboBox
      Left = 176
      Top = 32
      Width = 210
      Height = 21
      Enabled = False
      KeyField = 'id_articulo'
      ListField = 'nombre'
      ListSource = DataSource2
      TabOrder = 0
    end
    object chk_articulo: TCheckBox
      Left = 8
      Top = 8
      Width = 129
      Height = 17
      Caption = 'Articulo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = chk_articuloClick
    end
  end
  object Button1: TButton
    Left = 64
    Top = 237
    Width = 89
    Height = 33
    Caption = 'Procesar'
    TabOrder = 3
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 225
    Top = 237
    Width = 89
    Height = 33
    Caption = 'Salir'
    TabOrder = 4
    OnClick = Button2Click
  end
  object DataSource1: TDataSource
    DataSet = SS_Query
    Left = 411
    Top = 84
  end
  object DataSource2: TDataSource
    DataSet = SS_Query2
    Left = 403
    Top = 156
  end
  object SS_Query: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_bodega, nombre from  bodega where merma <>  1'
      'order by nombre')
    Left = 472
    Top = 81
  end
  object SS_Query2: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_articulo, nombre from articulo where activo=1'
      'order by nombre')
    Left = 472
    Top = 145
  end
end
