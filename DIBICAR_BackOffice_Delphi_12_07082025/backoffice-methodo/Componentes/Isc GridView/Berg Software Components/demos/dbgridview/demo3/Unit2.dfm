object Form2: TForm2
  Left = 349
  Top = 242
  BorderStyle = bsDialog
  Caption = 'Connect'
  ClientHeight = 225
  ClientWidth = 355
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
    Left = 8
    Top = 8
    Width = 43
    Height = 13
    Caption = 'Protocol:'
  end
  object Label2: TLabel
    Left = 8
    Top = 72
    Width = 50
    Height = 13
    Caption = 'Database:'
  end
  object Label3: TLabel
    Left = 8
    Top = 40
    Width = 26
    Height = 13
    Caption = 'Host:'
  end
  object Label4: TLabel
    Left = 212
    Top = 40
    Width = 24
    Height = 13
    Caption = 'Port:'
  end
  object Label6: TLabel
    Left = 8
    Top = 136
    Width = 50
    Height = 13
    Caption = 'Password:'
  end
  object Label5: TLabel
    Left = 8
    Top = 104
    Width = 26
    Height = 13
    Caption = 'User:'
  end
  object ComboBox1: TComboBox
    Left = 72
    Top = 8
    Width = 121
    Height = 21
    ItemHeight = 13
    ItemIndex = 1
    TabOrder = 0
    Text = 'mysql'
    Items.Strings = (
      'ado'
      'mysql')
  end
  object Edit1: TEdit
    Left = 72
    Top = 72
    Width = 121
    Height = 21
    TabOrder = 3
    Text = 'sample'
  end
  object Edit2: TEdit
    Left = 72
    Top = 40
    Width = 121
    Height = 21
    TabOrder = 1
  end
  object Edit3: TEdit
    Left = 260
    Top = 40
    Width = 53
    Height = 21
    TabOrder = 2
    Text = '3306'
  end
  object Edit5: TEdit
    Left = 72
    Top = 136
    Width = 121
    Height = 21
    PasswordChar = '*'
    TabOrder = 5
  end
  object Edit4: TEdit
    Left = 72
    Top = 104
    Width = 121
    Height = 21
    TabOrder = 4
    Text = 'root'
  end
  object Button1: TButton
    Left = 180
    Top = 192
    Width = 75
    Height = 23
    Caption = 'OK'
    Default = True
    ModalResult = 1
    TabOrder = 6
  end
  object Button2: TButton
    Left = 268
    Top = 192
    Width = 75
    Height = 23
    Cancel = True
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 7
  end
end
