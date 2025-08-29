object Form2: TForm2
  Left = 319
  Top = 457
  BorderStyle = bsDialog
  Caption = 'Column Class'
  ClientHeight = 134
  ClientWidth = 257
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 8
    Top = 8
    Width = 29
    Height = 13
    Caption = 'Class:'
  end
  object Label2: TLabel
    Left = 8
    Top = 48
    Width = 42
    Height = 13
    Caption = 'Formula:'
  end
  object ComboBox1: TComboBox
    Left = 56
    Top = 8
    Width = 189
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 0
    Items.Strings = (
      'TCheckBoxColumn'
      'TDateColumn'
      'TImageColumn'
      'TIncrementColumn'
      'TListColumn'
      'TNumericColumn'
      'TProgressColumn'
      'TRateColumn'
      'TTextualColumn')
  end
  object Button1: TButton
    Left = 88
    Top = 104
    Width = 75
    Height = 23
    Caption = 'OK'
    Default = True
    ModalResult = 1
    TabOrder = 1
  end
  object Button2: TButton
    Left = 172
    Top = 104
    Width = 75
    Height = 23
    Cancel = True
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 2
  end
  object ComboBox2: TComboBox
    Left = 56
    Top = 48
    Width = 69
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 3
    Items.Strings = (
      'fkNone'
      'fkAverage'
      'fkMaximum'
      'fkMinimum'
      'fkSum')
  end
end
