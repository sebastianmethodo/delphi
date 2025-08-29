object FrmVtaOperadorXHoras: TFrmVtaOperadorXHoras
  Left = 287
  Top = 107
  Caption = 'Planilla Excel Venta de Operador por Horario'
  ClientHeight = 506
  ClientWidth = 449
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
    Left = 8
    Top = 1
    Width = 433
    Height = 80
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 262
      Top = 20
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label2: TLabel
      Left = 262
      Top = 51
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
      Left = 299
      Top = 15
      Width = 118
      Height = 25
      Date = 36411.512032060190000000
      Time = 36411.512032060190000000
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 299
      Top = 46
      Width = 118
      Height = 25
      Date = 36411.512065046300000000
      Time = 36411.512065046300000000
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
  object Panel2: TPanel
    Left = 8
    Top = 161
    Width = 432
    Height = 64
    BevelInner = bvLowered
    TabOrder = 1
    object Label4: TLabel
      Left = 152
      Top = 16
      Width = 172
      Height = 13
      Caption = 'Seleccione el operador de su inter'#233's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_operador: TCheckBox
      Left = 16
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Por Operador'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_operadorClick
    end
    object cbx_operador: TDBLookupComboBox
      Left = 128
      Top = 32
      Width = 281
      Height = 21
      Enabled = False
      KeyField = 'id_operador'
      ListField = 'nombre'
      ListSource = DataSource1
      TabOrder = 1
    end
  end
  object GroupBox2: TGroupBox
    Left = 8
    Top = 87
    Width = 433
    Height = 68
    TabOrder = 2
    object Label3: TLabel
      Left = 248
      Top = 15
      Width = 28
      Height = 13
      Caption = 'Hasta'
    end
    object Label6: TLabel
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
      Enabled = False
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
      Enabled = False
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
    Left = 7
    Top = 230
    Width = 433
    Height = 75
    TabOrder = 3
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
    object cbx_familia: TDBLookupComboBox
      Left = 128
      Top = 32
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
  object GroupBox4: TGroupBox
    Left = 7
    Top = 307
    Width = 433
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
    object cbx_producto: TDBLookupComboBox
      Left = 128
      Top = 24
      Width = 281
      Height = 21
      DropDownRows = 6
      Enabled = False
      KeyField = 'id_producto'
      ListField = 'descripcion'
      ListSource = DataSource3
      TabOrder = 1
    end
  end
  object Button1: TButton
    Left = 55
    Top = 392
    Width = 113
    Height = 33
    Caption = 'Generar Excel'
    TabOrder = 5
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 263
    Top = 392
    Width = 113
    Height = 33
    Caption = 'Cerrar'
    TabOrder = 6
    OnClick = Button2Click
  end
  object ProgressBar1: TProgressBar
    Left = 0
    Top = 489
    Width = 449
    Height = 17
    Align = alBottom
    TabOrder = 7
  end
  object Query1: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select id_operador,nombre from operador where activo=1')
    Left = 56
    Top = 193
  end
  object DataSource1: TDataSource
    DataSet = Query1
    Left = 88
    Top = 193
  end
  object Query2: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select id_familia,descripcion from familia order by descripcion')
    Left = 47
    Top = 270
  end
  object DataSource2: TDataSource
    DataSet = Query2
    Left = 79
    Top = 270
  end
  object Query3: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'select id_producto, descripcion from producto order by descripci' +
        'on')
    Left = 47
    Top = 339
  end
  object DataSource3: TDataSource
    DataSet = Query3
    Left = 79
    Top = 339
  end
  object Query4: TQuery
    DatabaseName = 'bdpos'
    Left = 7
    Top = 392
  end
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 183
    Top = 392
  end
  object Query5: TQuery
    DatabaseName = 'bdpos'
    Left = 391
    Top = 392
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 217
    Top = 392
  end
end
