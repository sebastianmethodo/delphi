object FrmFiltroVoucherTransbank: TFrmFiltroVoucherTransbank
  Left = 0
  Top = 0
  Caption = 'Filtro Registros Voucher Transbank'
  ClientHeight = 227
  ClientWidth = 414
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
    Left = 3
    Top = 3
    Width = 401
    Height = 74
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 215
      Top = 15
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label2: TLabel
      Left = 215
      Top = 45
      Width = 32
      Height = 13
      Caption = 'Hasta:'
    end
    object Label5: TLabel
      Left = 10
      Top = 51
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
    object desde: TDateTimePicker
      Left = 253
      Top = 10
      Width = 124
      Height = 25
      Date = 36411.462368981500000000
      Time = 36411.462368981500000000
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 253
      Top = 40
      Width = 124
      Height = 25
      Date = 36411.463322569400000000
      Time = 36411.463322569400000000
      TabOrder = 1
      OnExit = hastaExit
    end
    object chk_fechas: TCheckBox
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
  object Panel2: TPanel
    Left = 3
    Top = 83
    Width = 401
    Height = 70
    BevelInner = bvLowered
    TabOrder = 1
    object Label4: TLabel
      Left = 251
      Top = 21
      Width = 126
      Height = 13
      Caption = 'Seleccione el tipo de pago'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object cbx_tipopago: TDBLookupComboBox
      Left = 144
      Top = 38
      Width = 233
      Height = 21
      Enabled = False
      KeyField = 'id_tipopago'
      ListField = 'nombre'
      ListSource = DS_TipoPago
      TabOrder = 0
    end
    object chk_tipopago: TCheckBox
      Left = 8
      Top = 8
      Width = 137
      Height = 17
      Caption = 'Por Tipo de Pago'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = chk_tipopagoClick
    end
  end
  object Hola: TButton
    Left = 297
    Top = 178
    Width = 75
    Height = 28
    Caption = 'Ayuda'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    OnClick = HolaClick
  end
  object Button2: TButton
    Left = 175
    Top = 178
    Width = 75
    Height = 28
    Caption = '&Salir'
    TabOrder = 3
    OnClick = Button2Click
  end
  object Button1: TButton
    Left = 52
    Top = 178
    Width = 75
    Height = 28
    Caption = '&Procesar'
    TabOrder = 4
    OnClick = Button1Click
  end
  object DS_TipoPago: TDataSource
    DataSet = qTipoPago
    Left = 35
    Top = 115
  end
  object qTipoPago: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'select id_tipopago, nombre from tipo_pago where id_tipopago>=300' +
        '0 and id_tipopago<=3999')
    Left = 91
    Top = 115
  end
end
