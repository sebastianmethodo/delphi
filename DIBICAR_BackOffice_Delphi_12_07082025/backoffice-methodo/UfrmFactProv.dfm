object FrmFactProv: TFrmFactProv
  Left = 293
  Top = 165
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Pago de Facturas'
  ClientHeight = 548
  ClientWidth = 794
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnCreate = FormCreate
  TextHeight = 13
  object Label1: TLabel
    Left = 9
    Top = 484
    Width = 26
    Height = 13
    Caption = 'Neto:'
  end
  object neto: TLabel
    Left = 40
    Top = 484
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
    Left = 148
    Top = 484
    Width = 17
    Height = 13
    Caption = 'IVA'
  end
  object Label3: TLabel
    Left = 284
    Top = 484
    Width = 83
    Height = 13
    Caption = 'Impuesto variable'
  end
  object Label4: TLabel
    Left = 613
    Top = 484
    Width = 54
    Height = 13
    Caption = 'Total bruto:'
  end
  object imp1: TLabel
    Left = 176
    Top = 484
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
    Left = 378
    Top = 484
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
    Left = 677
    Top = 484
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
  object Label21: TLabel
    Left = 483
    Top = 484
    Width = 23
    Height = 13
    Caption = 'Flete'
  end
  object Lbl_Flete: TLabel
    Left = 508
    Top = 484
    Width = 81
    Height = 13
    Alignment = taRightJustify
    AutoSize = False
    Caption = 'Lbl_Flete'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object GroupBox1: TGroupBox
    Left = 7
    Top = 210
    Width = 778
    Height = 260
    Caption = 'Facturas'
    TabOrder = 0
    object factura: TStringGrid
      Left = 14
      Top = 19
      Width = 761
      Height = 233
      Color = clWhite
      ColCount = 14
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
        178
        40
        40
        40
        40)
    end
  end
  object GroupBox3: TGroupBox
    Left = 8
    Top = 8
    Width = 777
    Height = 196
    Caption = 'Filtros'
    TabOrder = 1
    object Label2: TLabel
      Left = 42
      Top = 92
      Width = 31
      Height = 13
      Caption = 'Desde'
    end
    object Label12: TLabel
      Left = 42
      Top = 124
      Width = 28
      Height = 13
      Caption = 'Hasta'
    end
    object Label13: TLabel
      Left = 224
      Top = 92
      Width = 31
      Height = 13
      Caption = 'Desde'
    end
    object Label14: TLabel
      Left = 224
      Top = 124
      Width = 28
      Height = 13
      Caption = 'Hasta'
    end
    object Label19: TLabel
      Left = 408
      Top = 64
      Width = 107
      Height = 13
      Caption = 'Mostrar Pagos Periodo'
    end
    object Label20: TLabel
      Left = 32
      Top = 167
      Width = 87
      Height = 13
      Caption = 'Buscar N'#176' Factura'
    end
    object chk_proveedor: TCheckBox
      Left = 9
      Top = 28
      Width = 80
      Height = 17
      Caption = 'Proveedor'
      TabOrder = 0
      OnClick = chk_proveedorClick
    end
    object chk_pagado: TCheckBox
      Left = 381
      Top = 28
      Width = 60
      Height = 17
      Caption = 'Pagado'
      TabOrder = 1
      OnClick = chk_pagadoClick
    end
    object chk_fechaingreso: TCheckBox
      Left = 9
      Top = 61
      Width = 120
      Height = 17
      Caption = 'Fecha de Ingreso'
      TabOrder = 2
      OnClick = chk_fechaingresoClick
    end
    object hasta: TDateTimePicker
      Left = 80
      Top = 120
      Width = 100
      Height = 21
      Date = 37246.000000000000000000
      Time = 0.784861111096688500
      Enabled = False
      TabOrder = 3
      OnCloseUp = hastaCloseUp
    end
    object desde: TDateTimePicker
      Left = 81
      Top = 88
      Width = 100
      Height = 21
      Date = 37246.000000000000000000
      Time = 0.784881481500633500
      Enabled = False
      TabOrder = 4
    end
    object cbx_pagado: TComboBox
      Left = 443
      Top = 24
      Width = 110
      Height = 19
      Style = csOwnerDrawFixed
      Enabled = False
      ItemHeight = 13
      TabOrder = 5
      OnClick = cbx_pagadoClick
      Items.Strings = (
        'Pagado'
        'Impago')
    end
    object cbx_proveedor: TDBLookupComboBox
      Left = 89
      Top = 24
      Width = 264
      Height = 21
      Enabled = False
      KeyField = 'ID_Proveedor'
      ListField = 'Nombre'
      ListSource = DataSource1
      TabOrder = 6
      OnClick = cbx_proveedorClick
    end
    object chk_tipopago: TCheckBox
      Left = 579
      Top = 28
      Width = 77
      Height = 17
      Caption = 'Tipo Pago'
      TabOrder = 7
      OnClick = chk_tipopagoClick
    end
    object cbx_tipopago: TComboBox
      Left = 651
      Top = 24
      Width = 110
      Height = 19
      Style = csOwnerDrawFixed
      Enabled = False
      ItemHeight = 13
      TabOrder = 8
      OnClick = cbx_tipopagoClick
      Items.Strings = (
        'Administrativo'
        'Caja Chica'
        'Cheque'
        'Efectivo'
        'Transferencia'
        'Tarjeta Debito'
        'Tarjeta Credito')
    end
    object chk_coment: TCheckBox
      Left = 580
      Top = 73
      Width = 165
      Height = 17
      Caption = 'N'#186' Cheque o comentario'
      TabOrder = 9
      Visible = False
      OnClick = chk_comentClick
    end
    object txt_coment: TEdit
      Left = 598
      Top = 93
      Width = 163
      Height = 21
      Enabled = False
      TabOrder = 10
      Visible = False
      OnChange = txt_comentChange
    end
    object Button5: TcxButton
      Left = 608
      Top = 120
      Width = 75
      Height = 25
      Caption = 'Button5'
      TabOrder = 11
      Visible = False
      OnClick = Button5Click
    end
    object chk_fechavcmto: TCheckBox
      Left = 191
      Top = 61
      Width = 137
      Height = 17
      Caption = 'Fecha de Vencimiento'
      TabOrder = 12
      OnClick = chk_fechavcmtoClick
    end
    object desde_vcmto: TDateTimePicker
      Left = 263
      Top = 88
      Width = 100
      Height = 21
      Date = 42115.000000000000000000
      Time = 0.432273738428193600
      Enabled = False
      TabOrder = 13
    end
    object hasta_vcmto: TDateTimePicker
      Left = 263
      Top = 120
      Width = 100
      Height = 21
      Date = 42115.000000000000000000
      Time = 0.432422615740506400
      Enabled = False
      TabOrder = 14
      OnCloseUp = hasta_vcmtoCloseUp
    end
    object RadioButton1: TRadioButton
      Left = 408
      Top = 86
      Width = 113
      Height = 17
      Caption = 'Todos'
      Checked = True
      TabOrder = 15
      TabStop = True
      OnClick = RadioButton1Click
    end
    object RadioButton2: TRadioButton
      Left = 408
      Top = 107
      Width = 113
      Height = 16
      Caption = 'Actuales'
      TabOrder = 16
      OnClick = RadioButton2Click
    end
    object RadioButton3: TRadioButton
      Left = 408
      Top = 124
      Width = 113
      Height = 17
      Caption = 'Historicos'
      TabOrder = 17
      OnClick = RadioButton3Click
    end
    object Bfactura: TEdit
      Left = 125
      Top = 164
      Width = 124
      Height = 21
      TabOrder = 18
      OnChange = BfacturaChange
    end
  end
  object Button1: TcxButton
    Left = 659
    Top = 513
    Width = 75
    Height = 25
    Caption = 'Salir'
    TabOrder = 2
    OnClick = Button1Click
  end
  object Button2: TcxButton
    Left = 592
    Top = 513
    Width = 105
    Height = 25
    Caption = 'Pago Administrativo'
    TabOrder = 3
    Visible = False
    OnClick = Button2Click
  end
  object Button3: TcxButton
    Left = 491
    Top = 513
    Width = 94
    Height = 25
    Caption = 'Pago Caja Chica'
    TabOrder = 4
    Visible = False
    OnClick = Button3Click
  end
  object DBLookupComboBox2: TDBLookupComboBox
    Left = 104
    Top = 402
    Width = 145
    Height = 21
    KeyField = 'Id_TipoPago'
    ListField = 'Descripcion'
    ListSource = DataSource2
    TabOrder = 5
    Visible = False
  end
  object Panel1: TPanel
    Left = 153
    Top = 81
    Width = 457
    Height = 366
    BevelInner = bvRaised
    BevelOuter = bvNone
    BevelWidth = 4
    BorderWidth = 1
    TabOrder = 6
    Visible = False
    object GroupBox2: TGroupBox
      Left = 20
      Top = 23
      Width = 417
      Height = 336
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
        Top = 251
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
        Left = 224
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
      object Label15: TLabel
        Left = 9
        Top = 161
        Width = 31
        Height = 13
        Caption = 'Banco'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label16: TLabel
        Left = 217
        Top = 161
        Width = 74
        Height = 13
        Caption = 'Numero Cuenta'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label17: TLabel
        Left = 217
        Top = 203
        Width = 58
        Height = 13
        Caption = 'Fecha Pago'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label18: TLabel
        Left = 11
        Top = 204
        Width = 182
        Height = 13
        Caption = 'Documento / Numero de transferencia'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Grabar: TcxButton
        Left = 56
        Top = 296
        Width = 89
        Height = 29
        Caption = 'Grabar'
        TabOrder = 7
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        OnClick = GrabarClick
      end
      object b_cancela: TcxButton
        Left = 169
        Top = 296
        Width = 81
        Height = 29
        Caption = 'Cancelar'
        TabOrder = 9
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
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
        TabOrder = 8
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
          'Caja Chica'
          'Cheque'
          'Efectivo'
          'Transferencia'
          'Tarjeta Debito'
          'Tarjeta Credito')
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
        Top = 267
        Width = 401
        Height = 21
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        MaxLength = 30
        ParentFont = False
        TabOrder = 6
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
        TabOrder = 10
      end
      object txt_numfactura: TEdit
        Left = 8
        Top = 40
        Width = 210
        Height = 21
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 11
      end
      object txt_fechafactura: TEdit
        Left = 225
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
        TabOrder = 12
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
        TabOrder = 13
      end
      object banco: TEdit
        Left = 8
        Top = 176
        Width = 192
        Height = 24
        MaxLength = 30
        TabOrder = 2
      end
      object cuenta: TEdit
        Left = 217
        Top = 176
        Width = 192
        Height = 24
        MaxLength = 30
        TabOrder = 3
      end
      object fecha_pago: TDateTimePicker
        Left = 217
        Top = 223
        Width = 117
        Height = 21
        Date = 43199.000000000000000000
        Time = 0.705692048606579200
        TabOrder = 5
      end
      object transferencia: TEdit
        Left = 9
        Top = 223
        Width = 192
        Height = 24
        MaxLength = 30
        TabOrder = 4
      end
      object Btnimpirmir: TcxButton
        Left = 264
        Top = 296
        Width = 89
        Height = 29
        Caption = 'Imprimir'
        TabOrder = 14
        Visible = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        OnClick = BtnimpirmirClick
      end
    end
  end
  object PagoFacturas: TcxButton
    Left = 391
    Top = 512
    Width = 94
    Height = 25
    Caption = 'Pago Facturas'
    TabOrder = 7
    OnClick = PagoFacturasClick
  end
  object GridTmp: TStringGrid
    Left = 640
    Top = 230
    Width = 136
    Height = 111
    Enabled = False
    FixedCols = 0
    RowCount = 2
    TabOrder = 8
    Visible = False
  end
  object DataSource1: TDataSource
    DataSet = qSS_prov
    Left = 208
    Top = 396
  end
  object DataSource2: TDataSource
    DataSet = qSS_Query2
    Left = 431
    Top = 13
  end
  object PopupMenu1: TPopupMenu
    Left = 40
    Top = 337
    object PagoAdministrativo1: TMenuItem
      Caption = 'Pago administrativo'
      OnClick = PagoAdministrativo1Click
    end
    object Pagoporcajachica1: TMenuItem
      Caption = 'Pago por caja chica'
      OnClick = Pagoporcajachica1Click
    end
  end
  object qSS_Query2: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select * from tipo_pago where factor=9 order by descripcion')
    Left = 536
    Top = 8
    object qSS_Query2valor1: TFloatField
      FieldName = 'valor1'
    end
    object qSS_Query2ID_TIPOPAGO: TIntegerField
      FieldName = 'ID_TIPOPAGO'
    end
    object qSS_Query2nombre: TWideStringField
      FieldName = 'nombre'
      Size = 200
    end
    object qSS_Query2DESCRIPCION: TWideStringField
      FieldName = 'DESCRIPCION'
      Size = 200
    end
    object qSS_Query2VALOR: TFloatField
      FieldName = 'VALOR'
    end
    object qSS_Query2PRIORIDAD: TIntegerField
      FieldName = 'PRIORIDAD'
    end
    object qSS_Query2FACTOR: TSmallintField
      FieldName = 'FACTOR'
    end
    object qSS_Query2ID_PROPINA: TIntegerField
      FieldName = 'ID_PROPINA'
    end
    object qSS_Query2ID_FISCAL: TIntegerField
      FieldName = 'ID_FISCAL'
    end
    object qSS_Query2TRIBUTA_DOBLE: TIntegerField
      FieldName = 'TRIBUTA_DOBLE'
    end
    object qSS_Query2PAGA_PROPINA: TIntegerField
      FieldName = 'PAGA_PROPINA'
    end
    object qSS_Query2PROPINA_LIBRE: TIntegerField
      FieldName = 'PROPINA_LIBRE'
    end
    object qSS_Query2FACTOR_EXTRA: TIntegerField
      FieldName = 'FACTOR_EXTRA'
    end
    object qSS_Query2SUBIDA_CLOUD: TIntegerField
      FieldName = 'SUBIDA_CLOUD'
    end
    object qSS_Query2ELIMINADO: TIntegerField
      FieldName = 'ELIMINADO'
    end
    object qSS_Query2IMPRIME_COMENTARIO: TIntegerField
      FieldName = 'IMPRIME_COMENTARIO'
    end
    object qSS_Query2USA_API_FUNCIONARIOS: TIntegerField
      FieldName = 'USA_API_FUNCIONARIOS'
    end
  end
  object qSS_Query1: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select * '
      'from factura f, proveedor p '
      'where'
      'f.id_proveedor=p.id_proveedor'
      'order by fecha,p.nombre')
    Left = 8
    Top = 120
    object qSS_Query1ID_FACTURA: TAutoIncField
      FieldName = 'ID_FACTURA'
      ReadOnly = True
    end
    object qSS_Query1NFACTURA: TWideStringField
      FieldName = 'NFACTURA'
    end
    object qSS_Query1ID_PROVEEDOR: TIntegerField
      FieldName = 'ID_PROVEEDOR'
    end
    object qSS_Query1FECHA: TDateField
      FieldName = 'FECHA'
    end
    object qSS_Query1TOTAL: TFloatField
      FieldName = 'TOTAL'
    end
    object qSS_Query1OBSERVACION: TWideStringField
      FieldName = 'OBSERVACION'
      Size = 10
    end
    object qSS_Query1OBSERVACIONUSUARIO: TWideStringField
      FieldName = 'OBSERVACIONUSUARIO'
      Size = 90
    end
    object qSS_Query1IMP1: TFloatField
      FieldName = 'IMP1'
    end
    object qSS_Query1IMP2: TFloatField
      FieldName = 'IMP2'
    end
    object qSS_Query1PAGADO: TIntegerField
      FieldName = 'PAGADO'
    end
    object qSS_Query1COMENTARIO: TWideStringField
      FieldName = 'COMENTARIO'
      Size = 30
    end
    object qSS_Query1tipopago: TWideStringField
      FieldName = 'tipopago'
      Size = 30
    end
    object qSS_Query1ID_MOV: TIntegerField
      FieldName = 'ID_MOV'
    end
    object qSS_Query1Fecha_Sistema: TDateField
      FieldName = 'Fecha_Sistema'
    end
    object qSS_Query1DESC_PORCENT: TIntegerField
      FieldName = 'DESC_PORCENT'
    end
    object qSS_Query1desc_monto: TBCDField
      FieldName = 'desc_monto'
      Precision = 12
      Size = 2
    end
    object qSS_Query1RECARGO_PORCENT: TIntegerField
      FieldName = 'RECARGO_PORCENT'
    end
    object qSS_Query1recargo_monto: TBCDField
      FieldName = 'recargo_monto'
      Precision = 12
      Size = 2
    end
    object qSS_Query1FECHA_VENCIMIENTO: TDateField
      FieldName = 'FECHA_VENCIMIENTO'
    end
    object qSS_Query1ID_CLASIFICACIONCOMPRA: TIntegerField
      FieldName = 'ID_CLASIFICACIONCOMPRA'
    end
    object qSS_Query1ID_ORDEN: TIntegerField
      FieldName = 'ID_ORDEN'
    end
    object qSS_Query1ID_FACTURACENTRALIZADOR: TIntegerField
      FieldName = 'ID_FACTURACENTRALIZADOR'
    end
    object qSS_Query1ESTADOCENTRALIZADOR: TWideStringField
      FieldName = 'ESTADOCENTRALIZADOR'
      FixedChar = True
      Size = 1
    end
    object qSS_Query1SUBIDA_CLOUD: TIntegerField
      FieldName = 'SUBIDA_CLOUD'
    end
    object qSS_Query1banco: TWideStringField
      FieldName = 'banco'
      Size = 30
    end
    object qSS_Query1numero_cuenta: TWideStringField
      FieldName = 'numero_cuenta'
      Size = 30
    end
    object qSS_Query1numero_documento: TWideStringField
      FieldName = 'numero_documento'
      Size = 30
    end
    object qSS_Query1fecha_pago: TDateField
      FieldName = 'fecha_pago'
    end
    object qSS_Query1totalflete: TBCDField
      FieldName = 'totalflete'
      Precision = 11
      Size = 2
    end
    object qSS_Query1reduce_imp: TIntegerField
      FieldName = 'reduce_imp'
    end
    object qSS_Query1id_proveedor_1: TAutoIncField
      FieldName = 'id_proveedor_1'
      ReadOnly = True
    end
    object qSS_Query1RUT: TIntegerField
      FieldName = 'RUT'
    end
    object qSS_Query1DV: TWideStringField
      FieldName = 'DV'
      FixedChar = True
      Size = 1
    end
    object qSS_Query1NOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Size = 200
    end
    object qSS_Query1GIRO: TWideStringField
      FieldName = 'GIRO'
      Size = 200
    end
    object qSS_Query1DIRECCION: TWideStringField
      FieldName = 'DIRECCION'
      Size = 200
    end
    object qSS_Query1COMUNA: TWideStringField
      FieldName = 'COMUNA'
      Size = 60
    end
    object qSS_Query1CIUDAD: TWideStringField
      FieldName = 'CIUDAD'
      Size = 60
    end
    object qSS_Query1TELEFONO_OP1: TWideStringField
      FieldName = 'TELEFONO_OP1'
      Size = 15
    end
    object qSS_Query1TELEFONO_OP2: TWideStringField
      FieldName = 'TELEFONO_OP2'
      Size = 15
    end
    object qSS_Query1FECHA_INGRESO: TWideStringField
      FieldName = 'FECHA_INGRESO'
      Size = 10
    end
    object qSS_Query1FECHA_MOD: TDateField
      FieldName = 'FECHA_MOD'
    end
    object qSS_Query1id_local: TIntegerField
      FieldName = 'id_local'
    end
    object qSS_Query1SUBIDA_CLOUD_1: TIntegerField
      FieldName = 'SUBIDA_CLOUD_1'
    end
  end
  object qSS_prov: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select * from proveedor order by nombre')
    Left = 257
    Top = 393
    object qSS_provid_proveedor: TAutoIncField
      FieldName = 'id_proveedor'
      ReadOnly = True
    end
    object qSS_provRUT: TIntegerField
      FieldName = 'RUT'
    end
    object qSS_provDV: TWideStringField
      FieldName = 'DV'
      FixedChar = True
      Size = 1
    end
    object qSS_provNOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Size = 200
    end
    object qSS_provGIRO: TWideStringField
      FieldName = 'GIRO'
      Size = 200
    end
    object qSS_provDIRECCION: TWideStringField
      FieldName = 'DIRECCION'
      Size = 200
    end
    object qSS_provCOMUNA: TWideStringField
      FieldName = 'COMUNA'
      Size = 60
    end
    object qSS_provCIUDAD: TWideStringField
      FieldName = 'CIUDAD'
      Size = 60
    end
    object qSS_provTELEFONO_OP1: TWideStringField
      FieldName = 'TELEFONO_OP1'
      Size = 15
    end
    object qSS_provTELEFONO_OP2: TWideStringField
      FieldName = 'TELEFONO_OP2'
      Size = 15
    end
    object qSS_provFECHA_INGRESO: TWideStringField
      FieldName = 'FECHA_INGRESO'
      Size = 10
    end
    object qSS_provFECHA_MOD: TDateField
      FieldName = 'FECHA_MOD'
    end
    object qSS_provid_local: TIntegerField
      FieldName = 'id_local'
    end
    object qSS_provSUBIDA_CLOUD: TIntegerField
      FieldName = 'SUBIDA_CLOUD'
    end
  end
end
