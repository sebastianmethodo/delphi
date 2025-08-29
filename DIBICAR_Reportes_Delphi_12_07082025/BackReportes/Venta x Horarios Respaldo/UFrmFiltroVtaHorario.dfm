object FrmFiltroVtaHorario: TFrmFiltroVtaHorario
  Left = 271
  Top = 130
  Width = 405
  Height = 419
  Caption = 'Reporte de Ventas por Horario'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 8
    Top = 8
    Width = 369
    Height = 73
    TabOrder = 0
    object Label1: TLabel
      Left = 128
      Top = 22
      Width = 31
      Height = 13
      Caption = 'Desde'
    end
    object label2: TLabel
      Left = 248
      Top = 21
      Width = 28
      Height = 13
      Caption = 'Hasta'
    end
    object FechaDesde: TDateTimePicker
      Left = 128
      Top = 38
      Width = 97
      Height = 21
      Date = 38057.424403148200000000
      Time = 38057.424403148200000000
      TabOrder = 0
    end
    object FechaHasta: TDateTimePicker
      Left = 248
      Top = 37
      Width = 97
      Height = 21
      Date = 38057.425681481500000000
      Time = 38057.425681481500000000
      TabOrder = 1
    end
    object chkFecha: TCheckBox
      Left = 16
      Top = 24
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
      OnClick = chkFechaClick
    end
  end
  object GroupBox2: TGroupBox
    Left = 8
    Top = 81
    Width = 369
    Height = 68
    TabOrder = 1
    object Label3: TLabel
      Left = 248
      Top = 15
      Width = 28
      Height = 13
      Caption = 'Hasta'
    end
    object Label4: TLabel
      Left = 128
      Top = 16
      Width = 31
      Height = 13
      Caption = 'Desde'
    end
    object chkHora: TCheckBox
      Left = 16
      Top = 24
      Width = 105
      Height = 17
      Caption = 'Por Horas'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chkHoraClick
    end
    object cbHoraDesde: TComboBox
      Left = 128
      Top = 32
      Width = 81
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 1
      Items.Strings = (
        '06:00'
        '07:00'
        '08:00'
        '09:00'
        '10:00'
        '11:00'
        '12:00'
        '13:00'
        '14:00'
        '15:00'
        '16:00'
        '17:00'
        '18:00'
        '19:00'
        '20:00'
        '21:00'
        '22:00'
        '23:00'
        '00:00'
        '01:00'
        '02:00'
        '03:00'
        '04:00'
        '05:00'
        ''
        ''
        ''
        ' ')
    end
    object cbHoraHasta: TComboBox
      Left = 248
      Top = 31
      Width = 81
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 2
      Items.Strings = (
        '06:00'
        '07:00'
        '08:00'
        '09:00'
        '10:00'
        '11:00'
        '12:00'
        '13:00'
        '14:00'
        '15:00'
        '16:00'
        '17:00'
        '18:00'
        '19:00'
        '20:00'
        '21:00'
        '22:00'
        '23:00'
        '00:00'
        '01:00'
        '02:00'
        '03:00'
        '04:00'
        '05:00'
        ''
        ''
        '')
    end
  end
  object GroupBox3: TGroupBox
    Left = 8
    Top = 150
    Width = 369
    Height = 75
    TabOrder = 2
    object chkFamilia: TCheckBox
      Left = 16
      Top = 24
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
    object cbFamilia: TDBLookupComboBox
      Left = 128
      Top = 32
      Width = 217
      Height = 21
      DropDownRows = 6
      KeyField = 'descripcion'
      ListField = 'descripcion'
      ListSource = DataSource1
      TabOrder = 1
      OnExit = cbFamiliaExit
    end
  end
  object Button1: TButton
    Left = 160
    Top = 312
    Width = 105
    Height = 33
    Caption = 'Aceptar'
    Default = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    OnClick = Button1Click
  end
  object GroupBox4: TGroupBox
    Left = 8
    Top = 227
    Width = 369
    Height = 73
    TabOrder = 4
    object chkProducto: TCheckBox
      Left = 16
      Top = 16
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
    object cbProducto: TDBLookupComboBox
      Left = 128
      Top = 24
      Width = 217
      Height = 21
      DropDownRows = 6
      KeyField = 'descripcion'
      ListField = 'descripcion'
      ListSource = DataSource2
      TabOrder = 1
    end
  end
  object PB: TProgressBar
    Left = 8
    Top = 352
    Width = 369
    Height = 17
    Step = 1
    TabOrder = 5
  end
  object Button2: TButton
    Left = 272
    Top = 312
    Width = 105
    Height = 33
    Cancel = True
    Caption = 'Salir'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 6
    OnClick = Button2Click
  end
  object chkColor: TRadioButton
    Left = 24
    Top = 312
    Width = 113
    Height = 17
    Caption = 'En Colores'
    Checked = True
    TabOrder = 7
    TabStop = True
  end
  object chkByN: TRadioButton
    Left = 24
    Top = 328
    Width = 113
    Height = 17
    Caption = 'Blanco y Negro'
    TabOrder = 8
  end
  object DataSource1: TDataSource
    DataSet = Query1
    Left = 56
    Top = 190
  end
  object DataSource2: TDataSource
    DataSet = Query2
    Left = 56
    Top = 272
  end
  object Query1: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select id_familia,descripcion from familia order by descripcion')
    Left = 24
    Top = 190
    object Query1id_familia: TIntegerField
      FieldName = 'id_familia'
    end
    object Query1descripcion: TStringField
      FieldName = 'descripcion'
      Size = 50
    end
  end
  object Query2: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'select id_producto, id_familia, descripcion from producto order ' +
        'by descripcion')
    Left = 24
    Top = 272
    object Query2id_producto: TIntegerField
      FieldName = 'id_producto'
    end
    object Query2id_familia: TIntegerField
      FieldName = 'id_familia'
    end
    object Query2descripcion: TStringField
      FieldName = 'descripcion'
      Size = 50
    end
  end
end
