object frmePeriodoVenta: TfrmePeriodoVenta
  Left = 307
  Top = 187
  Caption = 'Per'#237'odo de Venta'
  ClientHeight = 329
  ClientWidth = 267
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
  object Label3: TLabel
    Left = 34
    Top = 84
    Width = 54
    Height = 13
    Caption = 'Hora Inicio:'
  end
  object Label4: TLabel
    Left = 34
    Top = 119
    Width = 43
    Height = 13
    Caption = 'Hora Fin:'
  end
  object Label5: TLabel
    Left = 32
    Top = 184
    Width = 15
    Height = 13
    Caption = 'Lu'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMaroon
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label6: TLabel
    Left = 62
    Top = 184
    Width = 18
    Height = 13
    Caption = 'Ma'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMaroon
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label7: TLabel
    Left = 92
    Top = 184
    Width = 14
    Height = 13
    Caption = 'Mi'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMaroon
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label8: TLabel
    Left = 122
    Top = 184
    Width = 14
    Height = 13
    Caption = 'Ju'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMaroon
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label9: TLabel
    Left = 152
    Top = 184
    Width = 12
    Height = 13
    Caption = 'Vi'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMaroon
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label10: TLabel
    Left = 182
    Top = 184
    Width = 16
    Height = 13
    Caption = 'Sa'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMaroon
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label11: TLabel
    Left = 212
    Top = 184
    Width = 17
    Height = 13
    Caption = 'Do'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clMaroon
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Salir: TcxButton
    Left = 150
    Top = 257
    Width = 75
    Height = 25
    Caption = '&Salir'
    TabOrder = 5
    OnClick = SalirClick
  end
  object Grabar: TcxButton
    Left = 48
    Top = 257
    Width = 75
    Height = 25
    Caption = '&Grabar'
    TabOrder = 4
    OnClick = GrabarClick
  end
  object hinicio: TDateTimePicker
    Left = 96
    Top = 80
    Width = 81
    Height = 24
    Date = 36452.000000000000000000
    Time = 0.864847569398989400
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Kind = dtkTime
    ParentFont = False
    TabOrder = 2
  end
  object hfin: TDateTimePicker
    Left = 96
    Top = 115
    Width = 81
    Height = 24
    Date = 36452.000000000000000000
    Time = 0.865045254598953800
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Kind = dtkTime
    ParentFont = False
    TabOrder = 3
  end
  object txt_nombre: TEdit
    Left = 96
    Top = 45
    Width = 129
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
  object ckLun: TCheckBox
    Left = 32
    Top = 208
    Width = 25
    Height = 17
    TabOrder = 6
  end
  object ckMar: TCheckBox
    Left = 62
    Top = 208
    Width = 25
    Height = 17
    TabOrder = 7
  end
  object ckMie: TCheckBox
    Left = 92
    Top = 208
    Width = 25
    Height = 17
    TabOrder = 8
  end
  object ckJue: TCheckBox
    Left = 122
    Top = 208
    Width = 25
    Height = 17
    TabOrder = 9
  end
  object ckSab: TCheckBox
    Left = 182
    Top = 208
    Width = 25
    Height = 17
    TabOrder = 10
  end
  object ckVie: TCheckBox
    Left = 152
    Top = 208
    Width = 25
    Height = 17
    TabOrder = 11
  end
  object ckDom: TCheckBox
    Left = 212
    Top = 208
    Width = 25
    Height = 17
    TabOrder = 12
  end
end
