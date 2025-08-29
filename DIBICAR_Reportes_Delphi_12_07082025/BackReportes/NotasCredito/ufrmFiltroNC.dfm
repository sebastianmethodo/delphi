object FrmFiltroNotaCredito: TFrmFiltroNotaCredito
  Left = 435
  Top = 265
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Reporte Notas de Cr'#233'dito'
  ClientHeight = 245
  ClientWidth = 456
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 8
    Top = 8
    Width = 441
    Height = 57
    TabOrder = 0
    object Label1: TLabel
      Left = 160
      Top = 24
      Width = 31
      Height = 13
      Caption = 'Desde'
    end
    object Label2: TLabel
      Left = 304
      Top = 24
      Width = 28
      Height = 13
      Caption = 'Hasta'
    end
    object cbx_Desde: TDateTimePicker
      Left = 200
      Top = 16
      Width = 89
      Height = 25
      Date = 38196.000000000000000000
      Time = 0.682250243102316700
      TabOrder = 0
    end
    object cbx_Hasta: TDateTimePicker
      Left = 336
      Top = 16
      Width = 89
      Height = 25
      Date = 38196.000000000000000000
      Time = 0.682326747701154100
      TabOrder = 1
    end
    object chk_Fecha: TCheckBox
      Left = 16
      Top = 24
      Width = 73
      Height = 17
      Caption = 'Fecha'
      TabOrder = 2
      OnClick = chk_FechaClick
    end
  end
  object btn_Aceptar: TButton
    Left = 112
    Top = 196
    Width = 89
    Height = 33
    Caption = 'Aceptar'
    Default = True
    TabOrder = 1
    OnClick = btn_AceptarClick
  end
  object btn_Salir: TButton
    Left = 264
    Top = 196
    Width = 89
    Height = 33
    Caption = 'Salir'
    TabOrder = 2
    OnClick = btn_SalirClick
  end
  object aaa: TGroupBox
    Left = 8
    Top = 67
    Width = 441
    Height = 62
    TabOrder = 3
    object chk_Proveedor: TCheckBox
      Left = 16
      Top = 24
      Width = 97
      Height = 17
      Caption = 'Por Proveedor'
      TabOrder = 0
      OnClick = chk_ProveedorClick
    end
    object cbx_proveedor: TDBLookupComboBox
      Left = 160
      Top = 16
      Width = 265
      Height = 21
      Ctl3D = True
      KeyField = 'id_proveedor'
      ListField = 'nombre'
      ListSource = DataSource1
      ParentCtl3D = False
      TabOrder = 1
    end
  end
  object GroupBox2: TGroupBox
    Left = 7
    Top = 131
    Width = 441
    Height = 54
    TabOrder = 4
    Visible = False
    object chk_articulo: TCheckBox
      Left = 16
      Top = 24
      Width = 97
      Height = 17
      Caption = 'Art'#237'culo'
      TabOrder = 0
    end
    object cbx_Articulo: TDBLookupComboBox
      Left = 161
      Top = 16
      Width = 264
      Height = 21
      KeyField = 'id_articulo'
      ListField = 'nombre'
      ListSource = DataSource2
      TabOrder = 1
    end
  end
  object DataSource1: TDataSource
    DataSet = qSS_Proveedor
    Left = 464
    Top = 75
  end
  object DataSource2: TDataSource
    DataSet = qSS_Articulo
    Left = 471
    Top = 139
  end
  object qSS_Proveedor: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_proveedor, nombre from proveedor  order by nombre')
    Left = 504
    Top = 72
  end
  object qSS_Articulo: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_articulo, nombre from articulo order by nombre'
      '')
    Left = 504
    Top = 144
  end
end
