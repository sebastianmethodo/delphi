object frmcomandas: Tfrmcomandas
  Left = 439
  Top = 258
  BiDiMode = bdLeftToRight
  Caption = 'Configuraci'#243'n Visualizador de Comandas'
  ClientHeight = 268
  ClientWidth = 705
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  ParentBiDiMode = False
  Position = poMainFormCenter
  TextHeight = 13
  object panel: TPanel
    Left = 0
    Top = 0
    Width = 705
    Height = 268
    Align = alClient
    BiDiMode = bdLeftToRight
    Ctl3D = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentBiDiMode = False
    ParentBackground = False
    ParentCtl3D = False
    ParentFont = False
    ParentShowHint = False
    ShowHint = False
    TabOrder = 0
    object Label1: TLabel
      Left = 24
      Top = 29
      Width = 47
      Height = 16
      Caption = 'Familia:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 328
      Top = 29
      Width = 57
      Height = 16
      Caption = 'Producto:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 238
      Top = 105
      Width = 75
      Height = 16
      Caption = 'Color Nuevo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 536
      Top = 317
      Width = 57
      Height = 16
      Caption = 'Cocinero:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      Visible = False
    end
    object Label5: TLabel
      Left = 24
      Top = 105
      Width = 72
      Height = 16
      Caption = 'Color Actual'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Shape1: TShape
      Left = 24
      Top = 122
      Width = 177
      Height = 39
    end
    object cbofam: TDBLookupComboBox
      Left = 24
      Top = 48
      Width = 265
      Height = 28
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      KeyField = 'id_familia'
      ListField = 'descripcion'
      ListSource = DataSource1
      ParentFont = False
      TabOrder = 0
      OnClick = cbofamClick
    end
    object cbx_producto: TDBLookupComboBox
      Left = 328
      Top = 48
      Width = 297
      Height = 28
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      KeyField = 'id_producto'
      ListField = 'descripcion'
      ListSource = DataSource5
      ParentFont = False
      TabOrder = 1
      OnClick = cbx_productoClick
    end
    object Button1: TcxButton
      Left = 208
      Top = 208
      Width = 91
      Height = 33
      Caption = 'ACEPTAR'
      TabOrder = 2
      OnClick = Button1Click
    end
    object Button2: TcxButton
      Left = 368
      Top = 208
      Width = 83
      Height = 33
      Caption = 'CANCELAR'
      TabOrder = 3
      OnClick = Button2Click
    end
    object DBLookupComboBox1: TDBLookupComboBox
      Left = 496
      Top = 336
      Width = 185
      Height = 28
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      KeyField = 'id_cocinero'
      ListField = 'nombre'
      ListSource = DataSource2
      ParentFont = False
      TabOrder = 4
      Visible = False
    end
  end
  object Panel1: TPanel
    Left = 236
    Top = 122
    Width = 177
    Height = 39
    Color = clMaroon
    TabOrder = 1
    object cb_color: TColorBox
      Left = 9
      Top = 7
      Width = 160
      Height = 22
      Style = [cbStandardColors, cbExtendedColors, cbSystemColors, cbIncludeNone, cbIncludeDefault, cbCustomColor, cbPrettyNames]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = cb_colorClick
    end
  end
  object DataSource1: TDataSource
    DataSet = qSS_Query1
    Left = 144
    Top = 8
  end
  object DataSource5: TDataSource
    DataSet = qSS_Query5
    Left = 608
    Top = 16
  end
  object DataSource2: TDataSource
    Left = 720
    Top = 344
  end
  object qSS_Query5: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_producto, descripcion from producto')
    Left = 624
    Top = 152
  end
  object qSS_Query1: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_familia, descripcion from familia')
    Left = 240
    Top = 16
  end
end
