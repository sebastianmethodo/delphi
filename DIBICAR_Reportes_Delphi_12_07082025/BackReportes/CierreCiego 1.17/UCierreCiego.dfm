object frmCierreCiego: TfrmCierreCiego
  Left = 221
  Top = 112
  BorderStyle = bsNone
  Caption = 'Ingrese los montos'
  ClientHeight = 480
  ClientWidth = 378
  Color = clSilver
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnActivate = FormActivate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 8
    Top = 8
    Width = 111
    Height = 13
    Caption = 'Ingrese los montos:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object G: TStringAlignGrid
    Left = 8
    Top = 32
    Width = 361
    Height = 401
    ColCount = 4
    FixedCols = 0
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goEditing]
    TabOrder = 0
    PropCell = (
      2
      1
      3
      2
      0
      2
      2
      3
      2
      0
      2
      3
      3
      2
      0
      2
      4
      3
      2
      0)
    PropCol = (
      0
      3
      1
      0
      1
      3
      1
      0
      2
      3
      2
      0)
    PropRow = (
      1
      3
      2
      0
      2
      3
      2
      0
      3
      3
      2
      0
      4
      3
      2
      0)
    PropFixedCol = ()
    PropFixedRow = ()
  end
  object btGrabar: TBitBtn
    Left = 128
    Top = 440
    Width = 105
    Height = 33
    Caption = 'Grabar'
    TabOrder = 1
    OnClick = btGrabarClick
    Glyph.Data = {
      DE010000424DDE01000000000000760000002800000024000000120000000100
      0400000000006801000000000000000000001000000000000000000000000000
      80000080000000808000800000008000800080800000C0C0C000808080000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
      3333333333333333333333330000333333333333333333333333F33333333333
      00003333344333333333333333388F3333333333000033334224333333333333
      338338F3333333330000333422224333333333333833338F3333333300003342
      222224333333333383333338F3333333000034222A22224333333338F338F333
      8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
      33333338F83338F338F33333000033A33333A222433333338333338F338F3333
      0000333333333A222433333333333338F338F33300003333333333A222433333
      333333338F338F33000033333333333A222433333333333338F338F300003333
      33333333A222433333333333338F338F00003333333333333A22433333333333
      3338F38F000033333333333333A223333333333333338F830000333333333333
      333A333333333333333338330000333333333333333333333333333333333333
      0000}
    NumGlyphs = 2
  end
  object Txt_TipoCierre: TEdit
    Left = 192
    Top = 8
    Width = 121
    Height = 21
    TabOrder = 2
    Visible = False
  end
  object Q1: TQuery
    DatabaseName = 'bdpos'
    Left = 24
    Top = 184
  end
  object QPriv: TQuery
    DatabaseName = 'bdpos'
    Left = 104
    Top = 184
  end
  object QSuma: TQuery
    DatabaseName = 'bdpos'
    Left = 240
    Top = 192
  end
end
