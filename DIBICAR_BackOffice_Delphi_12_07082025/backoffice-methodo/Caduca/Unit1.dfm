object Form1: TForm1
  Left = 192
  Top = 107
  Width = 485
  Height = 159
  Caption = 'Reactivación de Licencia'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 32
    Top = 64
    Width = 64
    Height = 13
    Caption = 'Caducará en '
  end
  object Label2: TLabel
    Left = 32
    Top = 16
    Width = 107
    Height = 13
    Caption = 'Código de caducación'
  end
  object Label3: TLabel
    Left = 288
    Top = 64
    Width = 109
    Height = 13
    Caption = 'Código de reactivación'
  end
  object Edit1: TEdit
    Left = 32
    Top = 32
    Width = 121
    Height = 21
    TabOrder = 0
    Text = '428601'
  end
  object Button1: TButton
    Left = 160
    Top = 80
    Width = 105
    Height = 25
    Caption = 'Generar >>'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Edit2: TEdit
    Left = 288
    Top = 80
    Width = 161
    Height = 21
    TabOrder = 2
  end
  object Button2: TButton
    Left = 288
    Top = 32
    Width = 89
    Height = 25
    Caption = 'Button2'
    TabOrder = 3
    Visible = False
    OnClick = Button2Click
  end
  object Edit3: TEdit
    Left = 264
    Top = 0
    Width = 113
    Height = 21
    TabOrder = 4
    Text = 'Edit3'
    Visible = False
  end
  object cbx_dias: TComboBox
    Left = 32
    Top = 80
    Width = 105
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 5
    Items.Strings = (
      '0030  1 mes'
      '0060  2 meses'
      '0090  3 meses'
      '0120  4 meses'
      '0150  5 meses'
      '0180  6 meses'
      '0210  7 meses'
      '0240  8 meses'
      '0270  9 meses'
      '0300  10 meses'
      '0330  11 meses'
      '0360  1 año'
      '0540  1 año y medio'
      '0720  2 años'
      '1080  3 años'
      '1440  4 años'
      '3600  10 años'
      '7200  20 años')
  end
end
