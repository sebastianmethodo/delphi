object FrmMonedaExtranjera: TFrmMonedaExtranjera
  Left = 0
  Top = 0
  Caption = 'Moneda Extranjera'
  ClientHeight = 268
  ClientWidth = 467
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnShow = FormShow
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 8
    Top = 8
    Width = 451
    Height = 177
    Caption = 'Moneda Extranjera'
    TabOrder = 0
    object Label1: TLabel
      Left = 40
      Top = 41
      Width = 33
      Height = 13
      Caption = 'C'#243'digo'
    end
    object Label2: TLabel
      Left = 42
      Top = 81
      Width = 37
      Height = 13
      Caption = 'Nombre'
    end
    object Label3: TLabel
      Left = 42
      Top = 124
      Width = 85
      Height = 13
      Caption = 'Valor Tipo Cambio'
    end
    object Txt_Codigo: TEdit
      Left = 130
      Top = 37
      Width = 81
      Height = 21
      ReadOnly = True
      TabOrder = 0
    end
    object Txt_Nombre: TEdit
      Left = 130
      Top = 77
      Width = 265
      Height = 21
      TabOrder = 1
    end
    object Txt_TipoCambio: TEdit
      Left = 130
      Top = 120
      Width = 81
      Height = 21
      TabOrder = 2
      OnKeyPress = Txt_TipoCambioKeyPress
    end
    object Txt_Estado: TEdit
      Left = 312
      Top = 144
      Width = 121
      Height = 21
      TabOrder = 3
      Text = 'Txt_Estado'
      Visible = False
    end
  end
  object Button1: TButton
    Left = 96
    Top = 215
    Width = 105
    Height = 34
    Caption = 'Grabar'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 248
    Top = 215
    Width = 105
    Height = 34
    Caption = 'Cerrar'
    TabOrder = 2
    OnClick = Button2Click
  end
end
