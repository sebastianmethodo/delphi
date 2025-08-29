object frmCuadraturaDiaria: TfrmCuadraturaDiaria
  Left = 282
  Top = 257
  BorderStyle = bsDialog
  Caption = 'Cuadratura Diaria'
  ClientHeight = 75
  ClientWidth = 265
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Scaled = False
  PixelsPerInch = 96
  TextHeight = 13
  object btnCuadraturaDiaria: TBitBtn
    Left = 24
    Top = 40
    Width = 105
    Height = 25
    Caption = 'Emitir Reporte'
    TabOrder = 0
    OnClick = btnCuadraturaDiariaClick
  end
  object btnSalir: TButton
    Left = 136
    Top = 40
    Width = 105
    Height = 25
    Caption = 'Salir'
    TabOrder = 1
    OnClick = btnSalirClick
  end
  object Q1: TQuery
    DatabaseName = 'bdpos'
    Left = 24
    Top = 8
  end
  object Q2: TQuery
    DatabaseName = 'bdpos'
    Left = 80
    Top = 8
  end
  object Q3: TQuery
    DatabaseName = 'bdpos'
    Left = 144
    Top = 8
  end
end
