object FrmFiltroTipoPagoXTipoVenta: TFrmFiltroTipoPagoXTipoVenta
  Left = 0
  Top = 0
  Caption = 'Filtro Formas de Pago X Tipo de Venta'
  ClientHeight = 266
  ClientWidth = 488
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Panel3: TPanel
    Left = 2
    Top = 3
    Width = 479
    Height = 70
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 320
      Top = 13
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label2: TLabel
      Left = 322
      Top = 44
      Width = 32
      Height = 13
      Caption = 'Hasta:'
    end
    object Label5: TLabel
      Left = 16
      Top = 30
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
      Left = 360
      Top = 8
      Width = 113
      Height = 25
      Date = 36411.512032060190000000
      Time = 36411.512032060190000000
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 360
      Top = 39
      Width = 113
      Height = 25
      Date = 36411.512065046300000000
      Time = 36411.512065046300000000
      TabOrder = 1
    end
    object chk_fecha: TCheckBox
      Left = 16
      Top = 14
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
  object Panel1: TPanel
    Left = 2
    Top = 79
    Width = 479
    Height = 61
    BevelInner = bvLowered
    TabOrder = 1
    object Label3: TLabel
      Left = 16
      Top = 30
      Width = 135
      Height = 13
      Caption = 'Seleccione la forma de pago'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_FormaPago: TCheckBox
      Left = 16
      Top = 14
      Width = 135
      Height = 17
      Caption = 'Por Forma Pago'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_FormaPagoClick
    end
    object cbx_FormaPago: TDBLookupComboBox
      Left = 192
      Top = 20
      Width = 273
      Height = 21
      Enabled = False
      KeyField = 'id_tipopago'
      ListField = 'nombre'
      ListSource = DataSource1
      TabOrder = 1
    end
  end
  object Panel2: TPanel
    Left = 2
    Top = 146
    Width = 479
    Height = 61
    BevelInner = bvLowered
    TabOrder = 2
    Visible = False
    object Label4: TLabel
      Left = 16
      Top = 30
      Width = 135
      Height = 13
      Caption = 'Seleccione la forma de pago'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_TipoVenta: TCheckBox
      Left = 16
      Top = 14
      Width = 145
      Height = 17
      Caption = 'Por Tipo Venta'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_TipoVentaClick
    end
    object cbx_TipoVenta: TComboBox
      Left = 192
      Top = 20
      Width = 273
      Height = 21
      Style = csDropDownList
      Enabled = False
      TabOrder = 1
      Items.Strings = (
        'AUTOSERVICIO'
        'DELIVERY'
        'SALON'
        'VENTADIRECTA')
    end
  end
  object Button1: TButton
    Left = 88
    Top = 223
    Width = 105
    Height = 33
    Caption = 'Procesar'
    TabOrder = 3
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 266
    Top = 223
    Width = 104
    Height = 33
    Caption = 'Salir'
    TabOrder = 4
    OnClick = Button2Click
  end
  object Query1: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'select id_tipopago,nombre  from tipo_pago where id_tipopago < 60' +
        '00'
      'order by id_tipopago')
    Left = 226
    Top = 116
  end
  object DataSource1: TDataSource
    DataSet = Query1
    Left = 266
    Top = 125
  end
  object Query2: TQuery
    DatabaseName = 'bdpos'
    Left = 384
    Top = 215
  end
  object Query3: TQuery
    DatabaseName = 'bdpos'
    Left = 432
    Top = 215
  end
end
