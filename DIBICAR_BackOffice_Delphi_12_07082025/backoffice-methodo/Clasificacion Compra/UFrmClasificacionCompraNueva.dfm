object FrmClasificacionCompraNueva: TFrmClasificacionCompraNueva
  Left = 0
  Top = 0
  BorderIcons = []
  Caption = 'Clasificacion'
  ClientHeight = 150
  ClientWidth = 328
  Color = clBtnFace
  DefaultMonitor = dmMainForm
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  TextHeight = 13
  object Codigo: TLabel
    Left = 24
    Top = 24
    Width = 40
    Height = 13
    Caption = 'C'#243'digo :'
  end
  object Descripcion: TLabel
    Left = 24
    Top = 64
    Width = 54
    Height = 13
    Caption = 'Descripci'#243'n'
  end
  object Cod_clasificacion: TEdit
    Left = 96
    Top = 21
    Width = 57
    Height = 21
    Enabled = False
    TabOrder = 0
  end
  object clas_descripcion: TEdit
    Left = 96
    Top = 61
    Width = 209
    Height = 21
    TabOrder = 1
  end
  object Button1: TcxButton
    Left = 32
    Top = 112
    Width = 75
    Height = 25
    Caption = 'Guardar'
    TabOrder = 2
    OnClick = Button1Click
  end
  object Button2: TcxButton
    Left = 206
    Top = 112
    Width = 75
    Height = 25
    Caption = 'Cancelar'
    TabOrder = 3
    OnClick = Button2Click
  end
  object txt_estado: TEdit
    Left = 184
    Top = 21
    Width = 121
    Height = 21
    TabOrder = 4
    Text = 'txt_estado'
    Visible = False
  end
end
