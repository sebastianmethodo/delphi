object FormAutorizaNotaAjuste: TFormAutorizaNotaAjuste
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Autorizacion Nota Pedido'
  ClientHeight = 139
  ClientWidth = 230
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
  object Label3: TLabel
    Left = 23
    Top = 27
    Width = 36
    Height = 13
    Caption = 'Usuario'
  end
  object Label10: TLabel
    Left = 21
    Top = 55
    Width = 46
    Height = 13
    Caption = 'Password'
  end
  object usuario_autoriza: TEdit
    Left = 78
    Top = 24
    Width = 121
    Height = 21
    TabOrder = 0
  end
  object pass_autoriza: TEdit
    Left = 78
    Top = 51
    Width = 121
    Height = 21
    PasswordChar = '*'
    TabOrder = 1
  end
  object Btn_autoriza: TButton
    Left = 23
    Top = 87
    Width = 75
    Height = 25
    Caption = '&Autoriza'
    TabOrder = 2
    OnClick = Btn_autorizaClick
  end
  object Btn_Cancel: TButton
    Left = 124
    Top = 88
    Width = 75
    Height = 25
    Caption = '&Cancelar'
    TabOrder = 3
    OnClick = Btn_CancelClick
  end
  object Query3: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 138
    Top = 65535
  end
end
