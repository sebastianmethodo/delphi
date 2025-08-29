object FrmEConfImpresoras: TFrmEConfImpresoras
  Left = 0
  Top = 0
  BorderIcons = []
  Caption = 'Configuraci'#243'n Impresoras'
  ClientHeight = 225
  ClientWidth = 338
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
    Width = 330
    Height = 225
    Caption = 'Nueva Impresora'
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 46
      Width = 37
      Height = 13
      Caption = 'Nombre'
    end
    object LBL_Tipo: TLabel
      Left = 16
      Top = 104
      Width = 72
      Height = 13
      Caption = 'Tipo Impresora'
    end
    object Label3: TLabel
      Left = 16
      Top = 131
      Width = 97
      Height = 13
      Caption = 'Tama'#241'o Fuente PDV'
    end
    object Label2: TLabel
      Left = 16
      Top = 158
      Width = 108
      Height = 13
      Caption = 'Tama'#241'o Fuente Tablet'
    end
    object Label4: TLabel
      Left = 16
      Top = 24
      Width = 46
      Height = 13
      Caption = 'Id C'#243'digo'
      Enabled = False
    end
    object Label5: TLabel
      Left = 16
      Top = 76
      Width = 52
      Height = 13
      Caption = 'URL Tablet'
    end
    object Txt_Estado: TEdit
      Left = 192
      Top = 13
      Width = 121
      Height = 21
      TabOrder = 0
      Text = 'Txt_Estado'
      Visible = False
    end
    object txt_nombre: TEdit
      Left = 77
      Top = 43
      Width = 197
      Height = 21
      MaxLength = 20
      TabOrder = 1
    end
    object Button1: TcxButton
      Left = 16
      Top = 184
      Width = 75
      Height = 25
      Caption = 'Grabar'
      TabOrder = 5
      OnClick = Button1Click
    end
    object Button2: TcxButton
      Left = 138
      Top = 184
      Width = 75
      Height = 25
      Caption = 'Salir'
      TabOrder = 6
      OnClick = Button2Click
    end
    object tipo: TComComboBox
      Left = 138
      Top = 96
      Width = 55
      Height = 21
      Text = ''
      Style = csDropDownList
      ItemIndex = -1
      TabOrder = 2
    end
    object fuente_pdv: TComComboBox
      Left = 138
      Top = 123
      Width = 55
      Height = 21
      Text = ''
      Style = csDropDownList
      ItemIndex = -1
      TabOrder = 3
    end
    object fuente_tablet: TComComboBox
      Left = 138
      Top = 150
      Width = 55
      Height = 21
      Text = ''
      Style = csDropDownList
      ItemIndex = -1
      TabOrder = 4
    end
    object txt_codigo: TEdit
      Left = 80
      Top = 16
      Width = 49
      Height = 21
      Color = cl3DLight
      Enabled = False
      TabOrder = 7
    end
    object url_tablet: TEdit
      Left = 77
      Top = 70
      Width = 197
      Height = 21
      MaxLength = 40
      TabOrder = 8
      OnKeyPress = url_tabletKeyPress
    end
  end
end
