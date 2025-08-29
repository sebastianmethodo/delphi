object FrmArqueo: TFrmArqueo
  Left = 355
  Top = 242
  Caption = 'Arqueo de Caja'
  ClientHeight = 251
  ClientWidth = 250
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnActivate = FormActivate
  PixelsPerInch = 96
  TextHeight = 13
  object sgFpago: TStringGrid
    Left = 8
    Top = 6
    Width = 241
    Height = 206
    ColCount = 3
    DefaultColWidth = 250
    FixedCols = 2
    RowCount = 2
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goEditing]
    TabOrder = 0
    ColWidths = (
      39
      89
      91)
    RowHeights = (
      24
      24)
  end
  object BtnAceptar: TBitBtn
    Left = 48
    Top = 224
    Width = 75
    Height = 25
    Caption = '&Aceptar'
    TabOrder = 1
    OnClick = BtnAceptarClick
  end
  object BtnCancelar: TBitBtn
    Left = 144
    Top = 224
    Width = 75
    Height = 25
    Caption = '&Cancelar'
    TabOrder = 2
    OnClick = BtnCancelarClick
  end
end
