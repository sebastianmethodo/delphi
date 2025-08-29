object FrmFiltroVtaFamiliaAll: TFrmFiltroVtaFamiliaAll
  Left = 241
  Top = 104
  Caption = 'Filtro Venta Familia Incluye Productos No Vendidos'
  ClientHeight = 580
  ClientWidth = 809
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object panel_listaprod: TPanel
    Left = 440
    Top = 1
    Width = 361
    Height = 507
    BevelInner = bvLowered
    Enabled = False
    TabOrder = 12
    object Lbl_listaprod: TLabel
      Left = 8
      Top = 9
      Width = 161
      Height = 13
      Caption = 'Lista de Productos Seleccionados'
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object stg_listaprod: TStringGrid
      Left = 8
      Top = 28
      Width = 281
      Height = 470
      ColCount = 2
      Enabled = False
      FixedCols = 0
      RowCount = 2
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
      TabOrder = 0
      ColWidths = (
        269
        64)
    end
    object btn_elimina: TBitBtn
      Left = 295
      Top = 28
      Width = 57
      Height = 25
      Caption = 'Eliminar'
      Enabled = False
      TabOrder = 1
      OnClick = btn_eliminaClick
    end
  end
  object Button1: TButton
    Left = 101
    Top = 521
    Width = 86
    Height = 33
    Caption = '&Procesar'
    TabOrder = 0
    OnClick = Button1Click
  end
  object Panel1: TPanel
    Left = 2
    Top = 76
    Width = 428
    Height = 62
    BevelInner = bvLowered
    TabOrder = 1
    object chk_familia: TCheckBox
      Left = 16
      Top = 12
      Width = 97
      Height = 17
      Caption = 'Por Familia'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_familiaClick
    end
    object familia: TDBLookupComboBox
      Left = 192
      Top = 12
      Width = 225
      Height = 21
      Enabled = False
      KeyField = 'id_familia'
      ListField = 'descripcion'
      ListSource = SourceFamilia
      TabOrder = 1
      OnClick = familiaClick
    end
    object chk_subfamilia: TCheckBox
      Left = 192
      Top = 40
      Width = 177
      Height = 17
      Caption = 'Incluir sub-familia'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      Visible = False
    end
  end
  object Panel2: TPanel
    Left = 2
    Top = 140
    Width = 428
    Height = 70
    BevelInner = bvLowered
    TabOrder = 2
    object chk_producto: TCheckBox
      Left = 16
      Top = 12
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
    object producto: TDBLookupComboBox
      Left = 168
      Top = 13
      Width = 249
      Height = 21
      Enabled = False
      KeyField = 'id_producto'
      ListField = 'descripcion'
      ListSource = SourceProducto
      TabOrder = 1
      OnClick = productoClick
    end
    object chk_selec_multiple: TCheckBox
      Left = 170
      Top = 40
      Width = 241
      Height = 17
      Caption = 'Activar selecci'#243'n multiple de productos'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = chk_selec_multipleClick
    end
  end
  object Panel3: TPanel
    Left = 2
    Top = 1
    Width = 428
    Height = 73
    BevelInner = bvLowered
    TabOrder = 3
    object Label1: TLabel
      Left = 264
      Top = 13
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label2: TLabel
      Left = 264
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
      Left = 304
      Top = 8
      Width = 113
      Height = 25
      Date = 36411.512032060190000000
      Time = 36411.512032060190000000
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 304
      Top = 39
      Width = 113
      Height = 25
      Date = 36411.512065046300000000
      Time = 36411.512065046300000000
      TabOrder = 1
    end
    object chk_fecha: TCheckBox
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
      OnClick = chk_fechaClick
    end
  end
  object Button2: TButton
    Left = 250
    Top = 521
    Width = 86
    Height = 33
    Caption = '&Salir'
    TabOrder = 4
    OnClick = Button2Click
  end
  object Panel4: TPanel
    Left = 2
    Top = 375
    Width = 428
    Height = 41
    BevelInner = bvLowered
    TabOrder = 5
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
    object chk_gral: TCheckBox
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
      OnClick = chk_gralClick
    end
  end
  object GroupBox2: TGroupBox
    Left = 2
    Top = 420
    Width = 428
    Height = 49
    Caption = 'Fuente de Datos'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 6
    object rdb_hist: TRadioButton
      Left = 72
      Top = 20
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
    object rdb_enlinea: TRadioButton
      Left = 264
      Top = 20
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
      OnClick = rdb_enlineaClick
    end
  end
  object Panel5: TPanel
    Left = 2
    Top = 264
    Width = 428
    Height = 47
    BevelInner = bvLowered
    TabOrder = 7
    object Label7: TLabel
      Left = 248
      Top = 4
      Width = 158
      Height = 13
      Caption = 'Seleccione el Turno de su interes'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_turno: TCheckBox
      Left = 16
      Top = 8
      Width = 121
      Height = 17
      Caption = 'Por Turno'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_turnoClick
    end
    object upd_turno: TUpDown
      Left = 386
      Top = 18
      Width = 16
      Height = 21
      Associate = Txt_Turno
      Enabled = False
      Min = 1
      Max = 4
      Position = 1
      TabOrder = 1
    end
    object Txt_Turno: TEdit
      Left = 361
      Top = 18
      Width = 25
      Height = 21
      Enabled = False
      ReadOnly = True
      TabOrder = 2
      Text = '1'
    end
  end
  object Panel6: TPanel
    Left = 2
    Top = 213
    Width = 428
    Height = 47
    BevelInner = bvLowered
    TabOrder = 8
    object Label8: TLabel
      Left = 216
      Top = 2
      Width = 125
      Height = 13
      Caption = 'Seleccione Centro Ingreso'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_CI: TCheckBox
      Left = 16
      Top = 11
      Width = 137
      Height = 17
      Caption = 'Por Centro Ingreso'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_CIClick
    end
    object cbx_CI: TDBLookupComboBox
      Left = 193
      Top = 16
      Width = 219
      Height = 21
      Enabled = False
      KeyField = 'id_centroingreso'
      ListField = 'nombre'
      ListSource = DataSource1
      TabOrder = 1
    end
  end
  object ProgressBar1: TProgressBar
    Left = 0
    Top = 563
    Width = 809
    Height = 17
    Align = alBottom
    TabOrder = 9
  end
  object Panel7: TPanel
    Left = 2
    Top = 315
    Width = 428
    Height = 56
    BevelInner = bvLowered
    TabOrder = 10
    object Label9: TLabel
      Left = 216
      Top = 10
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
    object chk_op: TCheckBox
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
      OnClick = chk_opClick
    end
    object cbOperador: TDBLookupComboBox
      Left = 192
      Top = 24
      Width = 217
      Height = 21
      Enabled = False
      KeyField = 'id_operador'
      ListField = 'nombre'
      ListSource = DSope
      TabOrder = 1
    end
    object ope_inactivos: TCheckBox
      Left = 40
      Top = 34
      Width = 145
      Height = 17
      Caption = 'Listar tambi'#233'n inactivos'
      TabOrder = 2
      OnClick = ope_inactivosClick
    end
  end
  object Panel9: TPanel
    Left = 2
    Top = 471
    Width = 428
    Height = 37
    BevelInner = bvLowered
    TabOrder = 11
    object chk_excel: TCheckBox
      Left = 16
      Top = 11
      Width = 121
      Height = 17
      Caption = 'Exportar a Excel'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
  end
  object QFamilia: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'SELECT id_familia, descripcion FROM familia ORDER BY descripcion')
    Left = 106
    Top = 100
  end
  object SourceFamilia: TDataSource
    DataSet = QFamilia
    Left = 138
    Top = 100
  end
  object SourceProducto: TDataSource
    DataSet = QProducto
    Left = 66
    Top = 174
  end
  object QProducto: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'SELECT id_producto, descripcion FROM producto  where descripcion' +
        ' <> " " ORDER BY descripcion')
    Left = 34
    Top = 174
  end
  object Q1: TQuery
    DatabaseName = 'bdpos'
    Left = 14
    Top = 521
  end
  object Q2: TQuery
    DatabaseName = 'bdpos'
    Left = 54
    Top = 521
  end
  object DataSource1: TDataSource
    DataSet = Q_CI
    Left = 162
    Top = 236
  end
  object Q_CI: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'select id_centroingreso, nombre from centro_ingreso order by nom' +
        'bre')
    Left = 130
    Top = 236
  end
  object DSope: TDataSource
    DataSet = Qope
    Left = 130
    Top = 330
  end
  object Qope: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'select id_operador,nombre from operador where activo=1 order by ' +
        'nombre')
    Left = 162
    Top = 330
  end
  object Excel2: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 350
    Top = 505
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 382
    Top = 505
  end
  object Q3: TQuery
    DatabaseName = 'bdpos'
    Left = 322
    Top = 504
  end
  object Query1: TQuery
    DatabaseName = 'bdpos'
    Left = 392
    Top = 452
  end
  object Q4: TQuery
    DatabaseName = 'bdpos'
    Left = 392
    Top = 126
  end
end
