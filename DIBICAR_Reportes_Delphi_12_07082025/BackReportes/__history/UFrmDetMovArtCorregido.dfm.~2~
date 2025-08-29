object FrmFiltroMovArtCorregido: TFrmFiltroMovArtCorregido
  Left = 345
  Top = 177
  Caption = 'Filtro Detalle Mov. Articulos Corregido'
  ClientHeight = 409
  ClientWidth = 414
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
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
      Top = 14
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
      Left = 262
      Top = 9
      Width = 123
      Height = 25
      Date = 36411.512032060200000000
      Time = 36411.512032060200000000
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 262
      Top = 40
      Width = 123
      Height = 25
      Date = 36411.512065046300000000
      Time = 36411.512065046300000000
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
    Top = 96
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
      Top = 8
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
      OnClick = cbbodegaClick
    end
    object bodega: TDBLookupComboBox
      Left = 192
      Top = 24
      Width = 193
      Height = 21
      Enabled = False
      KeyField = 'id_bodega'
      ListField = 'nombre'
      ListSource = DSbodega
      TabOrder = 1
    end
  end
  object Panel2: TPanel
    Left = 5
    Top = 157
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
      OnClick = cbarticuloClick
    end
    object articulo: TDBLookupComboBox
      Left = 192
      Top = 24
      Width = 193
      Height = 21
      Enabled = False
      KeyField = 'id_articulo'
      ListField = 'nombre'
      ListSource = DSarticulo
      TabOrder = 1
    end
  end
  object Button1: TButton
    Left = 34
    Top = 365
    Width = 76
    Height = 27
    Caption = '&Procesar'
    TabOrder = 3
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 164
    Top = 365
    Width = 76
    Height = 27
    Caption = '&Salir'
    TabOrder = 4
    OnClick = Button2Click
  end
  object Ayuda: TButton
    Left = 293
    Top = 365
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
    Top = 224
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
      OnClick = chkgmClick
    end
    object cbgm: TDBLookupComboBox
      Left = 192
      Top = 24
      Width = 193
      Height = 21
      Enabled = False
      KeyField = 'id_grupomayor'
      ListField = 'nombre'
      ListSource = DSgmayor
      TabOrder = 1
    end
  end
  object Panel4: TPanel
    Left = 5
    Top = 289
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
      OnClick = chksgmClick
    end
    object cbsgm: TDBLookupComboBox
      Left = 192
      Top = 24
      Width = 193
      Height = 21
      Enabled = False
      KeyField = 'id_gmayor_art'
      ListField = 'nombre'
      ListSource = DSgmayor_art
      TabOrder = 1
    end
  end
  object Qarticulo: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'select id_articulo,nombre from articulo where activo=1 order by ' +
        'nombre')
    Left = 133
    Top = 184
  end
  object DSbodega: TDataSource
    DataSet = Qbodega
    Left = 165
    Top = 104
  end
  object Qgmayor: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select id_grupomayor, nombre from grupomayor order by nombre')
    Left = 133
    Top = 248
  end
  object Qgmayor_art: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select id_gmayor_art,nombre from gmayor_art order by nombre')
    Left = 125
    Top = 312
  end
  object Qbodega: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'select id_bodega,nombre from bodega Where id_bodega>0 order by n' +
        'ombre')
    Left = 133
    Top = 104
  end
  object DSarticulo: TDataSource
    DataSet = Qarticulo
    Left = 165
    Top = 181
  end
  object DSgmayor: TDataSource
    DataSet = Qgmayor
    Left = 165
    Top = 248
  end
  object DSgmayor_art: TDataSource
    DataSet = Qgmayor_art
    Left = 157
    Top = 313
  end
end
