object FrmRegistrarEgresos: TFrmRegistrarEgresos
  Left = 397
  Top = 196
  Caption = 'Registrar Egresos'
  ClientHeight = 518
  ClientWidth = 758
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnCreate = FormCreate
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 8
    Top = 8
    Width = 729
    Height = 417
    Caption = 'Datos del Egreso'
    TabOrder = 0
    object Label2: TLabel
      Left = 16
      Top = 32
      Width = 33
      Height = 13
      Caption = 'Fecha:'
    end
    object Label3: TLabel
      Left = 256
      Top = 296
      Width = 65
      Height = 13
      Caption = 'Ruta Destino:'
    end
    object Label4: TLabel
      Left = 256
      Top = 96
      Width = 59
      Height = 13
      Caption = 'Descripci'#243'n:'
    end
    object Image1: TImage
      Left = 16
      Top = 112
      Width = 217
      Height = 281
      Stretch = True
    end
    object Label5: TLabel
      Left = 16
      Top = 96
      Width = 35
      Height = 13
      Caption = 'Imagen'
    end
    object Label1: TLabel
      Left = 128
      Top = 64
      Width = 32
      Height = 13
      Caption = 'Label1'
      Visible = False
    end
    object cbx_fecha: TDateTimePicker
      Left = 56
      Top = 24
      Width = 121
      Height = 21
      Date = 42296.000000000000000000
      Time = 0.489990127316559700
      TabOrder = 0
    end
    object Button1: TcxButton
      Left = 16
      Top = 56
      Width = 89
      Height = 25
      Caption = 'Abrir Imagen'
      TabOrder = 1
      OnClick = Button1Click
    end
    object Txt_Descripcion: TMemo
      Left = 256
      Top = 112
      Width = 457
      Height = 145
      MaxLength = 250
      ScrollBars = ssVertical
      TabOrder = 2
    end
    object Button2: TcxButton
      Left = 256
      Top = 368
      Width = 177
      Height = 25
      Caption = 'Grabar Imagen en Nueva Ruta'
      TabOrder = 3
      OnClick = Button2Click
    end
    object Txt_Destino: TMemo
      Left = 256
      Top = 312
      Width = 457
      Height = 41
      ReadOnly = True
      ScrollBars = ssVertical
      TabOrder = 4
    end
  end
  object Button3: TcxButton
    Left = 208
    Top = 448
    Width = 105
    Height = 33
    Caption = 'Aceptar'
    TabOrder = 1
    OnClick = Button3Click
  end
  object Button4: TcxButton
    Left = 392
    Top = 448
    Width = 105
    Height = 33
    Caption = 'Cerrar'
    TabOrder = 2
    OnClick = Button4Click
  end
  object OpenDialog1: TOpenDialog
    Filter = '*.jpg|*.jpg'
    Left = 224
    Top = 24
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.jpg'
    Filter = '*.jpg|*.jpg'
    Left = 256
    Top = 24
  end
end
