object FrmFactProv: TFrmFactProv
  Left = 232
  Top = 105
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Pago de Facturas'
  ClientHeight = 411
  ClientWidth = 792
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
    Left = 9
    Top = 348
    Width = 26
    Height = 13
    Caption = 'Neto:'
  end
  object neto: TLabel
    Left = 40
    Top = 348
    Width = 89
    Height = 13
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'neto'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lImp1: TLabel
    Left = 163
    Top = 348
    Width = 17
    Height = 13
    Caption = 'IVA'
  end
  object Label3: TLabel
    Left = 300
    Top = 348
    Width = 83
    Height = 13
    Caption = 'Impuesto variable'
  end
  object Label4: TLabel
    Left = 511
    Top = 348
    Width = 54
    Height = 13
    Caption = 'Total bruto:'
  end
  object imp1: TLabel
    Left = 191
    Top = 348
    Width = 89
    Height = 13
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'imp1'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object imp2: TLabel
    Left = 394
    Top = 348
    Width = 89
    Height = 13
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'imp2'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object ltotal: TLabel
    Left = 572
    Top = 348
    Width = 89
    Height = 13
    Alignment = taRightJustify
    AutoSize = False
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
    Top = 77
    Width = 778
    Height = 260
    Caption = 'Facturas'
    TabOrder = 0
    object factura: TStringGrid
      Left = 8
      Top = 16
      Width = 761
      Height = 233
      Color = clWhite
      ColCount = 10
      DefaultColWidth = 40
      DefaultRowHeight = 15
      FixedCols = 0
      RowCount = 2
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goColSizing, goRowSelect]
      PopupMenu = PopupMenu1
      TabOrder = 0
      OnDblClick = facturaDblClick
      ColWidths = (
        5
        62
        60
        160
        80
        47
        102
        61
        66
        178)
    end
    object GridTmp: TStringGrid
      Left = 48
      Top = 88
      Width = 320
      Height = 120
      FixedCols = 0
      RowCount = 2
      TabOrder = 1
      Visible = False
    end
  end
  object GroupBox3: TGroupBox
    Left = 8
    Top = -1
    Width = 777
    Height = 74
    Caption = 'Filtros'
    TabOrder = 1
    object Label2: TLabel
      Left = 613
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
      Left = 285
      Top = 13
      Width = 84
      Height = 17
      Caption = 'Pagado'
      TabOrder = 1
      OnClick = CheckBox2Click
    end
    object CheckBox3: TCheckBox
      Left = 529
      Top = 13
      Width = 65
      Height = 17
      Caption = 'Periodo'
      TabOrder = 2
      OnClick = CheckBox3Click
    end
    object hasta: TDateTimePicker
      Left = 624
      Top = 32
      Width = 81
      Height = 21
      Date = 37246.784861111100000000
      Time = 37246.784861111100000000
      Enabled = False
      TabOrder = 3
      OnCloseUp = CheckBox3Click
    end
    object desde: TDateTimePicker
      Left = 529
      Top = 32
      Width = 81
      Height = 21
      Date = 37246.784881481500000000
      Time = 37246.784881481500000000
      Enabled = False
      TabOrder = 4
      OnCloseUp = CheckBox3Click
    end
    object ComboBox1: TComboBox
      Left = 278
      Top = 32
      Width = 81
      Height = 19
      Style = csOwnerDrawFixed
      Enabled = False
      ItemHeight = 13
      TabOrder = 5
      OnChange = CheckBox2Click
      Items.Strings = (
        'Pagado'
        'Impago')
    end
    object DBLookupComboBox1: TDBLookupComboBox
      Left = 9
      Top = 32
      Width = 248
      Height = 21
      Enabled = False
      KeyField = 'ID_Proveedor'
      ListField = 'Nombre'
      ListSource = DataSource1
      TabOrder = 6
      OnCloseUp = CheckBox1Click
    end
    object CheckBox4: TCheckBox
      Left = 387
      Top = 13
      Width = 77
      Height = 17
      Caption = 'Tipo Pago'
      TabOrder = 7
      OnClick = CheckBox4Click
    end
    object tipopago: TComboBox
      Left = 387
      Top = 32
      Width = 109
      Height = 19
      Style = csOwnerDrawFixed
      Enabled = False
      ItemHeight = 13
      TabOrder = 8
      OnChange = CheckBox4Click
      Items.Strings = (
        'Administrativo'
        'Caja Chica')
    end
    object chk_coment: TCheckBox
      Left = 584
      Top = 80
      Width = 41
      Height = 17
      Caption = 'N'#186' Cheque o comentario'
      TabOrder = 9
      Visible = False
      OnClick = chk_comentClick
    end
    object txt_coment: TEdit
      Left = 584
      Top = 91
      Width = 49
      Height = 21
      Enabled = False
      TabOrder = 10
      Visible = False
      OnChange = txt_comentChange
    end
    object Button5: TButton
      Left = 696
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Button5'
      TabOrder = 11
      Visible = False
      OnClick = Button5Click
    end
  end
  object Button1: TButton
    Left = 709
    Top = 376
    Width = 75
    Height = 25
    Caption = 'Salir'
    TabOrder = 2
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 592
    Top = 377
    Width = 105
    Height = 25
    Caption = 'Pago Administrativo'
    TabOrder = 3
    OnClick = Button2Click
  end
  object Button3: TButton
    Left = 491
    Top = 377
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
  object Panel1: TPanel
    Left = 192
    Top = 49
    Width = 433
    Height = 272
    BevelInner = bvRaised
    BevelOuter = bvNone
    BevelWidth = 4
    BorderWidth = 1
    Caption = 'Panel1'
    TabOrder = 6
    Visible = False
    object GroupBox2: TGroupBox
      Left = 8
      Top = 8
      Width = 417
      Height = 257
      Caption = 'Editar el pago de una Factura'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      object Label5: TLabel
        Left = 8
        Top = 72
        Width = 49
        Height = 13
        Caption = 'Proveedor'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label6: TLabel
        Left = 8
        Top = 120
        Width = 71
        Height = 13
        Caption = 'Forma de pago'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label7: TLabel
        Left = 216
        Top = 120
        Width = 33
        Height = 13
        Caption = 'Estado'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label8: TLabel
        Left = 8
        Top = 168
        Width = 53
        Height = 13
        Caption = 'Comentario'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label9: TLabel
        Left = 144
        Top = 24
        Width = 30
        Height = 13
        Caption = 'Fecha'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label10: TLabel
        Left = 8
        Top = 24
        Width = 51
        Height = 13
        Caption = 'N'#186' Factura'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label11: TLabel
        Left = 288
        Top = 72
        Width = 69
        Height = 13
        Caption = 'Monto Factura'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Button4: TButton
        Left = 104
        Top = 220
        Width = 89
        Height = 29
        Caption = 'Grabar'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 3
        OnClick = Button4Click
      end
      object b_cancela: TButton
        Left = 232
        Top = 220
        Width = 81
        Height = 29
        Caption = 'Cancelar'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 5
        OnClick = b_cancelaClick
      end
      object txt_nomproveedor: TEdit
        Left = 8
        Top = 88
        Width = 273
        Height = 21
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 4
      end
      object cmb_formapago: TComboBox
        Left = 8
        Top = 136
        Width = 193
        Height = 19
        Style = csOwnerDrawFixed
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ItemHeight = 13
        ParentFont = False
        TabOrder = 0
        OnClick = cmb_formapagoClick
        Items.Strings = (
          'Administrativo'
          'Caja Chica')
      end
      object cmb_estado: TComboBox
        Left = 216
        Top = 136
        Width = 193
        Height = 19
        Style = csOwnerDrawFixed
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ItemHeight = 13
        ParentFont = False
        TabOrder = 1
        Items.Strings = (
          'Pagada'
          'No pagada')
      end
      object txt_comentario: TEdit
        Left = 8
        Top = 184
        Width = 401
        Height = 21
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
      end
      object txt_idfactura: TEdit
        Left = 352
        Top = 16
        Width = 57
        Height = 21
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 6
        Visible = False
      end
      object txt_numfactura: TEdit
        Left = 8
        Top = 40
        Width = 121
        Height = 21
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 7
      end
      object txt_fechafactura: TEdit
        Left = 144
        Top = 40
        Width = 121
        Height = 21
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 8
      end
      object txt_montofactura: TEdit
        Left = 288
        Top = 88
        Width = 121
        Height = 21
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 9
      end
    end
  end
  object DataSource1: TDataSource
    DataSet = prov
    Left = 208
    Top = 307
  end
  object prov: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select * from proveedor order by nombre')
    Left = 240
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
    Left = 183
    Top = 45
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
    Left = 215
    Top = 45
  end
  object PopupMenu1: TPopupMenu
    Left = 32
    Top = 32
    object PagoAdministrativo1: TMenuItem
      Caption = 'Pago administrativo'
      OnClick = PagoAdministrativo1Click
    end
    object Pagoporcajachica1: TMenuItem
      Caption = 'Pago por caja chica'
      OnClick = Pagoporcajachica1Click
    end
  end
end
