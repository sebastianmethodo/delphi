object FrmFiltroBoletaCompra: TFrmFiltroBoletaCompra
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Filtro Boleta Compra'
  ClientHeight = 357
  ClientWidth = 637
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
    Left = 5
    Top = 8
    Width = 402
    Height = 70
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 215
      Top = 16
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label2: TLabel
      Left = 215
      Top = 44
      Width = 32
      Height = 13
      Caption = 'Hasta:'
    end
    object Desde: TDateTimePicker
      Left = 259
      Top = 12
      Width = 128
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.512032060192723300
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 259
      Top = 40
      Width = 128
      Height = 25
      Date = 36411.000000000000000000
      Time = 0.512065046299540000
      TabOrder = 1
      OnExit = hastaExit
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
    end
  end
  object Panel5: TPanel
    Left = 5
    Top = 84
    Width = 402
    Height = 70
    BevelInner = bvLowered
    TabOrder = 1
    object Label7: TLabel
      Left = 200
      Top = 16
      Width = 174
      Height = 13
      Caption = 'Selecione el Proveedor de su inter'#233's'
    end
    object chk_proveedor: TCheckBox
      Left = 16
      Top = 8
      Width = 113
      Height = 17
      Caption = 'Por Proveedor'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_proveedorClick
    end
    object Provee: TDBLookupComboBox
      Left = 72
      Top = 32
      Width = 309
      Height = 21
      Enabled = False
      KeyField = 'id_proveedor'
      ListField = 'nombre'
      ListSource = Dprov
      TabOrder = 1
    end
  end
  object Button1: TButton
    Left = 85
    Top = 310
    Width = 100
    Height = 30
    Caption = '&Procesar'
    TabOrder = 2
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 220
    Top = 310
    Width = 100
    Height = 30
    Caption = '&Salir'
    TabOrder = 3
    OnClick = Button2Click
  end
  object Panel6: TPanel
    Left = 5
    Top = 160
    Width = 401
    Height = 70
    BevelInner = bvLowered
    TabOrder = 4
    object chk_clasificacion: TCheckBox
      Left = 16
      Top = 8
      Width = 145
      Height = 17
      Caption = 'Clasificaci'#243'n Compra'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_clasificacionClick
    end
    object Cbx_Clasificacion: TDBLookupComboBox
      Left = 144
      Top = 32
      Width = 240
      Height = 21
      Enabled = False
      KeyField = 'ID_CLASIFICACIONCOMPRA'
      ListField = 'DESCRIPCION'
      ListSource = DS_clasificacion
      TabOrder = 1
    end
  end
  object Panel9: TPanel
    Left = 5
    Top = 236
    Width = 401
    Height = 37
    BevelInner = bvLowered
    TabOrder = 5
    object chk_excel: TCheckBox
      Left = 12
      Top = 11
      Width = 118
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
  object Dprov: TDataSource
    DataSet = Qprov
    Left = 420
    Top = 88
  end
  object DS_clasificacion: TDataSource
    DataSet = QClasificacion
    Left = 420
    Top = 175
  end
  object Qprov: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_proveedor,nombre from proveedor order by nombre')
    Left = 452
    Top = 88
  end
  object QClasificacion: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select id_clasificacioncompra, descripcion from clasificacion_co' +
        'mpra order by descripcion')
    Left = 451
    Top = 172
  end
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 308
    Top = 244
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 349
    Top = 244
  end
end
