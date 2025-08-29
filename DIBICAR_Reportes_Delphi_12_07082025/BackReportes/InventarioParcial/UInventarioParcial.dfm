object frmInventarioParcial: TfrmInventarioParcial
  Left = 219
  Top = 107
  Width = 587
  Height = 460
  Caption = 'Toma Parcial de Inventario'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 2
    Top = 15
    Width = 40
    Height = 13
    Caption = 'Codigo'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label2: TLabel
    Left = 54
    Top = 15
    Width = 46
    Height = 13
    Caption = 'Artículo'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label3: TLabel
    Left = 214
    Top = 15
    Width = 41
    Height = 13
    Caption = 'Unidad'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Shape1: TShape
    Left = 274
    Top = 2
    Width = 163
    Height = 31
    Brush.Color = clBtnFace
  end
  object Label4: TLabel
    Left = 276
    Top = 15
    Width = 40
    Height = 13
    Caption = 'Codigo'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label5: TLabel
    Left = 324
    Top = 15
    Width = 44
    Height = 13
    Caption = 'Bodega'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Shape2: TShape
    Left = 436
    Top = 2
    Width = 117
    Height = 31
    Brush.Color = clBtnFace
  end
  object Shape3: TShape
    Left = 436
    Top = 2
    Width = 117
    Height = 16
    Brush.Color = clBtnFace
  end
  object Label6: TLabel
    Left = 474
    Top = 4
    Width = 34
    Height = 13
    Caption = 'Stock'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label7: TLabel
    Left = 439
    Top = 18
    Width = 109
    Height = 13
    AutoSize = False
    Caption = 'Actual           Real'
  end
  object Button1: TButton
    Left = 8
    Top = 392
    Width = 105
    Height = 33
    Caption = 'GRABAR'
    TabOrder = 0
    OnClick = Button1Click
  end
  object SG1: TStringAlignGrid
    Left = 0
    Top = 32
    Width = 577
    Height = 353
    ColCount = 7
    DefaultRowHeight = 18
    FixedCols = 0
    FixedRows = 0
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goEditing]
    TabOrder = 1
    OnKeyPress = SG1KeyPress
    OnAfterEdit = SG1AfterEdit
    PropCell = (
      2
      0
      4
      15399646
      0
      0)
    PropCol = (
      0
      3
      1
      4
      15138275
      0
      0
      1
      3
      1
      4
      15138275
      0
      0
      2
      3
      1
      4
      14678496
      0
      0
      3
      3
      1
      4
      16245729
      0
      0
      4
      3
      1
      4
      16245729
      0
      0
      5
      3
      1
      4
      16245729
      0
      0
      6
      3
      2
      0)
    PropRow = ()
    PropFixedCol = ()
    PropFixedRow = ()
  end
  object Button2: TButton
    Left = 456
    Top = 392
    Width = 105
    Height = 33
    Caption = 'CANCELAR'
    TabOrder = 2
    OnClick = Button2Click
  end
  object Q1: TQuery
    DatabaseName = 'bdpos'
    Left = 8
    Top = 296
  end
  object Q2: TQuery
    DatabaseName = 'bdpos'
    Left = 40
    Top = 296
  end
end
