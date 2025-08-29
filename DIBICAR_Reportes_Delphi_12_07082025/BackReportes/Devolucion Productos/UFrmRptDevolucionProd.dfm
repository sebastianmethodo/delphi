object FrmFiltroDevolucionProd: TFrmFiltroDevolucionProd
  Left = 348
  Top = 139
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Filtro Reporte Devoluci'#243'n de Productos'
  ClientHeight = 336
  ClientWidth = 415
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
    object chk_operador: TCheckBox
      Left = 8
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Operador'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_operadorClick
    end
    object cbx_operador: TDBLookupComboBox
      Left = 176
      Top = 32
      Width = 210
      Height = 21
      Enabled = False
      KeyField = 'id_operador'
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
    object cbx_producto: TDBLookupComboBox
      Left = 184
      Top = 32
      Width = 210
      Height = 21
      Enabled = False
      KeyField = 'id_producto'
      ListField = 'descripcion'
      ListSource = DataSource2
      TabOrder = 0
    end
    object chk_producto: TCheckBox
      Left = 8
      Top = 8
      Width = 129
      Height = 17
      Caption = 'Producto'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = chk_productoClick
    end
  end
  object GroupBox1: TGroupBox
    Left = 3
    Top = 227
    Width = 401
    Height = 57
    Caption = 'Origen de los Datos'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
    object rdb_enlinea: TRadioButton
      Left = 248
      Top = 24
      Width = 113
      Height = 17
      Caption = 'En L'#237'nea'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = rdb_enlineaClick
    end
    object rdb_historico: TRadioButton
      Left = 56
      Top = 24
      Width = 113
      Height = 17
      Caption = 'Hist'#243'ricos'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      TabStop = True
      OnClick = rdb_historicoClick
    end
  end
  object Button1: TButton
    Left = 56
    Top = 293
    Width = 89
    Height = 33
    Caption = 'Procesar'
    TabOrder = 4
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 256
    Top = 293
    Width = 89
    Height = 33
    Caption = 'Salir'
    TabOrder = 5
    OnClick = Button2Click
  end
  object DataSource1: TDataSource
    DataSet = Q1
    Left = 411
    Top = 84
  end
  object DataSource2: TDataSource
    DataSet = Q2
    Left = 419
    Top = 156
  end
  object Q1: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_operador, nombre from operador'
      'order by nombre')
    Left = 463
    Top = 88
  end
  object Q2: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select id_producto, descripcion from producto order by descripci' +
        'on')
    Left = 471
    Top = 152
  end
end
