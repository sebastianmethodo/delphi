object FrmCentro_Entrega_New: TFrmCentro_Entrega_New
  Left = 0
  Top = 0
  BorderIcons = []
  Caption = 'Centro Entrega'
  ClientHeight = 182
  ClientWidth = 339
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  TextHeight = 13
  object Label1: TLabel
    Left = 24
    Top = 24
    Width = 33
    Height = 13
    Caption = 'Codigo'
  end
  object Label2: TLabel
    Left = 24
    Top = 64
    Width = 54
    Height = 13
    Caption = 'Descripcion'
  end
  object Edit1: TEdit
    Left = 88
    Top = 61
    Width = 169
    Height = 21
    TabOrder = 0
  end
  object Edit2: TEdit
    Left = 88
    Top = 21
    Width = 49
    Height = 21
    Enabled = False
    TabOrder = 1
  end
  object Button1: TcxButton
    Left = 24
    Top = 104
    Width = 75
    Height = 25
    Caption = '&Guardar'
    TabOrder = 2
    OnClick = Button1Click
  end
  object Button2: TcxButton
    Left = 152
    Top = 104
    Width = 75
    Height = 25
    Caption = '&Cancelar'
    TabOrder = 3
    OnClick = Button2Click
  end
  object txt_estado: TEdit
    Left = 152
    Top = 21
    Width = 121
    Height = 21
    TabOrder = 4
    Text = 'txt_estado'
    Visible = False
  end
end
