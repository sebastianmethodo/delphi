object FrmFiltroStockCritico: TFrmFiltroStockCritico
  Left = 437
  Top = 169
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Filtros Reporte Stock Critico'
  ClientHeight = 334
  ClientWidth = 408
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  TextHeight = 13
  object Panel1: TPanel
    Left = 2
    Top = 79
    Width = 401
    Height = 65
    BevelInner = bvLowered
    TabOrder = 1
    object Label3: TLabel
      Left = 184
      Top = 16
      Width = 201
      Height = 13
      Caption = 'Seleccione el grupo art'#237'culos de su inter'#233's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_grupo: TCheckBox
      Left = 8
      Top = 8
      Width = 137
      Height = 17
      Caption = 'Grupo Art'#237'culos'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_grupoClick
    end
    object cbx_grupo: TDBLookupComboBox
      Left = 160
      Top = 32
      Width = 225
      Height = 21
      Enabled = False
      KeyField = 'id_grupo'
      ListField = 'nombre'
      ListSource = DGrupo
      TabOrder = 1
    end
  end
  object Panel2: TPanel
    Left = 3
    Top = 7
    Width = 401
    Height = 65
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 216
      Top = 16
      Width = 167
      Height = 13
      Caption = 'Seleccione el Art'#237'culo de su inter'#233's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_articulo: TCheckBox
      Left = 8
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Art'#237'culo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_articuloClick
    end
    object cbx_articulo: TDBLookupComboBox
      Left = 160
      Top = 32
      Width = 225
      Height = 21
      Enabled = False
      KeyField = 'id_articulo'
      ListField = 'nombre'
      ListSource = Darticulo
      TabOrder = 1
    end
  end
  object Button1: TButton
    Left = 19
    Top = 291
    Width = 75
    Height = 28
    Caption = '&Procesar'
    TabOrder = 3
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 166
    Top = 291
    Width = 75
    Height = 28
    Caption = '&Salir'
    TabOrder = 4
    OnClick = Button2Click
  end
  object Hola: TButton
    Left = 305
    Top = 291
    Width = 75
    Height = 28
    Caption = 'Ayuda'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 5
    OnClick = HolaClick
  end
  object Panel3: TPanel
    Left = 2
    Top = 151
    Width = 401
    Height = 65
    BevelInner = bvLowered
    TabOrder = 2
    Visible = False
    object Label2: TLabel
      Left = 208
      Top = 16
      Width = 166
      Height = 13
      Caption = 'Seleccione la bodega de su inter'#233's'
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
      Left = 160
      Top = 32
      Width = 225
      Height = 21
      Enabled = False
      KeyField = 'id_bodega'
      ListField = 'nombre'
      ListSource = DBodega
      TabOrder = 1
    end
  end
  object Panel4: TPanel
    Left = 0
    Top = 223
    Width = 401
    Height = 50
    BevelInner = bvLowered
    TabOrder = 6
    object Label4: TLabel
      Left = 32
      Top = 32
      Width = 167
      Height = 13
      Caption = 'Muestra todos los datos disponibles'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_todos: TCheckBox
      Left = 8
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Todos'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      State = cbChecked
      TabOrder = 0
      OnClick = chk_todosClick
    end
  end
  object Darticulo: TDataSource
    DataSet = Qarticulo
    Left = 394
    Top = 18
  end
  object DGrupo: TDataSource
    DataSet = QGrupo
    Left = 394
    Top = 87
  end
  object DBodega: TDataSource
    DataSet = QBodega
    Left = 394
    Top = 159
  end
  object Qarticulo: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select id_articulo,nombre from articulo where activo=1 order by ' +
        'nombre')
    Left = 448
    Top = 18
  end
  object QGrupo: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_grupo, nombre from grupo_articulos order by nombre'
      '')
    Left = 440
    Top = 90
  end
  object QBodega: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select id_bodega, nombre from bodega where merma <> 1 order by n' +
        'ombre')
    Left = 440
    Top = 162
  end
end
