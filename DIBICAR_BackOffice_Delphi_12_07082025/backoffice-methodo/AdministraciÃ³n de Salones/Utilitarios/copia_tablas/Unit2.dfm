object Form2: TForm2
  Left = 229
  Top = 160
  Width = 544
  Height = 375
  Caption = 'Form2'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnActivate = FormActivate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 296
    Top = 8
    Width = 34
    Height = 13
    Caption = 'destino'
  end
  object Label2: TLabel
    Left = 40
    Top = 8
    Width = 29
    Height = 13
    Caption = 'origen'
  end
  object ListBox1: TListBox
    Left = 40
    Top = 24
    Width = 161
    Height = 241
    ItemHeight = 13
    TabOrder = 0
  end
  object ListBox2: TListBox
    Left = 296
    Top = 24
    Width = 161
    Height = 241
    ItemHeight = 13
    TabOrder = 1
  end
  object Button1: TButton
    Left = 213
    Top = 53
    Width = 75
    Height = 25
    Caption = 'asociar uno'
    TabOrder = 2
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 400
    Top = 312
    Width = 75
    Height = 25
    Caption = 'Salir'
    TabOrder = 3
    OnClick = Button2Click
  end
  object StringGrid1: TStringGrid
    Left = 40
    Top = 272
    Width = 320
    Height = 73
    ColCount = 2
    DefaultRowHeight = 20
    FixedCols = 0
    RowCount = 2
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goEditing]
    TabOrder = 4
    ColWidths = (
      143
      137)
  end
  object Button3: TButton
    Left = 213
    Top = 85
    Width = 75
    Height = 25
    Caption = 'asociar todo'
    TabOrder = 5
    OnClick = Button3Click
  end
  object Button4: TButton
    Left = 213
    Top = 117
    Width = 75
    Height = 25
    Caption = 'limpiar'
    TabOrder = 6
    OnClick = Button4Click
  end
end
