object frmagrega: Tfrmagrega
  Left = 392
  Top = 229
  Caption = 'Agrega Cocinero'
  ClientHeight = 209
  ClientWidth = 444
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  TextHeight = 13
  object Label1: TLabel
    Left = 20
    Top = 28
    Width = 134
    Height = 18
    Caption = 'Nombre Cocinero:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label2: TLabel
    Left = 107
    Top = 74
    Width = 46
    Height = 18
    Caption = 'Login:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label3: TLabel
    Left = 63
    Top = 120
    Width = 90
    Height = 18
    Caption = 'Contrase'#241'a:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Button1: TcxButton
    Left = 136
    Top = 168
    Width = 75
    Height = 25
    Caption = 'AGREGAR'
    TabOrder = 3
    OnClick = Button1Click
  end
  object Button2: TcxButton
    Left = 7
    Top = 184
    Width = 75
    Height = 25
    Caption = 'CANCELAR'
    TabOrder = 4
    Visible = False
    OnClick = Button2Click
  end
  object txt_nombre: TEdit
    Left = 160
    Top = 25
    Width = 257
    Height = 24
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object txt_login: TEdit
    Left = 159
    Top = 71
    Width = 211
    Height = 24
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
  end
  object Button3: TcxButton
    Left = 233
    Top = 168
    Width = 75
    Height = 25
    Caption = 'CERRAR'
    TabOrder = 5
    OnClick = Button3Click
  end
  object Txt_Password: TEdit
    Left = 160
    Top = 117
    Width = 212
    Height = 24
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    PasswordChar = '*'
    TabOrder = 2
  end
end
