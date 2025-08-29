object FrmDescuentoMonto: TFrmDescuentoMonto
  Left = 0
  Top = 0
  AutoSize = True
  BorderIcons = []
  Caption = 'Mantenedor Descuentos'
  ClientHeight = 134
  ClientWidth = 252
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  TextHeight = 13
  object accion: TGroupBox
    Left = 0
    Top = 0
    Width = 252
    Height = 134
    TabOrder = 0
    object Label1: TLabel
      Left = 24
      Top = 24
      Width = 61
      Height = 13
      Caption = 'Descripcion :'
    end
    object Label2: TLabel
      Left = 24
      Top = 56
      Width = 37
      Height = 13
      Caption = 'Monto :'
    end
    object Button1: TcxButton
      Left = 40
      Top = 96
      Width = 75
      Height = 25
      Caption = '&Guardar'
      TabOrder = 0
      OnClick = Button1Click
    end
    object Button2: TcxButton
      Left = 144
      Top = 96
      Width = 75
      Height = 25
      Caption = '&Cancelar'
      TabOrder = 1
      OnClick = Button2Click
    end
    object Edit1: TEdit
      Left = 104
      Top = 21
      Width = 121
      Height = 21
      TabOrder = 2
    end
    object Edit2: TEdit
      Left = 104
      Top = 53
      Width = 121
      Height = 21
      MaxLength = 9
      TabOrder = 3
      OnKeyPress = Edit2KeyPress
    end
    object Id: TEdit
      Left = 24
      Top = 75
      Width = 49
      Height = 21
      TabOrder = 4
      Visible = False
    end
  end
end
