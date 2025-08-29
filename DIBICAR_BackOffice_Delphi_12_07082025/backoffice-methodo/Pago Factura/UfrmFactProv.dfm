object FrmFactProv: TFrmFactProv
  Left = 214
  Top = 162
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Pago de Facturas'
  ClientHeight = 364
  ClientWidth = 776
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 260
    Top = 276
    Width = 26
    Height = 13
    Caption = 'Neto:'
  end
  object neto: TLabel
    Left = 327
    Top = 276
    Width = 26
    Height = 13
    Alignment = taRightJustify
    Caption = 'neto'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lImp1: TLabel
    Left = 364
    Top = 276
    Width = 26
    Height = 13
    Caption = 'Imp1:'
  end
  object Label3: TLabel
    Left = 460
    Top = 276
    Width = 26
    Height = 13
    Caption = 'Imp2:'
  end
  object Label4: TLabel
    Left = 556
    Top = 276
    Width = 27
    Height = 13
    Caption = 'Total:'
  end
  object imp1: TLabel
    Left = 414
    Top = 276
    Width = 27
    Height = 13
    Alignment = taRightJustify
    Caption = 'imp1'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object imp2: TLabel
    Left = 510
    Top = 276
    Width = 27
    Height = 13
    Alignment = taRightJustify
    Caption = 'imp2'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object ltotal: TLabel
    Left = 612
    Top = 276
    Width = 29
    Height = 13
    Alignment = taRightJustify
    Caption = 'ltotal'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object GroupBox1: TGroupBox
    Left = 7
    Top = 5
    Width = 762
    Height = 260
    Caption = 'Facturas'
    TabOrder = 0
    object factura: TStringGrid
      Left = 11
      Top = 16
      Width = 742
      Height = 233
      Color = clWhite
      ColCount = 9
      DefaultColWidth = 40
      DefaultRowHeight = 15
      RowCount = 2
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goColSizing, goRowSelect]
      TabOrder = 0
      ColWidths = (
        40
        47
        60
        214
        80
        40
        47
        40
        145)
    end
  end
  object GroupBox3: TGroupBox
    Left = 8
    Top = 303
    Width = 761
    Height = 59
    Caption = 'Filtros'
    TabOrder = 1
    object Label2: TLabel
      Left = 655
      Top = 32
      Width = 7
      Height = 20
      Alignment = taCenter
      Caption = '-'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = Button1Click
    end
    object CheckBox1: TCheckBox
      Left = 9
      Top = 13
      Width = 97
      Height = 17
      Caption = 'Proveedor'
      TabOrder = 0
      OnClick = CheckBox1Click
    end
    object CheckBox2: TCheckBox
      Left = 352
      Top = 13
      Width = 57
      Height = 17
      Caption = 'Estado'
      TabOrder = 1
      OnClick = CheckBox2Click
    end
    object CheckBox3: TCheckBox
      Left = 563
      Top = 13
      Width = 65
      Height = 17
      Caption = 'Periodo'
      TabOrder = 2
      OnClick = CheckBox3Click
    end
    object hasta: TDateTimePicker
      Left = 674
      Top = 32
      Width = 81
      Height = 21
      CalAlignment = dtaLeft
      Date = 37246.7848611111
      Time = 37246.7848611111
      DateFormat = dfShort
      DateMode = dmComboBox
      Enabled = False
      Kind = dtkDate
      ParseInput = False
      TabOrder = 3
      OnCloseUp = CheckBox3Click
    end
    object desde: TDateTimePicker
      Left = 563
      Top = 32
      Width = 81
      Height = 21
      CalAlignment = dtaLeft
      Date = 37246.7848814815
      Time = 37246.7848814815
      DateFormat = dfShort
      DateMode = dmComboBox
      Enabled = False
      Kind = dtkDate
      ParseInput = False
      TabOrder = 4
      OnCloseUp = CheckBox3Click
    end
    object ComboBox1: TComboBox
      Left = 353
      Top = 32
      Width = 81
      Height = 21
      Enabled = False
      ItemHeight = 13
      TabOrder = 5
      Text = 'Pagado'
      OnChange = CheckBox2Click
      Items.Strings = (
        'Pagado'
        'Impago')
    end
    object DBLookupComboBox1: TDBLookupComboBox
      Left = 9
      Top = 32
      Width = 336
      Height = 21
      Enabled = False
      KeyField = 'ID_Proveedor'
      ListField = 'Nombre'
      ListSource = DataSource1
      TabOrder = 6
      OnCloseUp = CheckBox1Click
    end
    object CheckBox4: TCheckBox
      Left = 444
      Top = 13
      Width = 77
      Height = 17
      Caption = 'Tipo Pago'
      TabOrder = 7
      OnClick = CheckBox4Click
    end
    object tipopago: TComboBox
      Left = 444
      Top = 32
      Width = 109
      Height = 21
      Enabled = False
      ItemHeight = 13
      TabOrder = 8
      Text = 'Administrativo'
      OnChange = CheckBox4Click
      Items.Strings = (
        'Administrativo'
        'Caja Chica')
    end
  end
  object Button1: TButton
    Left = 685
    Top = 272
    Width = 75
    Height = 25
    Caption = 'Salir'
    TabOrder = 2
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 16
    Top = 273
    Width = 105
    Height = 25
    Caption = 'Pago Administrativo'
    TabOrder = 3
    OnClick = Button2Click
  end
  object Button3: TButton
    Left = 139
    Top = 273
    Width = 94
    Height = 25
    Caption = 'Pago Caja Chica'
    TabOrder = 4
    OnClick = Button3Click
  end
  object DBLookupComboBox2: TDBLookupComboBox
    Left = 104
    Top = 313
    Width = 145
    Height = 21
    KeyField = 'Id_TipoPago'
    ListField = 'Descripcion'
    ListSource = DataSource2
    TabOrder = 5
    Visible = False
  end
  object DataSource1: TDataSource
    DataSet = prov
    Left = 256
    Top = 307
  end
  object prov: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select * from proveedor order by nombre')
    Left = 296
    Top = 307
    object provID_Proveedor: TIntegerField
      FieldName = 'ID_Proveedor'
      Origin = 'BDPOS."proveedor.DB".ID_Proveedor'
    end
    object provNombre: TStringField
      FieldName = 'Nombre'
      Origin = 'BDPOS."proveedor.DB".Nombre'
      Size = 50
    end
    object provRut: TIntegerField
      FieldName = 'Rut'
      Origin = 'BDPOS."proveedor.DB".Rut'
    end
    object provDv: TStringField
      FieldName = 'Dv'
      Origin = 'BDPOS."proveedor.DB".Dv'
      Size = 1
    end
    object provGiro: TStringField
      FieldName = 'Giro'
      Origin = 'BDPOS."proveedor.DB".Giro'
    end
    object provDireccion: TStringField
      FieldName = 'Direccion'
      Origin = 'BDPOS."proveedor.DB".Direccion'
      Size = 25
    end
    object provComuna: TStringField
      FieldName = 'Comuna'
      Origin = 'BDPOS."proveedor.DB".Comuna'
      Size = 15
    end
    object provCiudad: TStringField
      FieldName = 'Ciudad'
      Origin = 'BDPOS."proveedor.DB".Ciudad'
      Size = 15
    end
    object provTelefono_Op1: TStringField
      FieldName = 'Telefono_Op1'
      Origin = 'BDPOS."proveedor.DB".Telefono_Op1'
      Size = 15
    end
    object provTelefono_Op2: TStringField
      FieldName = 'Telefono_Op2'
      Origin = 'BDPOS."proveedor.DB".Telefono_Op2'
      Size = 15
    end
    object provFecha_ingreso: TStringField
      FieldName = 'Fecha_ingreso'
      Origin = 'BDPOS."proveedor.DB".Fecha_ingreso'
      Size = 10
    end
    object provFecha_mod: TDateField
      FieldName = 'Fecha_mod'
      Origin = 'BDPOS."proveedor.DB".Fecha_mod'
    end
  end
  object Query1: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select * '
      'from factura f, proveedor p '
      'where'
      'f.id_proveedor=p.id_proveedor'
      'order by fecha,p.nombre')
    Left = 31
    Top = 109
  end
  object Query2: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select * from tipo_pago where factor=9 order by descripcion')
    Left = 263
    Top = 253
    object Query2Id_TipoPago: TIntegerField
      FieldName = 'Id_TipoPago'
      Origin = 'BDPOS."tipo_pago.DB".Id_TipoPago'
    end
    object Query2Nombre: TStringField
      FieldName = 'Nombre'
      Origin = 'BDPOS."tipo_pago.DB".Nombre'
      Size = 15
    end
    object Query2Descripcion: TStringField
      FieldName = 'Descripcion'
      Origin = 'BDPOS."tipo_pago.DB".Descripcion'
      Size = 30
    end
    object Query2Valor: TFloatField
      FieldName = 'Valor'
      Origin = 'BDPOS."tipo_pago.DB".Valor'
    end
    object Query2Prioridad: TIntegerField
      FieldName = 'Prioridad'
      Origin = 'BDPOS."tipo_pago.DB".Prioridad'
    end
    object Query2Factor: TSmallintField
      FieldName = 'Factor'
      Origin = 'BDPOS."tipo_pago.DB".Factor'
    end
    object Query2Id_Propina: TIntegerField
      FieldName = 'Id_Propina'
      Origin = 'BDPOS."tipo_pago.DB".Id_Propina'
    end
  end
  object DataSource2: TDataSource
    DataSet = Query2
    Left = 303
    Top = 253
  end
end
