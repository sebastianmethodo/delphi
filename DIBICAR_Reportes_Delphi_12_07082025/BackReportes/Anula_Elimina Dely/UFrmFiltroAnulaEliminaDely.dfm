object FrmFiltroAnulaEliminaDely: TFrmFiltroAnulaEliminaDely
  Left = 386
  Top = 131
  Caption = 'Filtro Anulaci'#243'n/Eliminaci'#243'n de Pedidos Delivery'
  ClientHeight = 280
  ClientWidth = 448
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
  object Button1: TButton
    Left = 103
    Top = 232
    Width = 81
    Height = 33
    Caption = 'Aceptar'
    TabOrder = 0
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 223
    Top = 232
    Width = 81
    Height = 33
    Caption = 'Cancelar'
    TabOrder = 1
    OnClick = Button2Click
  end
  object Panel3: TPanel
    Left = 8
    Top = 7
    Width = 428
    Height = 74
    BevelInner = bvLowered
    TabOrder = 2
    object Label1: TLabel
      Left = 262
      Top = 15
      Width = 34
      Height = 13
      Caption = 'Desde:'
    end
    object Label2: TLabel
      Left = 262
      Top = 45
      Width = 31
      Height = 13
      Caption = 'Hasta:'
    end
    object Label5: TLabel
      Left = 18
      Top = 27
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
      Left = 304
      Top = 10
      Width = 113
      Height = 25
      Date = 36411.512032060190000000
      Time = 36411.512032060190000000
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 304
      Top = 40
      Width = 113
      Height = 25
      Date = 36411.512065046300000000
      Time = 36411.512065046300000000
      TabOrder = 1
      OnExit = hastaExit
    end
    object chk_fechas: TCheckBox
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
  object Panel1: TPanel
    Left = 8
    Top = 87
    Width = 428
    Height = 59
    BevelInner = bvLowered
    TabOrder = 3
    object Label6: TLabel
      Left = 18
      Top = 27
      Width = 157
      Height = 13
      Caption = 'Seleccione el tipo de transacci'#243'n'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_tipo: TCheckBox
      Left = 16
      Top = 8
      Width = 145
      Height = 17
      Caption = 'Tipo de transacci'#243'n'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = chk_tipoClick
    end
    object cb_tipo: TComboBox
      Left = 272
      Top = 16
      Width = 145
      Height = 21
      Style = csDropDownList
      Enabled = False
      TabOrder = 1
      Items.Strings = (
        'Anulaci'#243'n'
        'Eliminaci'#243'n')
    end
  end
  object Panel7: TPanel
    Left = 8
    Top = 151
    Width = 428
    Height = 61
    BevelInner = bvLowered
    TabOrder = 4
    object Label9: TLabel
      Left = 16
      Top = 34
      Width = 100
      Height = 13
      Caption = 'Seleccione Operador'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object chk_operador: TCheckBox
      Left = 16
      Top = 10
      Width = 105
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
      Left = 199
      Top = 20
      Width = 217
      Height = 21
      Enabled = False
      KeyField = 'id_operador'
      ListField = 'nombre'
      ListSource = DataSource1
      TabOrder = 1
    end
  end
  object Q1: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select id_operador, nombre from operador')
    Left = 168
    Top = 159
  end
  object DataSource1: TDataSource
    DataSet = Q1
    Left = 136
    Top = 159
  end
end
