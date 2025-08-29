object FrmRptFiltroReferenciaDTE: TFrmRptFiltroReferenciaDTE
  Left = 0
  Top = 0
  Caption = 'Filtro Reporte DTE Emitidos'
  ClientHeight = 636
  ClientWidth = 432
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 2
    Top = 80
    Width = 423
    Height = 70
    BevelInner = bvLowered
    TabOrder = 0
    object Label3: TLabel
      Left = 11
      Top = 49
      Width = 161
      Height = 13
      Caption = 'Seleccione el cliente de su inter'#233's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_cliente: TCheckBox
      Left = 11
      Top = 8
      Width = 161
      Height = 17
      Caption = 'Por Cliente'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_clienteClick
    end
    object cbx_clientes: TDBLookupComboBox
      Left = 111
      Top = 22
      Width = 290
      Height = 21
      Enabled = False
      KeyField = 'id_cliente'
      ListField = 'nombre'
      ListSource = dsCliente
      TabOrder = 1
    end
  end
  object Panel9: TPanel
    Left = 2
    Top = 544
    Width = 423
    Height = 37
    BevelInner = bvLowered
    TabOrder = 1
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
  object Panel2: TPanel
    Left = 2
    Top = 156
    Width = 423
    Height = 70
    BevelInner = bvLowered
    TabOrder = 2
    object Label4: TLabel
      Left = 11
      Top = 49
      Width = 150
      Height = 13
      Caption = 'Seleccione la caja de su inter'#233's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_caja: TCheckBox
      Left = 8
      Top = 8
      Width = 137
      Height = 17
      Caption = 'Por Caja'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_cajaClick
    end
    object cbx_caja: TComboBox
      Left = 200
      Top = 24
      Width = 201
      Height = 22
      Style = csOwnerDrawFixed
      Enabled = False
      TabOrder = 1
    end
  end
  object Button1: TButton
    Left = 113
    Top = 597
    Width = 75
    Height = 28
    Caption = '&Procesar'
    TabOrder = 3
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 246
    Top = 597
    Width = 75
    Height = 28
    Caption = '&Salir'
    TabOrder = 4
    OnClick = Button2Click
  end
  object Panel3: TPanel
    Left = 3
    Top = 4
    Width = 422
    Height = 70
    BevelInner = bvLowered
    TabOrder = 5
    object Label1: TLabel
      Left = 222
      Top = 14
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label2: TLabel
      Left = 222
      Top = 45
      Width = 32
      Height = 13
      Caption = 'Hasta:'
    end
    object Label5: TLabel
      Left = 10
      Top = 51
      Width = 146
      Height = 13
      Caption = 'Seleccione la fecha de ingreso'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object desde: TDateTimePicker
      Left = 264
      Top = 9
      Width = 136
      Height = 25
      Date = 36411.462368981500000000
      Time = 36411.462368981500000000
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 264
      Top = 40
      Width = 136
      Height = 25
      Date = 36411.463322569400000000
      Time = 36411.463322569400000000
      TabOrder = 1
      OnExit = hastaExit
    end
    object chk_fecha: TCheckBox
      Left = 8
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
  object Panel4: TPanel
    Left = 2
    Top = 232
    Width = 423
    Height = 70
    BevelInner = bvLowered
    TabOrder = 6
    object Label6: TLabel
      Left = 11
      Top = 49
      Width = 177
      Height = 13
      Caption = 'Seleccione la referencia de su inter'#233's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_referencia: TCheckBox
      Left = 8
      Top = 8
      Width = 137
      Height = 17
      Caption = 'Por Referencia'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_referenciaClick
    end
    object cbx_referencia: TComboBox
      Left = 200
      Top = 24
      Width = 201
      Height = 22
      Style = csOwnerDrawFixed
      Enabled = False
      TabOrder = 1
    end
  end
  object Panel5: TPanel
    Left = 2
    Top = 385
    Width = 423
    Height = 70
    BevelInner = bvLowered
    TabOrder = 7
    object Label7: TLabel
      Left = 11
      Top = 49
      Width = 187
      Height = 13
      Caption = 'Seleccione el tipo de DTE de su inter'#233's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_dte: TCheckBox
      Left = 8
      Top = 8
      Width = 137
      Height = 17
      Caption = 'Por Tipos de DTE'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_dteClick
    end
    object cbx_TipoDte: TComboBox
      Left = 216
      Top = 24
      Width = 185
      Height = 22
      Style = csOwnerDrawFixed
      Enabled = False
      TabOrder = 1
      Items.Strings = (
        'BOLETA'
        'FACTURA'
        'GUIA'
        'NOTA CREDITO')
    end
  end
  object Panel6: TPanel
    Left = 2
    Top = 461
    Width = 423
    Height = 70
    BevelInner = bvLowered
    TabOrder = 8
    object Label8: TLabel
      Left = 11
      Top = 49
      Width = 118
      Height = 13
      Caption = 'Ingrese el rango de folios'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_rango: TCheckBox
      Left = 8
      Top = 8
      Width = 137
      Height = 17
      Caption = 'Por Rango de Folios'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_rangoClick
    end
    object Txt_Desde: TEdit
      Left = 167
      Top = 24
      Width = 88
      Height = 21
      Enabled = False
      TabOrder = 1
      Text = 'Txt_Desde'
      OnKeyPress = Txt_DesdeKeyPress
    end
    object Txt_Hasta: TEdit
      Left = 312
      Top = 24
      Width = 89
      Height = 21
      Enabled = False
      TabOrder = 2
      Text = 'Txt_Hasta'
      OnKeyPress = Txt_HastaKeyPress
    end
  end
  object Panel7: TPanel
    Left = 2
    Top = 308
    Width = 423
    Height = 70
    BevelInner = bvLowered
    TabOrder = 9
    object Label9: TLabel
      Left = 11
      Top = 49
      Width = 200
      Height = 13
      Caption = 'Seleccione el medio de pago de su inter'#233's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_modo_pago: TCheckBox
      Left = 8
      Top = 8
      Width = 137
      Height = 17
      Caption = 'Por Modo de Pago'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_modo_pagoClick
    end
    object cbx_modo_pago: TComboBox
      Left = 256
      Top = 24
      Width = 145
      Height = 22
      Style = csOwnerDrawFixed
      Enabled = False
      TabOrder = 1
      Items.Strings = (
        'CREDITO'
        'CONTADO')
    end
  end
  object qExcel: TQuery
    DatabaseName = 'bdpos'
    Left = 257
    Top = 553
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 342
    Top = 553
  end
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 301
    Top = 553
  end
  object dsCliente: TDataSource
    DataSet = qCliente
    Left = 440
    Top = 96
  end
  object qCliente: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'select id_cliente, nombre from clientes where activo=1 and nombr' +
        'e <> "" order by nombre ')
    Left = 496
    Top = 96
  end
  object qCaja: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'select id_tipodocto, CAST(SUBSTRING(DOCUMENTO,8) as char) as nom' +
        'bre from tipo_docto where upper(documento) LIKE "BOLETA%"')
    Left = 432
    Top = 176
  end
  object qReferencia: TQuery
    DatabaseName = 'bdpos'
    Left = 440
    Top = 248
  end
  object Q1: TQuery
    DatabaseName = 'bdpos'
    Left = 440
    Top = 453
  end
  object Q2: TQuery
    DatabaseName = 'bdpos'
    Left = 472
    Top = 448
  end
end
