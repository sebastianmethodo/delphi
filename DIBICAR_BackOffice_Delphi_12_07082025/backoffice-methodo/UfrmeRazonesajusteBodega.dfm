object frmeRazonesajusteBodega: TfrmeRazonesajusteBodega
  Left = 307
  Top = 187
  Caption = 'Razones Ajuste Bodega'
  ClientHeight = 162
  ClientWidth = 543
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnActivate = FormActivate
  TextHeight = 13
  object Label1: TLabel
    Left = 34
    Top = 14
    Width = 36
    Height = 13
    Caption = 'C'#243'digo:'
  end
  object Label2: TLabel
    Left = 34
    Top = 50
    Width = 40
    Height = 13
    Caption = 'Nombre:'
  end
  object Salir: TcxButton
    Left = 284
    Top = 129
    Width = 75
    Height = 25
    Caption = '&Salir'
    TabOrder = 3
    OnClick = SalirClick
  end
  object Grabar: TcxButton
    Left = 182
    Top = 129
    Width = 75
    Height = 25
    Caption = '&Grabar'
    TabOrder = 2
    OnClick = GrabarClick
  end
  object txt_nombre: TEdit
    Left = 96
    Top = 45
    Width = 439
    Height = 24
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    Text = 'txt_nombre'
    OnExit = txt_nombreExit
  end
  object txt_id: TEdit
    Left = 96
    Top = 10
    Width = 81
    Height = 24
    Color = clBtnFace
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    ReadOnly = True
    TabOrder = 0
    Text = 'txt_id'
  end
  object chkactivo: TCheckBox
    Left = 96
    Top = 88
    Width = 97
    Height = 17
    Caption = 'ACTIVO'
    TabOrder = 4
  end
end
