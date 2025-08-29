object FrmFiltroCentroEntrega: TFrmFiltroCentroEntrega
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Filtro Venta por Centro de Entrega'
  ClientHeight = 346
  ClientWidth = 475
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnCreate = FormCreate
  TextHeight = 13
  object Panel3: TPanel
    Left = 1
    Top = 1
    Width = 464
    Height = 88
    BevelInner = bvLowered
    TabOrder = 0
    object Label5: TLabel
      Left = 16
      Top = 43
      Width = 146
      Height = 13
      Caption = 'Seleccione fecha de su inter'#233's'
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
      OnClick = chk_fechaClick
    end
    object Desde: TDateTimePicker
      Left = 270
      Top = 16
      Width = 179
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.512032060192723300
      TabOrder = 1
    end
    object hasta: TDateTimePicker
      Left = 270
      Top = 47
      Width = 179
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.512065046299540000
      TabOrder = 2
      OnExit = hastaExit
    end
  end
  object Panel1: TPanel
    Left = 1
    Top = 95
    Width = 464
    Height = 70
    BevelInner = bvLowered
    TabOrder = 1
    object Label3: TLabel
      Left = 16
      Top = 43
      Width = 214
      Height = 13
      Caption = 'Seleccione el centro de entrega de su inter'#233's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_centroentrega: TCheckBox
      Left = 16
      Top = 20
      Width = 153
      Height = 17
      Caption = 'Por Centro de Entrega'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_centroentregaClick
    end
    object cbx_centroentrega: TDBLookupComboBox
      Left = 175
      Top = 16
      Width = 274
      Height = 21
      DropDownRows = 6
      Enabled = False
      KeyField = 'id_centroentrega'
      ListField = 'descripcion'
      ListSource = dsCentroEntrega
      TabOrder = 1
    end
  end
  object Button1: TButton
    Left = 32
    Top = 281
    Width = 169
    Height = 33
    Caption = 'Generar Excel'
    TabOrder = 2
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 259
    Top = 281
    Width = 169
    Height = 33
    Caption = '&Salir'
    TabOrder = 3
    OnClick = Button2Click
  end
  object Panel4: TPanel
    Left = 1
    Top = 227
    Width = 464
    Height = 37
    BevelInner = bvLowered
    TabOrder = 4
    Visible = False
    object Label6: TLabel
      Left = 214
      Top = 12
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
    object chk_general: TCheckBox
      Left = 16
      Top = 11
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
      OnClick = chk_generalClick
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 327
    Width = 475
    Height = 19
    Panels = <>
    SimplePanel = True
    ExplicitWidth = 470
  end
  object Panel2: TPanel
    Left = 1
    Top = 171
    Width = 464
    Height = 50
    BevelInner = bvLowered
    TabOrder = 6
    object chk_orden: TCheckBox
      Left = 16
      Top = 16
      Width = 361
      Height = 17
      Caption = 'Cambiar el orden de filas a columnas (centros de entrega)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_centroentregaClick
    end
  end
  object dsCentroEntrega: TDataSource
    DataSet = ADOQuery1
    Left = 513
    Top = 133
  end
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 472
    Top = 3
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 505
  end
  object ADOQuery1: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select id_centroentrega, descripcion from centro_entrega where i' +
        'd_centroentrega>0')
    Left = 472
    Top = 136
  end
end
