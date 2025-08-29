object FrmFiltroDifInventario: TFrmFiltroDifInventario
  Left = 398
  Top = 166
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Filtro Reporte Diferencias de Inventario'
  ClientHeight = 277
  ClientWidth = 413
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
      Width = 122
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.462368981498002500
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 264
      Top = 40
      Width = 122
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.463322569397860200
      TabOrder = 1
      OnExit = hastaExit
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
  object Panel2: TPanel
    Left = 3
    Top = 84
    Width = 401
    Height = 65
    BevelInner = bvLowered
    TabOrder = 1
    object Label4: TLabel
      Left = 160
      Top = 16
      Width = 147
      Height = 13
      Caption = 'Seleccione el art'#237'culo a buscar'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object cbx_articulo: TDBLookupComboBox
      Left = 152
      Top = 32
      Width = 234
      Height = 21
      Enabled = False
      KeyField = 'id_articulo'
      ListField = 'nombre'
      ListSource = DataSource1
      TabOrder = 0
    end
    object chk_articulo: TCheckBox
      Left = 10
      Top = 10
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
  object Panel1: TPanel
    Left = 3
    Top = 156
    Width = 401
    Height = 50
    BevelInner = bvLowered
    TabOrder = 2
    object chk_diferencia: TCheckBox
      Left = 8
      Top = 17
      Width = 313
      Height = 17
      Caption = 'Mostrar s'#243'lo las transacciones con diferencia'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
  end
  object Button1: TButton
    Left = 96
    Top = 229
    Width = 97
    Height = 33
    Caption = 'Procesar'
    TabOrder = 3
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 232
    Top = 229
    Width = 97
    Height = 33
    Caption = 'Salir'
    TabOrder = 4
    OnClick = Button2Click
  end
  object DataSource1: TDataSource
    DataSet = SS_Query
    Left = 411
    Top = 100
  end
  object SS_Query: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select i.id_articulo, a.nombre from articulo_inventario i, artic' +
        'ulo a'
      'where i.id_articulo=a.id_articulo and a.activo=1'
      'order by a.nombre')
    Left = 456
    Top = 104
  end
end
