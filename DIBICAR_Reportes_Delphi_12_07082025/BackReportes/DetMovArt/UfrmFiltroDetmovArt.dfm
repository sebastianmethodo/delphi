object FrmDetMovArt: TFrmDetMovArt
  Left = 441
  Top = 144
  BorderIcons = [biSystemMenu]
  Caption = 'Reporte Movimiento de Articulos'
  ClientHeight = 517
  ClientWidth = 411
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
    Left = 5
    Top = 8
    Width = 402
    Height = 81
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 222
      Top = 17
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label2: TLabel
      Left = 222
      Top = 48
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
      Left = 259
      Top = 12
      Width = 126
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.512032060199999300
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 259
      Top = 43
      Width = 126
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.512065046299540000
      TabOrder = 1
    end
    object cbfecha: TCheckBox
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
    end
  end
  object Panel5: TPanel
    Left = 5
    Top = 95
    Width = 402
    Height = 52
    BevelInner = bvLowered
    TabOrder = 1
    object Label7: TLabel
      Left = 208
      Top = 8
      Width = 161
      Height = 13
      Caption = 'Selecione el Bodega de su inter'#233's'
    end
    object cbbodega: TCheckBox
      Left = 16
      Top = 7
      Width = 113
      Height = 17
      Caption = 'Por Bodega'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object bodega: TDBLookupComboBox
      Left = 192
      Top = 24
      Width = 193
      Height = 21
      KeyField = 'id_bodega'
      ListField = 'nombre'
      ListSource = DSbodega
      TabOrder = 1
    end
  end
  object Panel2: TPanel
    Left = 5
    Top = 148
    Width = 401
    Height = 58
    BevelInner = bvLowered
    TabOrder = 2
    object Label3: TLabel
      Left = 208
      Top = 8
      Width = 156
      Height = 13
      Caption = 'Seleccione Art'#237'culo de su inter'#233's'
    end
    object cbarticulo: TCheckBox
      Left = 16
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Por Articulo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object articulo: TDBLookupComboBox
      Left = 192
      Top = 24
      Width = 193
      Height = 21
      KeyField = 'id_articulo'
      ListField = 'nombre'
      ListSource = DSarticulo
      TabOrder = 1
    end
  end
  object Button1: TButton
    Left = 30
    Top = 476
    Width = 76
    Height = 27
    Caption = '&Procesar'
    TabOrder = 3
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 160
    Top = 476
    Width = 76
    Height = 27
    Caption = '&Salir'
    TabOrder = 4
    OnClick = Button2Click
  end
  object Ayuda: TButton
    Left = 289
    Top = 476
    Width = 76
    Height = 27
    Caption = 'Ayuda'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 5
    OnClick = AyudaClick
  end
  object Panel1: TPanel
    Left = 5
    Top = 207
    Width = 401
    Height = 56
    BevelInner = bvLowered
    TabOrder = 6
    object Label4: TLabel
      Left = 208
      Top = 8
      Width = 117
      Height = 13
      Caption = 'Seleccione Grupo Mayor'
    end
    object chkgm: TCheckBox
      Left = 16
      Top = 8
      Width = 129
      Height = 17
      Caption = 'Por Grupo Mayor'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object cbgm: TDBLookupComboBox
      Left = 192
      Top = 24
      Width = 193
      Height = 21
      KeyField = 'id_grupomayor'
      ListField = 'nombre'
      ListSource = DSgmayor
      TabOrder = 1
    end
  end
  object Panel4: TPanel
    Left = 5
    Top = 264
    Width = 401
    Height = 58
    BevelInner = bvLowered
    TabOrder = 7
    object Label6: TLabel
      Left = 208
      Top = 8
      Width = 134
      Height = 13
      Caption = 'Seleccione Subgrupo Mayor'
    end
    object chksgm: TCheckBox
      Left = 16
      Top = 8
      Width = 145
      Height = 17
      Caption = 'Por Subgrupo Mayor'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object cbsgm: TDBLookupComboBox
      Left = 192
      Top = 24
      Width = 193
      Height = 21
      KeyField = 'id_gmayor_art'
      ListField = 'nombre'
      ListSource = DSgmayor_art
      TabOrder = 1
    end
  end
  object rball: TRadioButton
    Left = 8
    Top = 451
    Width = 81
    Height = 16
    Caption = 'Todos'
    Checked = True
    TabOrder = 8
    TabStop = True
  end
  object rbout: TRadioButton
    Left = 216
    Top = 451
    Width = 73
    Height = 16
    Caption = 'Salidas (-)'
    TabOrder = 9
  end
  object rbin: TRadioButton
    Left = 112
    Top = 451
    Width = 81
    Height = 16
    Caption = 'Entradas (+)'
    TabOrder = 10
  end
  object Panel6: TPanel
    Left = 5
    Top = 323
    Width = 401
    Height = 58
    BevelInner = bvLowered
    TabOrder = 11
    object Label8: TLabel
      Left = 208
      Top = 8
      Width = 125
      Height = 13
      Caption = 'Seleccione Centro Ingreso'
    end
    object chkcingreso: TCheckBox
      Left = 16
      Top = 8
      Width = 145
      Height = 17
      Caption = 'Por Centro Ingreso'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object cbcingreso: TDBLookupComboBox
      Left = 192
      Top = 24
      Width = 193
      Height = 21
      KeyField = 'id_centroingreso'
      ListField = 'nombre'
      ListSource = DScingreso
      TabOrder = 1
    end
  end
  object Panel7: TPanel
    Left = 5
    Top = 382
    Width = 401
    Height = 58
    BevelInner = bvLowered
    TabOrder = 12
    object Label9: TLabel
      Left = 208
      Top = 8
      Width = 156
      Height = 13
      Caption = 'Ingrese el n'#250'mero de Movimiento'
    end
    object chkid_mov: TCheckBox
      Left = 16
      Top = 8
      Width = 145
      Height = 17
      Caption = 'Por Movimiento'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object eid_mov: TEdit
      Left = 195
      Top = 24
      Width = 190
      Height = 21
      TabOrder = 1
    end
  end
  object chk_historico: TCheckBox
    Left = 314
    Top = 450
    Width = 79
    Height = 17
    Caption = 'Historico'
    TabOrder = 13
  end
  object DSbodega: TDataSource
    DataSet = Q1
    Left = 413
    Top = 103
  end
  object DSarticulo: TDataSource
    DataSet = Q2
    Left = 413
    Top = 156
  end
  object DSgmayor: TDataSource
    DataSet = Q3
    Left = 413
    Top = 223
  end
  object DSgmayor_art: TDataSource
    DataSet = Q4
    Left = 413
    Top = 280
  end
  object DScingreso: TDataSource
    DataSet = Q5
    Left = 413
    Top = 339
  end
  object Q1: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select id_bodega,nombre from bodega Where id_bodega>0 order by n' +
        'ombre')
    Left = 464
    Top = 104
  end
  object Q2: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select id_articulo,nombre from articulo where activo=1 order by ' +
        'nombre')
    Left = 464
    Top = 160
  end
  object Q3: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_grupomayor, nombre from grupomayor order by nombre')
    Left = 464
    Top = 224
  end
  object Q4: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_gmayor_art,nombre from gmayor_art order by nombre')
    Left = 464
    Top = 280
  end
  object Q5: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select id_centroingreso,nombre from centro_ingreso order by nomb' +
        're')
    Left = 464
    Top = 336
  end
end
