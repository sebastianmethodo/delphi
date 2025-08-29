object FrmFiltroVtaMenu: TFrmFiltroVtaMenu
  Left = 247
  Top = 126
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Filtro Reporte Venta Menu'
  ClientHeight = 366
  ClientWidth = 443
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnCreate = FormCreate
  TextHeight = 13
  object Button1: TButton
    Left = 72
    Top = 320
    Width = 113
    Height = 33
    Caption = 'Procesar'
    TabOrder = 0
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 280
    Top = 320
    Width = 113
    Height = 33
    Caption = 'Salir'
    TabOrder = 1
    OnClick = Button2Click
  end
  object Panel3: TPanel
    Left = 8
    Top = 7
    Width = 428
    Height = 74
    BevelInner = bvLowered
    TabOrder = 2
    object Label1: TLabel
      Left = 272
      Top = 13
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label2: TLabel
      Left = 272
      Top = 44
      Width = 31
      Height = 13
      Caption = 'Hasta:'
    end
    object Label5: TLabel
      Left = 18
      Top = 27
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
    object Desde: TDateTimePicker
      Left = 312
      Top = 8
      Width = 105
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.512032060192723300
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 312
      Top = 39
      Width = 105
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.512065046299540000
      TabOrder = 1
      OnExit = hastaExit
    end
    object chk_fechas: TCheckBox
      Left = 16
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
      OnClick = chk_fechasClick
    end
  end
  object GroupBox2: TGroupBox
    Left = 8
    Top = 221
    Width = 428
    Height = 40
    Caption = 'Fuente de Datos'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
    object rbHistoricos: TRadioButton
      Left = 72
      Top = 16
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
      TabOrder = 0
      TabStop = True
    end
    object rbOnline: TRadioButton
      Left = 264
      Top = 16
      Width = 113
      Height = 17
      Caption = 'En L'#237'nea'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = rbOnlineClick
    end
  end
  object Panel4: TPanel
    Left = 8
    Top = 267
    Width = 428
    Height = 38
    BevelInner = bvLowered
    TabOrder = 4
    object Label6: TLabel
      Left = 176
      Top = 8
      Width = 235
      Height = 13
      Caption = 'Reporte con todos los datos hist'#243'ricos disponibles'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Chk_Todos: TCheckBox
      Left = 16
      Top = 8
      Width = 121
      Height = 17
      Caption = 'Reporte General'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = Chk_TodosClick
    end
  end
  object Panel1: TPanel
    Left = 8
    Top = 87
    Width = 428
    Height = 61
    BevelInner = bvLowered
    TabOrder = 5
    object Label3: TLabel
      Left = 16
      Top = 34
      Width = 165
      Height = 13
      Caption = 'Seleccione el menu de su elecci'#243'n'
    end
    object chk_menu: TCheckBox
      Left = 16
      Top = 12
      Width = 97
      Height = 17
      Caption = 'Por Menu'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_menuClick
    end
    object cbx_menu: TDBLookupComboBox
      Left = 197
      Top = 20
      Width = 219
      Height = 21
      Enabled = False
      KeyField = 'id_menuespecial'
      ListField = 'descripcion'
      ListSource = DataSource1
      TabOrder = 1
    end
  end
  object Panel7: TPanel
    Left = 8
    Top = 154
    Width = 428
    Height = 61
    BevelInner = bvLowered
    TabOrder = 6
    object Label9: TLabel
      Left = 16
      Top = 34
      Width = 100
      Height = 13
      Caption = 'Seleccione Operador'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_operador: TCheckBox
      Left = 16
      Top = 10
      Width = 137
      Height = 17
      Caption = 'Por Operador'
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
      Left = 199
      Top = 20
      Width = 217
      Height = 21
      Enabled = False
      KeyField = 'id_operador'
      ListField = 'nombre'
      ListSource = DataSource2
      TabOrder = 1
    end
  end
  object DataSource1: TDataSource
    DataSet = qSS_VtaMenu1
    Left = 448
    Top = 94
  end
  object DataSource2: TDataSource
    DataSet = qSS_VtaMenu2
    Left = 448
    Top = 159
  end
  object qSS_VtaMenu1: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select id_menuespecial, descripcion from menu_especial order by ' +
        'descripcion')
    Left = 504
    Top = 94
  end
  object qSS_VtaMenu2: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_operador, nombre from operador')
    Left = 504
    Top = 158
  end
end
