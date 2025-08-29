object FrmNuevoArtOC: TFrmNuevoArtOC
  Left = 0
  Top = 0
  BorderIcons = [biMinimize, biMaximize]
  Caption = 'Nueva Compra Art'#237'culo'
  ClientHeight = 180
  ClientWidth = 398
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poMainFormCenter
  OnShow = FormShow
  TextHeight = 15
  object cxLabel1: TcxLabel
    Left = 56
    Top = 40
    AutoSize = False
    Caption = 'Ingrese Cantidad:'
    Properties.Alignment.Horz = taRightJustify
    TabOrder = 0
    Height = 23
    Width = 110
    AnchorX = 166
  end
  object cxLabel2: TcxLabel
    Left = 56
    Top = 70
    Align = alCustom
    AutoSize = False
    Caption = 'Fecha Vemcimiento:'
    Properties.Alignment.Horz = taRightJustify
    TabOrder = 1
    Height = 23
    Width = 110
    AnchorX = 166
  end
  object txt_cantidad: TcxTextEdit
    Left = 172
    Top = 40
    TabOrder = 2
    OnKeyPress = txt_cantidadKeyPress
    Width = 121
  end
  object fecha_venc: TDateTimePicker
    Left = 172
    Top = 69
    Width = 157
    Height = 23
    Date = 45849.000000000000000000
    Time = 0.550549699073599200
    TabOrder = 3
  end
  object bt_aceptar: TcxButton
    Left = 128
    Top = 120
    Width = 113
    Height = 41
    Caption = 'Aceptar'
    TabOrder = 4
    OnClick = bt_aceptarClick
  end
  object lbl_NombreArticulo: TcxLabel
    Left = 8
    Top = 8
    AutoSize = False
    Caption = 'NOMBRE ARTICULO'
    ParentFont = False
    Style.Font.Charset = DEFAULT_CHARSET
    Style.Font.Color = clWindowText
    Style.Font.Height = -13
    Style.Font.Name = 'Segoe UI'
    Style.Font.Style = [fsBold]
    Style.IsFontAssigned = True
    Properties.Alignment.Horz = taLeftJustify
    TabOrder = 5
    Height = 23
    Width = 337
  end
end
