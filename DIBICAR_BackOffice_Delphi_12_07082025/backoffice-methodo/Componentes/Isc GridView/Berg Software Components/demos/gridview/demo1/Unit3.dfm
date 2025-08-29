object Form3: TForm3
  Left = 459
  Top = 245
  BorderStyle = bsDialog
  Caption = 'Search'
  ClientHeight = 71
  ClientWidth = 372
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 12
    Top = 12
    Width = 64
    Height = 13
    Caption = 'Text To Find:'
  end
  object Edit1: TEdit
    Left = 92
    Top = 8
    Width = 181
    Height = 21
    TabOrder = 0
  end
  object Button1: TButton
    Left = 288
    Top = 8
    Width = 75
    Height = 23
    Caption = 'Find Next'
    Default = True
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 288
    Top = 40
    Width = 75
    Height = 23
    Cancel = True
    Caption = 'Close'
    TabOrder = 2
    OnClick = Button2Click
  end
end
