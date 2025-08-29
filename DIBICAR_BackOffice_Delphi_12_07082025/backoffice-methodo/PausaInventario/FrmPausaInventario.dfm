object UfrmPausaInventario: TUfrmPausaInventario
  Left = 0
  Top = 0
  AutoSize = True
  BorderIcons = []
  Caption = 'Pausa Inventario'
  ClientHeight = 209
  ClientWidth = 481
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnCreate = FormCreate
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 481
    Height = 209
    TabOrder = 0
    object Label3: TLabel
      Left = 16
      Top = 96
      Width = 60
      Height = 13
      Caption = 'Observaci'#243'n'
    end
    object Label2: TLabel
      Left = 16
      Top = 59
      Width = 99
      Height = 13
      Caption = 'Ultimo Id movimiento'
    end
    object Label1: TLabel
      Left = 16
      Top = 32
      Width = 49
      Height = 13
      Caption = 'Id Periodo'
    end
    object Label5: TLabel
      Left = 256
      Top = 59
      Width = 14
      Height = 13
      Caption = 'Fin'
      Visible = False
    end
    object Label4: TLabel
      Left = 256
      Top = 32
      Width = 25
      Height = 13
      Caption = 'Inicio'
      Visible = False
    end
    object Label6: TLabel
      Left = 16
      Top = 9
      Width = 42
      Height = 13
      Caption = 'Id Pausa'
    end
    object observacion: TEdit
      Left = 128
      Top = 93
      Width = 337
      Height = 21
      MaxLength = 240
      TabOrder = 0
    end
    object pausa: TButton
      Left = 54
      Top = 130
      Width = 131
      Height = 41
      Caption = '&Pausar Inventario'
      TabOrder = 1
      OnClick = pausaClick
    end
    object periodo: TEdit
      Left = 128
      Top = 29
      Width = 57
      Height = 21
      TabOrder = 2
    end
    object last_mov: TEdit
      Left = 128
      Top = 56
      Width = 57
      Height = 21
      TabOrder = 3
    end
    object f_inicio: TDateTimePicker
      Left = 311
      Top = 24
      Width = 90
      Height = 21
      Date = 43472.000000000000000000
      Time = 0.706609178239887100
      TabOrder = 4
      Visible = False
    end
    object f_fin: TDateTimePicker
      Left = 311
      Top = 56
      Width = 90
      Height = 21
      Date = 43472.000000000000000000
      Time = 0.706609178239887100
      TabOrder = 5
      Visible = False
    end
    object Button2: TButton
      Left = 270
      Top = 130
      Width = 131
      Height = 41
      Caption = '&Salir'
      TabOrder = 6
      OnClick = Button2Click
    end
    object txt_pausa: TEdit
      Left = 128
      Top = 3
      Width = 57
      Height = 21
      TabOrder = 7
    end
  end
end
