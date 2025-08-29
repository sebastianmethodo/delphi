object Form1: TForm1
  Left = 192
  Top = 107
  BorderStyle = bsDialog
  Caption = 'Actualizar '
  ClientHeight = 180
  ClientWidth = 226
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 8
    Top = 8
    Width = 209
    Height = 89
    Alignment = taCenter
    AutoSize = False
    Caption = 
      'Actualiza los id de articulos rebajados para que puedan ser most' +
      'rados por el reporte de rebaja en la producción.'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    WordWrap = True
  end
  object Button1: TButton
    Left = 56
    Top = 104
    Width = 105
    Height = 41
    Caption = 'Actualizar'
    TabOrder = 0
    OnClick = Button1Click
  end
  object P1: TProgressBar
    Left = 0
    Top = 152
    Width = 225
    Height = 25
    Min = 0
    Max = 100
    Step = 1
    TabOrder = 1
  end
  object Q1: TQuery
    DatabaseName = 'bdpos'
    Left = 8
    Top = 88
  end
  object Database1: TDatabase
    Connected = True
    DatabaseName = 'bdpos'
    LoginPrompt = False
    SessionName = 'Default'
    Left = 8
    Top = 120
  end
  object Q2: TQuery
    DatabaseName = 'bdpos'
    Left = 8
    Top = 56
  end
end
