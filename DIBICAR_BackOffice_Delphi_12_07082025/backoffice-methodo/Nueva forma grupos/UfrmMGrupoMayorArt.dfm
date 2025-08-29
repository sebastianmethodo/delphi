object frmmgrupoMayorart: TfrmmgrupoMayorart
  Left = 531
  Top = 259
  Width = 323
  Height = 209
  Caption = 'Grupo Mayor de Art'#237'culo'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 8
    Top = 28
    Width = 18
    Height = 13
    Caption = 'ID:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label2: TLabel
    Left = 8
    Top = 57
    Width = 48
    Height = 13
    Caption = 'Nombre:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label3: TLabel
    Left = 8
    Top = 84
    Width = 73
    Height = 13
    Caption = 'Grupo Mayor'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Button1: TButton
    Left = 72
    Top = 135
    Width = 75
    Height = 25
    Caption = 'Grabar'
    TabOrder = 0
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 168
    Top = 135
    Width = 75
    Height = 25
    Caption = 'Cancelar'
    TabOrder = 1
    OnClick = Button2Click
  end
  object DBEdit1: TDBEdit
    Left = 88
    Top = 53
    Width = 193
    Height = 21
    DataField = 'Nombre'
    DataSource = frmGMayorArt.DataSource1
    TabOrder = 2
    OnExit = DBEdit1Exit
  end
  object DBEdit2: TDBEdit
    Left = 88
    Top = 24
    Width = 65
    Height = 21
    DataField = 'id_GMayor_Art'
    DataSource = frmGMayorArt.DataSource1
    ReadOnly = True
    TabOrder = 3
  end
  object cbx_grpmayor: TDBLookupComboBox
    Left = 88
    Top = 80
    Width = 193
    Height = 21
    KeyField = 'id_grupomayor'
    ListField = 'nombre'
    ListSource = DataSource1
    TabOrder = 4
  end
  object Txt_IdGrpMayor: TEdit
    Left = 200
    Top = 8
    Width = 73
    Height = 21
    TabOrder = 5
    Text = '0'
    Visible = False
  end
  object qGrpMayor: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select id_grupomayor,nombre from grupomayor'
      'order by nombre')
    Left = 272
    Top = 104
  end
  object DataSource1: TDataSource
    DataSet = qGrpMayor
    Left = 240
    Top = 104
  end
end
