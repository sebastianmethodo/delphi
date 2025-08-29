object frmVerReceta: TfrmVerReceta
  Left = 417
  Top = 207
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsDialog
  Caption = 'Ver receta'
  ClientHeight = 265
  ClientWidth = 457
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 8
    Top = 8
    Width = 441
    Height = 47
    TabOrder = 0
    object Label1: TLabel
      Left = 8
      Top = 16
      Width = 59
      Height = 13
      Caption = 'ID Receta'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 168
      Top = 16
      Width = 89
      Height = 13
      Caption = 'Nombre Receta'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object txtIDReceta: TEdit
      Left = 72
      Top = 16
      Width = 65
      Height = 21
      Color = clScrollBar
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object txtNombreReceta: TEdit
      Left = 264
      Top = 16
      Width = 169
      Height = 21
      Color = clScrollBar
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
  end
  object G: TStringAlignGrid
    Left = 8
    Top = 61
    Width = 441
    Height = 164
    ColCount = 6
    DefaultRowHeight = 18
    RowCount = 2
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goTabs, goRowSelect]
    TabOrder = 1
    ColWidths = (
      -1
      64
      64
      64
      64
      64)
    Cells = (
      1
      0
      'Código'
      2
      0
      'Artículo'
      3
      0
      'Bodega'
      4
      0
      'Stock Actual'
      5
      0
      'Unidad')
    PropCell = (
      1
      0
      6
      -2147483640
      -11
      'MS Sans Serif'
      0
      334839809
      0
      2
      0
      6
      -2147483640
      -11
      'MS Sans Serif'
      0
      334839809
      0
      3
      0
      6
      -2147483640
      -11
      'MS Sans Serif'
      0
      334839809
      0
      4
      0
      6
      -2147483640
      -11
      'MS Sans Serif'
      0
      334839809
      0
      5
      0
      6
      -2147483640
      -11
      'MS Sans Serif'
      0
      334839809
      0)
    PropCol = ()
    PropRow = ()
    PropFixedCol = ()
    PropFixedRow = ()
  end
  object btnCerrar: TBitBtn
    Left = 375
    Top = 233
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cerrar'
    TabOrder = 2
    OnClick = btnCerrarClick
    Glyph.Data = {
      DE010000424DDE01000000000000760000002800000024000000120000000100
      0400000000006801000000000000000000001000000000000000000000000000
      80000080000000808000800000008000800080800000C0C0C000808080000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
      3333333333333FFFFF333333000033333388888833333333333F888888FFF333
      000033338811111188333333338833FFF388FF33000033381119999111833333
      38F338888F338FF30000339119933331111833338F388333383338F300003391
      13333381111833338F8F3333833F38F3000039118333381119118338F38F3338
      33F8F38F000039183333811193918338F8F333833F838F8F0000391833381119
      33918338F8F33833F8338F8F000039183381119333918338F8F3833F83338F8F
      000039183811193333918338F8F833F83333838F000039118111933339118338
      F3833F83333833830000339111193333391833338F33F8333FF838F300003391
      11833338111833338F338FFFF883F83300003339111888811183333338FF3888
      83FF83330000333399111111993333333388FFFFFF8833330000333333999999
      3333333333338888883333330000333333333333333333333333333333333333
      0000}
    NumGlyphs = 2
  end
end
