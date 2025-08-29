object frmeRanchosDiarios: TfrmeRanchosDiarios
  Left = 307
  Top = 187
  Caption = 'Ranchos Diarios'
  ClientHeight = 317
  ClientWidth = 422
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnShow = FormShow
  TextHeight = 13
  object Label3: TLabel
    Left = 10
    Top = 10
    Width = 16
    Height = 14
    Caption = 'D'#237'a'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object Label1: TLabel
    Left = 10
    Top = 75
    Width = 153
    Height = 14
    Caption = 'Cantidad Ranchos Normales:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object Label4: TLabel
    Left = 10
    Top = 115
    Width = 173
    Height = 14
    Caption = 'Cantidad Ranchos Hipocaloricos:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object Label5: TLabel
    Left = 10
    Top = 150
    Width = 144
    Height = 14
    Caption = 'Total Ranchos, para el d'#237'a:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
  end
  object Salir: TcxButton
    Left = 285
    Top = 265
    Width = 75
    Height = 25
    Caption = '&Salir'
    TabOrder = 1
    OnClick = SalirClick
  end
  object Grabar: TcxButton
    Left = 90
    Top = 265
    Width = 75
    Height = 25
    Caption = '&Aceptar'
    TabOrder = 0
    OnClick = GrabarClick
  end
  object Fecha: TDateTimePicker
    Left = 322
    Top = 32
    Width = 82
    Height = 21
    Date = 36525.000000000000000000
    Time = 0.876870833330031000
    TabOrder = 2
    Visible = False
  end
  object canrranchosnorm: TEdit
    Left = 196
    Top = 72
    Width = 73
    Height = 21
    CharCase = ecUpperCase
    MaxLength = 20
    ReadOnly = True
    TabOrder = 3
  end
  object cantranchoshipo: TEdit
    Left = 196
    Top = 111
    Width = 73
    Height = 21
    CharCase = ecUpperCase
    MaxLength = 20
    ReadOnly = True
    TabOrder = 4
  end
  object totalranchos: TEdit
    Left = 196
    Top = 147
    Width = 73
    Height = 21
    CharCase = ecUpperCase
    MaxLength = 20
    ReadOnly = True
    TabOrder = 5
  end
  object Button1: TcxButton
    Left = 187
    Top = 265
    Width = 75
    Height = 25
    Caption = '&Imprimir'
    TabOrder = 6
    OnClick = Button1Click
  end
  object cbxdias: TComboBox
    Left = 8
    Top = 30
    Width = 175
    Height = 21
    TabOrder = 7
    OnChange = cbxdiasChange
    Items.Strings = (
      'LUNES'
      'MARTES'
      'MIERCOLES'
      'JUEVES'
      'VIERNES'
      'SABADO'
      'DOMINGO')
  end
  object Qryvalores: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    Left = 325
    Top = 144
  end
  object DataSource1: TDataSource
    DataSet = Qryvalores
    Left = 320
    Top = 80
  end
end
