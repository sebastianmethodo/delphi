object UFrmRptDifInventarioAutoriza: TUFrmRptDifInventarioAutoriza
  Left = 917
  Top = 381
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Diferencia Inventario Parcial'
  ClientHeight = 320
  ClientWidth = 349
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnCreate = FormCreate
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 8
    Top = 87
    Width = 329
    Height = 82
    Caption = 'Articulo'
    TabOrder = 0
    object chkArt: TCheckBox
      Left = 12
      Top = 34
      Width = 97
      Height = 17
      Caption = 'Por Articulo'
      TabOrder = 0
      OnClick = chkArtClick
    end
    object DBLookupComboBox1: TDBLookupComboBox
      Left = 129
      Top = 30
      Width = 183
      Height = 21
      Enabled = False
      KeyField = 'id_articulo'
      ListField = 'nombre'
      ListSource = DataSource1
      TabOrder = 1
    end
  end
  object GroupBox2: TGroupBox
    Left = 8
    Top = -1
    Width = 329
    Height = 82
    Caption = 'Fecha'
    TabOrder = 1
    object Label1: TLabel
      Left = 129
      Top = 20
      Width = 37
      Height = 13
      Caption = 'Desde :'
    end
    object Label2: TLabel
      Left = 129
      Top = 50
      Width = 32
      Height = 13
      Caption = 'Hasta:'
    end
    object desde: TDateTimePicker
      Left = 172
      Top = 15
      Width = 140
      Height = 25
      Date = 42880.000000000000000000
      Time = 0.670460914348950600
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 172
      Top = 45
      Width = 140
      Height = 25
      Date = 42880.000000000000000000
      Time = 0.670573969910037700
      TabOrder = 1
    end
    object chkfecha: TCheckBox
      Left = 12
      Top = 24
      Width = 97
      Height = 17
      Caption = 'Por Fecha'
      Checked = True
      State = cbChecked
      TabOrder = 2
    end
  end
  object Button1: TButton
    Left = 58
    Top = 264
    Width = 75
    Height = 30
    Caption = '&Procesar'
    TabOrder = 2
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 192
    Top = 264
    Width = 75
    Height = 30
    Caption = '&Salir'
    TabOrder = 3
    OnClick = Button2Click
  end
  object GroupBox3: TGroupBox
    Left = 8
    Top = 176
    Width = 329
    Height = 82
    Caption = 'Bodega'
    TabOrder = 4
    object DBLookupComboBox2: TDBLookupComboBox
      Left = 129
      Top = 30
      Width = 183
      Height = 21
      Enabled = False
      KeyField = 'id_bodega'
      ListField = 'nombre'
      ListSource = DataSource2
      TabOrder = 0
    end
    object chkBod: TCheckBox
      Left = 12
      Top = 34
      Width = 97
      Height = 17
      Caption = 'Por Bodega'
      TabOrder = 1
      OnClick = chkBodClick
    end
  end
  object GroupBox4: TGroupBox
    Left = 0
    Top = 303
    Width = 349
    Height = 17
    Align = alBottom
    TabOrder = 5
    ExplicitTop = 299
    ExplicitWidth = 347
  end
  object DataSource1: TDataSource
    DataSet = Lista_articulos
    Left = 344
    Top = 111
  end
  object DataSource2: TDataSource
    DataSet = Bodega
    Left = 344
    Top = 199
  end
  object Lista_articulos: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select id_articulo, nombre from articulo where activo=1 order by' +
        ' nombre')
    Left = 384
    Top = 112
  end
  object Bodega: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_bodega,nombre from bodega')
    Left = 392
    Top = 192
  end
end
