object Form1: TForm1
  Left = 197
  Top = 141
  Width = 544
  Height = 445
  Caption = 'Form1'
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
  object Label3: TLabel
    Left = 8
    Top = 192
    Width = 34
    Height = 13
    Caption = 'Desde:'
  end
  object Label4: TLabel
    Left = 117
    Top = 192
    Width = 29
    Height = 13
    Caption = 'hasta:'
  end
  object Label5: TLabel
    Left = 224
    Top = 192
    Width = 57
    Height = 13
    Caption = 'campo llave'
  end
  object Gauge1: TGauge
    Left = 8
    Top = 213
    Width = 521
    Height = 20
    ForeColor = clBlue
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlue
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    Progress = 0
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 2
    Width = 521
    Height = 183
    Caption = 'Origen'
    TabOrder = 0
    object Label1: TLabel
      Left = 144
      Top = 160
      Width = 30
      Height = 13
      Caption = 'Tabla:'
    end
    object Label6: TLabel
      Left = 8
      Top = 160
      Width = 15
      Height = 13
      Caption = 'BD'
    end
    object DBGrid1: TDBGrid
      Left = 7
      Top = 16
      Width = 505
      Height = 137
      DataSource = DataSource1
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
    end
    object tablaorigen: TEdit
      Left = 176
      Top = 156
      Width = 121
      Height = 21
      TabOrder = 1
    end
    object Abrirorigen: TButton
      Left = 304
      Top = 155
      Width = 75
      Height = 23
      Caption = 'Abrir'
      TabOrder = 2
      OnClick = AbrirorigenClick
    end
    object BD: TEdit
      Left = 33
      Top = 156
      Width = 108
      Height = 20
      TabOrder = 3
    end
  end
  object GroupBox2: TGroupBox
    Left = 8
    Top = 238
    Width = 521
    Height = 174
    Caption = 'Destino'
    TabOrder = 1
    object Label2: TLabel
      Left = 152
      Top = 152
      Width = 30
      Height = 13
      Caption = 'Tabla:'
    end
    object Label7: TLabel
      Left = 8
      Top = 152
      Width = 15
      Height = 17
      Caption = 'BD'
    end
    object DBGrid2: TDBGrid
      Left = 7
      Top = 16
      Width = 505
      Height = 129
      DataSource = DataSource2
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
    end
    object tabladestino: TEdit
      Left = 184
      Top = 148
      Width = 121
      Height = 21
      TabOrder = 1
    end
    object Abrirdestino: TButton
      Left = 312
      Top = 148
      Width = 75
      Height = 22
      Caption = 'Abrir'
      TabOrder = 2
      OnClick = AbrirdestinoClick
    end
    object Button2: TButton
      Left = 424
      Top = 146
      Width = 75
      Height = 25
      Caption = 'Salir'
      TabOrder = 3
      OnClick = Button2Click
    end
    object bddestino: TEdit
      Left = 37
      Top = 148
      Width = 108
      Height = 21
      TabOrder = 4
    end
  end
  object Copiar: TButton
    Left = 475
    Top = 188
    Width = 54
    Height = 20
    Caption = 'Copiar'
    TabOrder = 2
    OnClick = CopiarClick
  end
  object Edit1: TEdit
    Left = 44
    Top = 187
    Width = 65
    Height = 21
    TabOrder = 3
  end
  object Edit2: TEdit
    Left = 153
    Top = 187
    Width = 65
    Height = 21
    TabOrder = 4
  end
  object Button1: TButton
    Left = 388
    Top = 188
    Width = 78
    Height = 20
    Caption = 'Equivalencias'
    TabOrder = 5
    OnClick = Button1Click
  end
  object ComboBox1: TComboBox
    Left = 288
    Top = 189
    Width = 97
    Height = 21
    ItemHeight = 13
    TabOrder = 6
  end
  object origen: TTable
    DatabaseName = 'BDXORIGEN'
    Left = 416
    Top = 114
  end
  object destino: TTable
    DatabaseName = 'BDXDestino'
    Left = 416
    Top = 344
  end
  object DataSource1: TDataSource
    DataSet = origen
    Left = 456
    Top = 114
  end
  object DataSource2: TDataSource
    DataSet = destino
    Left = 456
    Top = 344
  end
end
