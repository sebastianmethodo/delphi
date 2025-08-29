object FrmFiltroRazEliminacion: TFrmFiltroRazEliminacion
  Left = 520
  Top = 201
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Reporte Razones de Eliminaci'#243'n'
  ClientHeight = 485
  ClientWidth = 372
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnActivate = FormActivate
  TextHeight = 13
  object Panel2: TPanel
    Left = 8
    Top = 83
    Width = 360
    Height = 85
    BevelInner = bvLowered
    TabOrder = 0
    object Label4: TLabel
      Left = 176
      Top = 32
      Width = 172
      Height = 13
      Caption = 'Seleccione el operador de su inter'#233's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object ChBOperador: TCheckBox
      Left = 16
      Top = 10
      Width = 97
      Height = 17
      Caption = 'Por Operador'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = ChBOperadorClick
    end
    object operador: TDBLookupComboBox
      Left = 112
      Top = 48
      Width = 241
      Height = 21
      Enabled = False
      KeyField = 'id_operador'
      ListField = 'nombre'
      ListSource = DataSource2
      TabOrder = 1
    end
  end
  object Panel4: TPanel
    Left = 8
    Top = 363
    Width = 360
    Height = 52
    BevelInner = bvLowered
    TabOrder = 1
    object Label6: TLabel
      Left = 112
      Top = 32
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
    object CheckBox4: TCheckBox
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
      OnClick = CheckBox4Click
    end
  end
  object Panel3: TPanel
    Left = 8
    Top = 2
    Width = 361
    Height = 75
    BevelInner = bvLowered
    TabOrder = 2
    object Label1: TLabel
      Left = 218
      Top = 15
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label2: TLabel
      Left = 218
      Top = 45
      Width = 31
      Height = 13
      Caption = 'Hasta:'
    end
    object Label5: TLabel
      Left = 10
      Top = 43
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
      Left = 255
      Top = 10
      Width = 97
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.512032060199999300
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 255
      Top = 40
      Width = 97
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.512065046299540000
      TabOrder = 1
    end
    object ChBFecha: TCheckBox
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
      OnClick = ChBFechaClick
    end
  end
  object Button1: TButton
    Left = 10
    Top = 440
    Width = 75
    Height = 30
    Caption = '&Procesar'
    Default = True
    TabOrder = 3
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 150
    Top = 440
    Width = 75
    Height = 30
    Cancel = True
    Caption = '&Salir'
    TabOrder = 4
    OnClick = Button2Click
  end
  object Panel1: TPanel
    Left = 7
    Top = 173
    Width = 361
    Height = 85
    BevelInner = bvLowered
    TabOrder = 5
    object Label3: TLabel
      Left = 192
      Top = 32
      Width = 156
      Height = 13
      Caption = 'Seleccione la raz'#243'n de su inter'#233's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object tipo_razon: TCheckBox
      Left = 16
      Top = 10
      Width = 169
      Height = 17
      Caption = 'Por Raz'#243'n de Eliminaci'#243'n'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = tipo_razonClick
    end
    object nombre_razones: TDBLookupComboBox
      Left = 72
      Top = 48
      Width = 281
      Height = 21
      Enabled = False
      KeyField = 'id_razon'
      ListField = 'descripcion'
      ListSource = DataSource1
      TabOrder = 1
    end
  end
  object Hola: TButton
    Left = 290
    Top = 440
    Width = 75
    Height = 30
    Caption = 'Ayuda'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 6
    OnClick = HolaClick
  end
  object Panel5: TPanel
    Left = 7
    Top = 263
    Width = 361
    Height = 85
    BevelInner = bvLowered
    TabOrder = 7
    object Label7: TLabel
      Left = 152
      Top = 32
      Width = 197
      Height = 13
      Caption = 'Seleccione el tipo de acci'#243'n de su inter'#233's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_accion: TCheckBox
      Left = 16
      Top = 10
      Width = 169
      Height = 17
      Caption = 'Por Tipo de Acci'#243'n'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_accionClick
    end
    object cbx_accion: TComboBox
      Left = 151
      Top = 48
      Width = 201
      Height = 22
      Style = csOwnerDrawFixed
      Enabled = False
      TabOrder = 1
      Items.Strings = (
        'ELIMINA'
        'ANULA')
    end
  end
  object DataSource2: TDataSource
    DataSet = operadores
    Left = 370
    Top = 99
  end
  object DataSource1: TDataSource
    DataSet = razon
    Left = 375
    Top = 194
  end
  object operadores: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select id_operador,nombre from operador where activo=1 order by ' +
        'nombre')
    Left = 432
    Top = 96
  end
  object razon: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select id_razon, descripcion from razones where tipo=1 order by ' +
        'descripcion')
    Left = 432
    Top = 192
  end
end
