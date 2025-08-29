object FrmPrototipoER: TFrmPrototipoER
  Left = 192
  Top = 124
  Width = 658
  Height = 361
  Caption = 'Prototipo Reporte Estado de Resultados'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Button1: TButton
    Left = 136
    Top = 144
    Width = 129
    Height = 33
    Caption = 'Ver Reporte'
    TabOrder = 0
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 344
    Top = 144
    Width = 129
    Height = 33
    Caption = 'Salir'
    TabOrder = 1
    OnClick = Button2Click
  end
  object Database1: TDatabase
    AliasName = 'bdpos'
    DatabaseName = 'BDPOS'
    LoginPrompt = False
    Params.Strings = (
      'USER=ODBC@localhost'
      'PASSWORD=hera532meth')
    SessionName = 'Default'
    Left = 24
    Top = 224
  end
end
