object Form1: TForm1
  Left = 192
  Top = 133
  Width = 696
  Height = 480
  Caption = 'Form1'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object DBGrid1: TDBGrid
    Left = 80
    Top = 184
    Width = 513
    Height = 153
    DataSource = DataSource1
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
  end
  object BitBtn1: TBitBtn
    Left = 176
    Top = 384
    Width = 75
    Height = 25
    Caption = 'BitBtn1'
    TabOrder = 1
    OnClick = BitBtn1Click
  end
  object Session1: TSession
    Active = True
    PrivateDir = '\\ABARRIOS\OSORNO'
    SessionName = 's'
    SQLHourGlass = False
    Left = 112
    Top = 72
  end
  object Table1: TTable
    Active = True
    DatabaseName = 'BDPOS'
    TableName = 'Operador.DB'
    Left = 216
    Top = 136
  end
  object DataSource1: TDataSource
    DataSet = Table1
    Left = 24
    Top = 112
  end
end
