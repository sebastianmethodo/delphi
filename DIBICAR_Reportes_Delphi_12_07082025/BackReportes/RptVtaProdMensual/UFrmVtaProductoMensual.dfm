object FrmVtaProductoMensual: TFrmVtaProductoMensual
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Filtro Reporte Venta Producto Mensual'
  ClientHeight = 396
  ClientWidth = 803
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object Panel3: TPanel
    Left = 1
    Top = 1
    Width = 433
    Height = 86
    BevelInner = bvLowered
    TabOrder = 0
    object Label5: TLabel
      Left = 16
      Top = 43
      Width = 138
      Height = 13
      Caption = 'Seleccione mes de su inter'#233's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label1: TLabel
      Left = 230
      Top = 21
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label2: TLabel
      Left = 232
      Top = 52
      Width = 32
      Height = 13
      Caption = 'Hasta:'
    end
    object chk_fecha: TCheckBox
      Left = 16
      Top = 20
      Width = 113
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
      TabOrder = 0
    end
    object Desde: TDateTimePicker
      Left = 270
      Top = 16
      Width = 147
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.512032060192723300
      TabOrder = 1
    end
    object hasta: TDateTimePicker
      Left = 270
      Top = 47
      Width = 147
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.512065046299540000
      TabOrder = 2
      OnExit = hastaExit
    end
  end
  object Panel1: TPanel
    Left = 5
    Top = 93
    Width = 433
    Height = 70
    BevelInner = bvLowered
    TabOrder = 1
    object Label3: TLabel
      Left = 16
      Top = 43
      Width = 159
      Height = 13
      Caption = 'Seleccione la familia de su inter'#233's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chkFamilia: TCheckBox
      Left = 16
      Top = 20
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
      OnClick = chkFamiliaClick
    end
    object cbx_familia: TDBLookupComboBox
      Left = 136
      Top = 16
      Width = 281
      Height = 21
      DropDownRows = 6
      Enabled = False
      KeyField = 'id_familia'
      ListField = 'descripcion'
      ListSource = DataSource2
      TabOrder = 1
    end
  end
  object Panel2: TPanel
    Left = 5
    Top = 161
    Width = 433
    Height = 88
    BevelInner = bvLowered
    TabOrder = 2
    object Label4: TLabel
      Left = 16
      Top = 43
      Width = 112
      Height = 26
      Caption = 'Seleccione el producto de su inter'#233's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object chkProducto: TCheckBox
      Left = 16
      Top = 20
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
      OnClick = chkProductoClick
    end
    object cbx_producto: TDBLookupComboBox
      Left = 136
      Top = 22
      Width = 281
      Height = 21
      DropDownRows = 6
      Enabled = False
      KeyField = 'id_producto'
      ListField = 'descripcion'
      ListSource = DataSource3
      TabOrder = 1
      OnClick = cbx_productoClick
    end
    object chk_selec_multiple: TCheckBox
      Left = 176
      Top = 49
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
  object Button2: TButton
    Left = 248
    Top = 335
    Width = 113
    Height = 33
    Caption = 'Cerrar'
    TabOrder = 3
    OnClick = Button2Click
  end
  object Button1: TButton
    Left = 76
    Top = 335
    Width = 113
    Height = 33
    Caption = 'Generar Excel'
    TabOrder = 4
    OnClick = Button1Click
  end
  object Memo1: TMemo
    Left = 436
    Top = 335
    Width = 297
    Height = 59
    TabOrder = 5
    Visible = False
    WantTabs = True
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 377
    Width = 803
    Height = 19
    Panels = <>
    SimplePanel = True
  end
  object Button3: TButton
    Left = 436
    Top = 400
    Width = 89
    Height = 25
    Caption = 'Imprime ABC'
    TabOrder = 7
    Visible = False
    OnClick = Button3Click
  end
  object panel_listaprod: TPanel
    Left = 436
    Top = 1
    Width = 361
    Height = 328
    BevelInner = bvLowered
    Enabled = False
    TabOrder = 8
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
      Height = 293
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
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 16
    Top = 259
  end
  object DataSource2: TDataSource
    DataSet = ADOQuery1
    Left = 360
    Top = 110
  end
  object DataSource3: TDataSource
    DataSet = ADOQuery2
    Left = 336
    Top = 251
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 57
    Top = 256
  end
  object ADOQuery1: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_familia,descripcion from familia order by descripcion')
    Left = 400
    Top = 112
  end
  object ADOQuery2: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select id_producto, descripcion from producto order by descripci' +
        'on')
    Left = 384
    Top = 248
  end
end
