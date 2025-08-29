object FrmEditaRegEgresos: TFrmEditaRegEgresos
  Left = 323
  Top = 210
  Caption = 'Edita Registro de Egresos'
  ClientHeight = 566
  ClientWidth = 843
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 8
    Top = 8
    Width = 825
    Height = 497
    Caption = 'Datos del Egreso'
    TabOrder = 0
    object Label2: TLabel
      Left = 16
      Top = 80
      Width = 33
      Height = 13
      Caption = 'Fecha:'
    end
    object Label3: TLabel
      Left = 16
      Top = 264
      Width = 65
      Height = 13
      Caption = 'Ruta Destino:'
    end
    object Label4: TLabel
      Left = 16
      Top = 136
      Width = 59
      Height = 13
      Caption = 'Descripci'#243'n:'
    end
    object Image1: TImage
      Left = 488
      Top = 40
      Width = 321
      Height = 433
      Stretch = True
    end
    object Label5: TLabel
      Left = 488
      Top = 24
      Width = 35
      Height = 13
      Caption = 'Imagen'
    end
    object Label1: TLabel
      Left = 312
      Top = 64
      Width = 32
      Height = 13
      Caption = 'Label1'
      Visible = False
    end
    object Label6: TLabel
      Left = 16
      Top = 24
      Width = 33
      Height = 13
      Caption = 'C'#243'digo'
    end
    object cbx_fecha: TDateTimePicker
      Left = 16
      Top = 96
      Width = 121
      Height = 21
      Date = 42296.000000000000000000
      Time = 0.489990127316559700
      TabOrder = 0
    end
    object Txt_Descripcion: TMemo
      Left = 16
      Top = 152
      Width = 457
      Height = 89
      MaxLength = 250
      ScrollBars = ssVertical
      TabOrder = 1
    end
    object Button2: TcxButton
      Left = 16
      Top = 328
      Width = 177
      Height = 25
      Caption = 'Grabar Imagen en Nueva Ruta'
      TabOrder = 2
      OnClick = Button2Click
    end
    object Txt_Destino: TMemo
      Left = 16
      Top = 280
      Width = 457
      Height = 41
      ReadOnly = True
      ScrollBars = ssVertical
      TabOrder = 3
    end
    object Txt_Codigo: TEdit
      Left = 16
      Top = 40
      Width = 81
      Height = 21
      ReadOnly = True
      TabOrder = 4
    end
  end
  object Button3: TcxButton
    Left = 248
    Top = 520
    Width = 105
    Height = 33
    Caption = 'Aceptar'
    TabOrder = 1
    OnClick = Button3Click
  end
  object Button4: TcxButton
    Left = 440
    Top = 520
    Width = 105
    Height = 33
    Caption = 'Cerrar'
    TabOrder = 2
    OnClick = Button4Click
  end
  object OpenDialog1: TOpenDialog
    Filter = '*.jpg|*.jpg'
    Left = 352
    Top = 32
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.jpg'
    Filter = '*.jpg|*.jpg'
    Left = 320
    Top = 32
  end
end
