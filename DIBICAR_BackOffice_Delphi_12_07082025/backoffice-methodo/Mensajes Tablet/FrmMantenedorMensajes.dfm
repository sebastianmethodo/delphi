object UFrmMantenedorMensajes: TUFrmMantenedorMensajes
  Left = 0
  Top = 0
  AutoSize = True
  BorderIcons = []
  Caption = 'Mensajes Tablet'
  ClientHeight = 146
  ClientWidth = 433
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object accion: TGroupBox
    Left = 0
    Top = 0
    Width = 433
    Height = 146
    Caption = 'accion'
    TabOrder = 0
    object Label1: TLabel
      Left = 32
      Top = 35
      Width = 40
      Height = 13
      Caption = 'Mensaje'
    end
    object Label2: TLabel
      Left = 40
      Top = 73
      Width = 33
      Height = 13
      Caption = 'Estado'
    end
    object tabletmensaje: TEdit
      Left = 96
      Top = 32
      Width = 313
      Height = 21
      MaxLength = 100
      TabOrder = 0
      OnKeyPress = tabletmensajeKeyPress
    end
    object Button1: TButton
      Left = 96
      Top = 103
      Width = 75
      Height = 25
      Caption = '&Grabar'
      TabOrder = 1
      OnClick = Button1Click
    end
    object Button2: TButton
      Left = 303
      Top = 103
      Width = 75
      Height = 25
      Caption = '&Salir'
      TabOrder = 2
      OnClick = Button2Click
    end
    object Mensaje_Activo: TRadioButton
      Left = 96
      Top = 72
      Width = 57
      Height = 17
      Caption = 'Activo'
      TabOrder = 3
      OnClick = Mensaje_ActivoClick
    end
    object Mensaje_Inactivo: TRadioButton
      Left = 159
      Top = 72
      Width = 66
      Height = 17
      Caption = 'Inactivo'
      TabOrder = 4
      OnClick = Mensaje_InactivoClick
    end
    object id_mensaje: TEdit
      Left = 32
      Top = 160
      Width = 121
      Height = 21
      TabOrder = 5
      Text = 'id_mensaje'
      Visible = False
    end
  end
  object QMensaje: TQuery
    DatabaseName = 'bdpos'
    Left = 344
    Top = 128
  end
end
