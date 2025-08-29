object Form1: TForm1
  Left = 266
  Top = 184
  Width = 888
  Height = 513
  Caption = 'Form1'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 880
    Height = 22
    AutoSize = True
    Bands = <
      item
        Control = ToolBar2
        ImageIndex = -1
        MinHeight = 22
        Width = 880
      end>
    EdgeBorders = []
    object ToolBar2: TToolBar
      Left = 9
      Top = 0
      Width = 867
      Height = 22
      AutoSize = True
      Caption = 'ToolBar2'
      Color = clBtnFace
      Customizable = True
      EdgeBorders = []
      Flat = True
      Images = ImageList2
      ParentColor = False
      TabOrder = 0
      Transparent = True
      object btnLeftAlignment: TToolButton
        Left = 0
        Top = 0
        Caption = 'btnLeftAlignment'
        Down = True
        Grouped = True
        ImageIndex = 2
        Style = tbsCheck
        OnClick = btnLeftAlignmentClick
      end
      object btnCenterAlignment: TToolButton
        Left = 23
        Top = 0
        Caption = 'btnCenterAlignment'
        Grouped = True
        ImageIndex = 1
        Style = tbsCheck
        OnClick = btnCenterAlignmentClick
      end
      object btnRightAlignment: TToolButton
        Left = 46
        Top = 0
        Caption = 'btnRightAlignment'
        Grouped = True
        ImageIndex = 2
        Style = tbsCheck
        OnClick = btnRightAlignmentClick
      end
      object ToolButton6: TToolButton
        Left = 69
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object ToolButton3: TToolButton
        Left = 77
        Top = 0
        Caption = 'ToolButton3'
        Grouped = True
        ImageIndex = 3
        Style = tbsCheck
        OnClick = ToolButton3Click
      end
      object ToolButton4: TToolButton
        Left = 100
        Top = 0
        Caption = 'ToolButton4'
        Down = True
        Grouped = True
        ImageIndex = 4
        Style = tbsCheck
        OnClick = ToolButton4Click
      end
      object ToolButton5: TToolButton
        Left = 123
        Top = 0
        Caption = 'ToolButton5'
        Grouped = True
        ImageIndex = 5
        Style = tbsCheck
        OnClick = ToolButton5Click
      end
      object ToolButton7: TToolButton
        Left = 146
        Top = 0
        Width = 8
        Caption = 'ToolButton7'
        ImageIndex = 15
        Style = tbsSeparator
      end
      object btnAddRow: TToolButton
        Left = 154
        Top = 0
        Hint = 'Add Row'
        Caption = 'btnAddRow'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        OnClick = btnAddRowClick
      end
      object btnAddCol: TToolButton
        Left = 177
        Top = 0
        Hint = 'Add Column'
        Caption = 'btnAddCol'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        OnClick = btnAddColClick
      end
      object ToolButton10: TToolButton
        Left = 200
        Top = 0
        Width = 8
        Caption = 'ToolButton10'
        ImageIndex = 7
        Style = tbsSeparator
      end
      object ToolButton13: TToolButton
        Left = 208
        Top = 0
        Hint = 'Clear Rows'
        Caption = 'ToolButton13'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        OnClick = ToolButton13Click
      end
      object ToolButton12: TToolButton
        Left = 231
        Top = 0
        Width = 8
        Caption = 'ToolButton12'
        ImageIndex = 8
        Style = tbsSeparator
      end
      object ToolButton14: TToolButton
        Left = 239
        Top = 0
        Hint = 'Delete Row'
        Caption = 'ToolButton14'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        OnClick = ToolButton14Click
      end
      object ToolButton16: TToolButton
        Left = 262
        Top = 0
        Hint = 'Delete Column'
        Caption = 'ToolButton16'
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
        OnClick = ToolButton16Click
      end
      object ToolButton15: TToolButton
        Left = 285
        Top = 0
        Width = 8
        Caption = 'ToolButton15'
        ImageIndex = 11
        Style = tbsSeparator
      end
      object ToolButton8: TToolButton
        Left = 293
        Top = 0
        Hint = 'Move Row Up'
        Caption = 'ToolButton8'
        ImageIndex = 11
        ParentShowHint = False
        ShowHint = True
        OnClick = ToolButton8Click
      end
      object ToolButton17: TToolButton
        Left = 316
        Top = 0
        Hint = 'Move Row Down'
        Caption = 'ToolButton17'
        ImageIndex = 12
        ParentShowHint = False
        ShowHint = True
        OnClick = ToolButton17Click
      end
      object ToolButton20: TToolButton
        Left = 339
        Top = 0
        Width = 8
        Caption = 'ToolButton20'
        ImageIndex = 15
        Style = tbsSeparator
      end
      object ToolButton18: TToolButton
        Left = 347
        Top = 0
        Hint = 'Move Column Left'
        Caption = 'ToolButton18'
        ImageIndex = 13
        ParentShowHint = False
        ShowHint = True
        OnClick = ToolButton18Click
      end
      object ToolButton19: TToolButton
        Left = 370
        Top = 0
        Hint = 'Move Column Right'
        Caption = 'ToolButton19'
        ImageIndex = 14
        ParentShowHint = False
        ShowHint = True
        OnClick = ToolButton19Click
      end
      object ToolButton9: TToolButton
        Left = 393
        Top = 0
        Width = 8
        Caption = 'ToolButton9'
        ImageIndex = 15
        Style = tbsSeparator
      end
      object ToolButton21: TToolButton
        Left = 401
        Top = 0
        Hint = 'Save To CSV File'
        Caption = 'ToolButton21'
        ImageIndex = 15
        ParentShowHint = False
        ShowHint = True
        OnClick = ToolButton21Click
      end
      object ToolButton22: TToolButton
        Left = 424
        Top = 0
        Hint = 'Open From CSV File'
        Caption = 'ToolButton22'
        ImageIndex = 16
        ParentShowHint = False
        ShowHint = True
        OnClick = ToolButton22Click
      end
      object ToolButton1: TToolButton
        Left = 447
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 17
        Style = tbsSeparator
      end
      object btnBold: TToolButton
        Left = 455
        Top = 0
        Hint = 'Bold'
        Caption = 'btnBold'
        ImageIndex = 17
        ParentShowHint = False
        ShowHint = True
        Style = tbsCheck
        OnClick = btnBoldClick
      end
      object btnItalic: TToolButton
        Left = 478
        Top = 0
        Hint = 'Italic'
        Caption = 'btnItalic'
        ImageIndex = 18
        ParentShowHint = False
        ShowHint = True
        Style = tbsCheck
        OnClick = btnItalicClick
      end
      object btnUnderline: TToolButton
        Left = 501
        Top = 0
        Hint = 'Underline'
        Caption = 'btnUnderline'
        ImageIndex = 19
        ParentShowHint = False
        ShowHint = True
        Style = tbsCheck
        OnClick = btnUnderlineClick
      end
      object ToolButton2: TToolButton
        Left = 524
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 20
        Style = tbsSeparator
      end
      object ColorPickerEditor1: TColorPickerEditor
        Left = 532
        Top = 0
        Width = 105
        Height = 22
        Cursor = crArrow
        Alignment = taLeftJustify
        BorderStyle = bsSingle
        Margin = 0
        OnChange = ColorPickerEditor1Change
        ParentColor = False
        TabOrder = 0
        TabStop = True
        Text = 'clWhite'
        VerticalAlignment = vaMiddle
        AutoSelect = False
        ReadOnly = True
        ShowPreview = True
        HideFocus = False
        Style = dsDropDownList
        SelectedColor = clWhite
        WebColorFormat = False
      end
      object ToolButton11: TToolButton
        Left = 637
        Top = 0
        Width = 8
        Caption = 'ToolButton11'
        ImageIndex = 21
        Style = tbsSeparator
      end
      object ToolButton23: TToolButton
        Left = 645
        Top = 0
        Hint = 'Export To Html'
        Caption = 'ToolButton23'
        ImageIndex = 20
        ParentShowHint = False
        ShowHint = True
        OnClick = ToolButton23Click
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 22
    Width = 149
    Height = 437
    Align = alLeft
    BevelOuter = bvNone
    BorderWidth = 4
    TabOrder = 1
    object ListBox1: TListBox
      Left = 4
      Top = 148
      Width = 141
      Height = 285
      Align = alBottom
      Anchors = [akLeft, akTop, akRight, akBottom]
      ItemHeight = 13
      TabOrder = 0
    end
    object btnAdd: TButton
      Left = 12
      Top = 12
      Width = 125
      Height = 23
      Caption = 'Add 100,000 Rows'
      Default = True
      TabOrder = 1
      OnClick = btnAddClick
    end
    object Button1: TButton
      Left = 12
      Top = 40
      Width = 125
      Height = 23
      Caption = 'Add 10 Rows'
      TabOrder = 2
      OnClick = Button1Click
    end
    object Button3: TButton
      Left = 12
      Top = 68
      Width = 125
      Height = 23
      Caption = 'Add 10000 Rows'
      TabOrder = 3
      OnClick = Button3Click
    end
    object Button4: TButton
      Left = 12
      Top = 96
      Width = 125
      Height = 23
      Caption = 'Add 30000 Rows'
      TabOrder = 4
      OnClick = Button4Click
    end
  end
  object Panel2: TPanel
    Left = 149
    Top = 22
    Width = 731
    Height = 437
    Align = alClient
    BevelOuter = bvNone
    BorderWidth = 4
    TabOrder = 2
    object GridView1: TGridView
      Left = 4
      Top = 4
      Width = 723
      Height = 429
      Align = alClient
      AppearanceOptions = [aoHideSelection, aoHintMarks, aoIndicateSortedColumn]
      AutoScroll = False
      BiDiMode = bdLeftToRight
      BorderStyle = bsSingle
      Caption = 'There are no items to show in this View.'
      EnableVisualStyles = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      GridStyle = gsReport
      GridLinesColor = clBtnFace
      GridLinesStyle = lsNormal
      HeaderSize = 18
      HeaderStyle = hsAuto
      HideScrollBar = True
      HighlightedTextColor = clHighlightText
      InputSize = 16
      Options = [goFooter, goGrid, goHeader, goInput]
      RowSize = 16
      ParentBiDiMode = False
      ParentColor = False
      ParentFont = False
      SelectionMoveDirection = mdDown
      SlideSize = 60
      TabOrder = 0
      TabStop = True
      WantReturns = True
      OnAfterEdit = GridView1AfterEdit
      OnBeforeEdit = GridView1BeforeEdit
      OnCellClick = GridView1CellClick
      OnCellColoring = GridView1CellColoring
      OnChange = GridView1Change
      OnEdit = GridView1Edit
      OnEditAccept = GridView1EditAccept
      OnFooterClick = GridView1FooterClick
      OnHeaderClick = GridView1HeaderClick
      OnInputAccept = GridView1InputAccept
      OnSelectCell = GridView1SelectCell
      OnCellFormating = GridView1CellFormating
      object TIncrementColumn
        Alignment = taRightJustify
        Color = clWindow
        Cursor = crDefault
        DefaultWidth = 40
        DrawingOptions = doNormal
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Footer.Color = clWindow
        Footer.DisplayMode = dmTextOnly
        Footer.FormulaKind = fkNone
        Header.Color = clBtnFace
        Header.Caption = 'No'
        Header.DisplayMode = dmTextOnly
        Options = [coCanClick, coEditing]
        ParentFont = False
        Position = 0
        SlideBounds.Height = 0
        SlideBounds.Left = 0
        SlideBounds.Top = 0
        SlideBounds.Width = 0
        Sorted = False
        SortKind = skAscending
        SortType = stAlphabetic
        VerticalAlignment = vaMiddle
        Visible = True
        Width = 40
        WrapKind = wkNone
      end
      object TCheckBoxColumn
        Alignment = taCenter
        Color = clWindow
        Cursor = crDefault
        DefaultValue = 'True'
        DefaultWidth = 40
        DrawingOptions = doNormal
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Footer.Color = clWindow
        Footer.DisplayMode = dmTextOnly
        Footer.FormulaKind = fkNone
        Header.Color = clBtnFace
        Header.DisplayMode = dmImageOnly
        Header.Glyph.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000000000000000000000000000B0A090FF604830FF6048
          30FF604830FF604830FF604830FF604830FF0000000000000000000000000000
          00000000000000000000000000000000000000000000B0A090FFFFF0E0FFFFE8
          D0FFFFE0D0FFFFD8C0FFFFD8C0FF604830FF0000000000000000000000000000
          00000000000000000000000000000000000000000000C0A890FFFFF0F0FFF0B0
          90FFF0B090FFE0A890FFFFD8C0FF604830FF0000000000000000000000000000
          00000000000000000000000000000000000000000000C0A8A0FFFFF8F0FFFFF0
          F0FFFFF0E0FFFFE8D0FFFFE0D0FF604830FF0000000000000000000000000000
          0000B0A090FF604830FF604830FF604830FF604830FFC0B0A0FFFFFFFFFFF0B8
          90FFF0B890FFF0B090FFFFE8D0FF604830FF0000000000000000000000000000
          0000B0A090FFFFF8FFFFE0E0E0FFE0E0E0FFE0E0E0FFD0B8B0FFFFFFFFFFFFFF
          FFFFFFF8F0FFFFF0F0FFFFF0E0FF604830FF0000000000000000509050FF5078
          60FFC0A890FFFFFFFFFFC09880FFC09080FFC09080FFD0C0B0FFFFFFFFFFFFB8
          90FFFFB890FFF0B890FFFFF0F0FF604830FF0000000000000000509860FF80A8
          80FFC0A8A0FFFFFFFFFFFFFFFFFFFFF8F0FFF0F0F0FFE0C0B0FFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFF8F0FF604830FF0000000000000000609860FF90B8
          90FFC0B0A0FFFFFFFFFFD0A080FFD09880FFC09880FFE0C0B0FFE0C0B0FFD0C0
          B0FFD0C0B0FFD0B8B0FFD0B8B0FFD0B8B0FF000000000000000060A070FFA0C8
          A0FFD0B8B0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE0E8E0FF604830FF0000
          000000000000000000000000000000000000000000000000000070A880FFB0D0
          B0FFD0C0B0FFFFFFFFFFD0A080FFD0A080FFD0A080FFF0E8F0FF604830FF0000
          000000000000000000000000000070584040504030FF5040303080B080FFC0E0
          C0FFE0C0B0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF604830FF0000
          0000000000000000000000000000805840F0604030FF503830F080B890FFD0E8
          D0FFE0C0B0FFE0C0B0FFD0C0B0FFD0C0B0FFD0B8B0FFD0B8B0FFD0B8B0FF0000
          000000000000000000000000000070583010504030FF0000000080C090FFD0E8
          D0FFD0E8D0FFC0E0C0FFB0D0B0FFA0C8A0FF607060FF00000000000000000000
          0000705040FF604030807048302070483080504030FF0000000080C090FF80B8
          90FF80B080FF70A870FF609860FF509050FF509050FF00000000000000000000
          000090605020A06850FFA06850FF906050F07048403000000000}
        Options = [coCanClick, coCanSort, coEditing]
        ParentFont = False
        Position = 1
        SlideBounds.Height = 16
        SlideBounds.Left = 24
        SlideBounds.Top = 4
        SlideBounds.Width = 26
        Sorted = False
        SortKind = skAscending
        SortType = stBoolean
        VerticalAlignment = vaMiddle
        Visible = True
        Width = 40
        WrapKind = wkEllipsis
      end
      object TTextualColumn
        Alignment = taLeftJustify
        Color = clWindow
        Cursor = crDefault
        DefaultValue = 'This is a DefaultValue'
        DefaultWidth = 80
        DrawingOptions = doCustom
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Footer.Color = clWindow
        Footer.Caption = 'Footer text'
        Footer.DisplayMode = dmTextAndImage
        Footer.Glyph.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000080A0B010104070100000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000000000000000000020588050206890FF105880FF1038
          5060000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000020608050207090FF20D0F0FF00B8E0FF1050
          70FF103850600000000000000000000000000000000000000000000000000000
          0000000000000000000020688050207890FF20D8F0FF0040D0FF0020B0FF00A8
          E0FF105070FF1038506000000000000000000000000000000000000000000000
          000000000000206890502078A0FF30E8F0FF20A0F0FF0018FFFF0018C0FF0078
          C0FF00B0E0FF105070FF10385060000000000000000000000000000000000000
          00002078A0402088B0FF40E8F0FF40E8F0FF30D0F0FF1088E0FF1078E0FF10C0
          F0FF10C0E0FF00B0E0FF105070FF1040608000000000000000000000000030A0
          D04020A0D0FF70F0F0FF60F0F0FF50F0F0FF40E8F0FF1068C0FF0018C0FF10C0
          E0FF10C8F0FF10B8E0FF00B0E0FF105870FF10385060000000000090D01050B8
          E0FFA0F8F0FF90F8F0FF80F8F0FF60F0F0FF40C0F0FF0020C0FF0018C0FF20A8
          F0FF10D8F0FF10C8F0FF10B8E0FF00A8E0FF105070FF00487010000000001098
          D03050C0E0FFA0F8F0FF90F8F0FF80F8F0FF3070E0FF4070FFFF0000F0FF0018
          C0FF20E0F0FF10D0F0FF10C8E0FF107090FF1050805000000000000000000000
          00001098D05050C0E0FFA0F8F0FF90F8F0FF2050E0FF90B0FFFF2028F0FF0018
          C0FF20E8F0FF20E0F0FF1078A0FF105080400000000000000000000000000000
          0000000000001098D04050C0E0FFA0F8F0FF2068F0FFB0C0FFFF5080FFFF1030
          D0FF30E8F0FF1080A0FF10588040000000000000000000000000000000000000
          000000000000000000001098D03050C0E0FF80C8F0FF4078D0FF1040E0FF30B8
          F0FF1080A0FF1060904000000000000000000000000000000000000000000000
          00000000000000000000000000001098D03050C0E0FF90F8F0FF70F0F0FF1098
          C0FF0070A0400000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000001098D03030A8D0FF1090D0FF0080
          B040000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000090B8C0000090D0000000
          0000000000000000000000000000000000000000000000000000}
        Footer.FormulaKind = fkNone
        Header.Color = clBtnFace
        Header.Caption = 'Name'
        Header.DisplayMode = dmTextAndImage
        Header.Glyph.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000080A8C0FF7098A0FF608890FF607890FF507080FF506880FF5060
          70FF506070FF0000000000000000000000000000000000000000000000000000
          00000000000030A0C0FFA0F0F0FF80E0F0FF70D0F0FF40C0E0FF30A8E0FF10A0
          D0FF507080FF506070FF00000000000000000000000000000000000000000000
          00000000000030A0C0FFA0F0FFFFA0E8F0FF80D8F0FF60C8F0FF40B8E0FF20A8
          E0FF507080FF10A0D0FF506070FF000000000000000000000000000000000000
          00000000000030A0C0FFA0F0FFFFA0F0FFFF90E8F0FF80D8F0FF50C8E0FF30B8
          E0FF507080FF10A0E0FF506070FF000000000000000000000000000000000000
          00000000000030A0C0FFA0F0FFFFA0F0FFFFA0F0FFFF90E8F0FF80D8F0FF50C0
          E0FF507080FF30B0E0FF506870FF000000000000000000000000000000000000
          00000000000030A0C0FF90C8E0FF90C0D0FF90B8D0FF80B8C0FF80A8C0FF7090
          A0FF507080FF70D0F0FF506880FF000000000000000000000000000000000000
          000030A0C0FF50C0E0FF507080FF0098D0FF1098D0FF20A0D0FF30B0E0FF50C0
          E0FF70D8F0FF507890FF60C8F0FF506070FF00000000000000000000000030A0
          C0FF70D8F0FF70D0F0FF60C8F0FF507890FF5080A0FF4080A0FF4088A0FF3090
          C0FF40A8D0FF30A0C0FF60C8F0FF60C8F0FF506070FF00000000000000000000
          000030A0C0FFA0F0FFFF30A0C0FF000000000000000000000000000000000000
          000000000000000000000098D0FF30B0E0FF7098B0FF00000000000000000000
          00000000000030A0C0FF00000000000000000000000000000000308040503080
          4090000000000000000000000000000000000000000000000000000000000000
          00000000000000000000000000000000000030804040308040A0308040D03080
          40FF000000000000000000000000000000000000000000000000904840508040
          40C0000000FF703830500000000030804030308040E090D890FF60A860FF3080
          40FF00000000000000006068B0FF202870D0101010FF202840FFC06050FFF090
          90FFC06060FF000000FF00000000000000003080400050A0508050A050F03080
          40FF00000000000000003040B0C02058FFFF4050A0FF202030F0E07070FFFFC0
          C0FFF09090FF804040C0000000000000000000000000000000003080400050A0
          508000000000000000003040B0C080A0FFFF2058FFFF203070D0B0585050E070
          70FFC06050FF9048405000000000000000000000000000000000000000000000
          000000000000000000006068C0B03040B0C03040B0C06068B0FF}
        InputCaption = 'Click here to add new Contact'
        Options = [coCanClick, coCanSort, coEditing, coCanInput, coEditorAutoSelect, coPublicUsing, coShowTextFitHint]
        ParentFont = False
        Position = 2
        SlideBounds.Height = 16
        SlideBounds.Left = 60
        SlideBounds.Top = 4
        SlideBounds.Width = 100
        Sorted = False
        SortKind = skAscending
        SortType = stAlphabetic
        VerticalAlignment = vaMiddle
        Visible = True
        Width = 80
        WrapKind = wkEllipsis
        AutoExecute = False
      end
      object TImageColumn
        Alignment = taCenter
        Color = clWindow
        Cursor = crDefault
        DefaultValue = '1'
        DefaultWidth = 80
        DrawingOptions = doNormal
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Footer.Color = clWindow
        Footer.DisplayMode = dmTextOnly
        Footer.FormulaKind = fkNone
        Header.Color = clBtnFace
        Header.Caption = 'Priority'
        Header.DisplayMode = dmTextAndImage
        Header.Glyph.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000B0A090FF6048
          30FF604830FF604830FF604830FF604830FF604830FF604830FF604830FF6048
          30FF604830FF000000002048B080102890FF1030A07000000000B0A090FFFFFF
          FFFFE0E0E0FFE0E0E0FFE0D0D0FFD0C8C0FFD0C0C0FFD0B8B0FFD0B8B0FFD0B8
          B0FF604830FF000000007088E0FF1048FFFF102890FF00000000B0A090FFFFFF
          FFFFD0B8B0FFD0B8A0FFD0B0A0FFC0A890FFC0A090FFC09890FFC09890FFC0A8
          A0FF604830FF000000007088D0807088E0FF2040B05000000000B0A090FFFFFF
          FFFFD0B8B0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC09890FFC0A8
          A0FF604830FF00000000000000002040A0700000000000000000C0A890FFFFFF
          FFFFD0B8B0FFD0B8A0FFD0B0A0FFC0A890FFC0A090FFC09890FFC09890FFC0B0
          A0FF604830FF00000000000000004050B0FF0000000000000000C0A8A0FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8F0FFF0E8E0FFF0E0E0FFC0B8
          B0FF604830FF00000000203890700038F0FF0018607000000000C0B0A0FFFFFF
          FFFFD0C0B0FFD0C0B0FFD0B8B0FFD0B0A0FFD0A8A0FFC0A890FFC0A890FFD0B8
          B0FF604830FF000000002040C0FF0038F0FF002890F000000000D0B0A0FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8F0FFF0F0F0FFD0C0
          C0FF604830FF5068C0705070E0FF0040FFFF0030D0FF00185030D0B8A0FFFFFF
          FFFFE0C8C0FFE0C8C0FFD0C0B0FFD0B8B0FFD0B8B0FFF0E8E0FFD0D0D0FFD0C8
          C0FF604830FF5068C0C05078E0FF1048FFFF0040F0FF00186080D0B8B0FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB0A090FF604830FF6048
          30FF604830FF5068D0FF7090FFFF1050FFFF1040F0FF0028A0F0D0C0B0FFFFFF
          FFFFE0C8C0FFE0C8C0FFE0C8C0FFD0C0B0FFF0E8E0FFC0A890FFD0C8C0FF6048
          30FFD0B0A0906078D0FF8098FFFF3060FFFF1050FFFF1038C0F0E0C0B0FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC0A8A0FF604830FFD0B0
          A090000000007088E0FF90A8F0FF80A0FFFF6080F0FF2040A0E0E0C0B0FFE0C0
          B0FFE0C0B0FFE0C0B0FFE0C0B0FFD0C0B0FFD0B8B0FFD0B0A0FFD0B0A0900000
          0000000000007088C0307088E0FF6078D0FF5068D0FF4068D020000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
        Options = [coCanClick, coCanSort, coEditing]
        ParentFont = False
        Position = 3
        SlideBounds.Height = 16
        SlideBounds.Left = 4
        SlideBounds.Top = 4
        SlideBounds.Width = 20
        Sorted = False
        SortKind = skAscending
        SortType = stNumeric
        VerticalAlignment = vaMiddle
        Visible = True
        Width = 80
        WrapKind = wkEllipsis
        Images = imlGrid
        Transparent = True
      end
      object TDateColumn
        Alignment = taLeftJustify
        Color = clWindow
        Cursor = crDefault
        DefaultValue = '10/21/2003'
        DefaultWidth = 80
        DrawingOptions = doNormal
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Footer.Color = clWindow
        Footer.DisplayMode = dmTextOnly
        Footer.FormulaKind = fkNone
        Header.Color = clBtnFace
        Header.Caption = 'Date'
        Header.DisplayMode = dmTextAndImage
        Header.Glyph.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000006048405060403090504030D0503830FF503830F05038
          30C0503830300000000000000000000000000000000000000000000000000000
          00000000000070585070806050F0C08870FFE0A080FFF0A880FFD09870FFB078
          50FF705030FF5038307000000000000000000000000000000000000000000000
          000080686040907860F0E0B090FFFFC8B0FFFFC8B0FFFFC8B0FFFFC0A0FFF0A8
          80FFD08860FF705030FF50383030000000000000000000000000000000000000
          0000807060A0D0C0B0FFFFE0D0FFFFE0D0FFFFE0D0FFFFD8C0FFFFD0B0FFFFC8
          B0FFF0A880FFB07850FF503830A0000000000000000000000000000000000000
          0000908070D0F0E8E0FFFFF0F0FFFFF0E0FF504840FF504840FF807060FFC098
          90FFFFC0A0FFE09870FF503830E0000000000000000000000000000000000000
          0000A08880FFFFFFFFFFFFF8FFFFFFF8F0FF606060FFC0B0A0FFFFE0D0FFFFD8
          C0FFFFC8B0FFF0B090FF503830FF000000000000000000000000000000000000
          0000A09080D0FFFFFFFFFFFFFFFFFFFFFFFF908080FFD0C8C0FFFFF0E0FFFFE8
          E0FFFFD8C0FFE0B090FF504030F0000000000000000000000000000000000000
          0000A0909090F0F0F0FFFFFFFFFFFFFFFFFFA098A0FFF0E8E0FFFFF8F0FFFFF0
          E0FFFFE0D0FFC09880FF604030A0000000000000000000000000000000000000
          0000A0909040C0C0B0E0FFF8F0FFFFFFFFFFC0B8C0FFFFF8FFFFFFF8F0FFFFF0
          F0FFE0C0B0FF806860F060484040000000000000000000000000000000000000
          000000000000A0909060C0B8B0E0F0E8E0FFF0F0F0FFFFFFFFFFF0F0F0FFD0C0
          C0FF908070F07058506000000000000000000000000000000000000000000000
          00000000000000000000A0909040A0909090A09080D0A08880FF908070D08070
          60A0806860500000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
        Options = [coCanClick, coCanSort, coEditing, coCanInput, coEditorAutoSelect, coPublicUsing]
        ParentFont = False
        Position = 4
        SlideBounds.Height = 0
        SlideBounds.Left = 0
        SlideBounds.Top = 0
        SlideBounds.Width = 0
        Sorted = False
        SortKind = skAscending
        SortType = stDate
        VerticalAlignment = vaMiddle
        Visible = True
        Width = 80
        WrapKind = wkEllipsis
        EmptyCaption = 'none'
        HideWhenEmpty = True
      end
      object TNumericColumn
        Alignment = taRightJustify
        Color = clWindow
        Cursor = crDefault
        DefaultValue = '100'
        DefaultWidth = 80
        DrawingOptions = doNormal
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Footer.Color = clWindow
        Footer.Caption = 'Click Here'
        Footer.DisplayMode = dmTextAndImage
        Footer.Glyph.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000FF0000
          00FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF0000
          0000000000000000000000000000000000000000000000000000504050500000
          00FF000000FF5040506000000000000000000000000050405030000000FF0000
          0000000000000000000000000000000000000000000000000000000000005040
          5050000000FF000000FF50405060000000000000000000000000000000000000
          00000000000000000000804020FF000000000000000000000000000000000000
          000050405050000000FF000000FF504050600000000000000000000000000000
          000000000000B07050FF905030FF804020FF0000000000000000000000000000
          00000000000050405070000000FF000000FF0000000000000000000000000000
          0000C08060F0C08860FFB07860FFB07050FFA05830FF00000000000000000000
          000050405040000000FF000000FF504050500000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000005040
          5040000000FF000000FF50405050000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000504050400000
          00FF000000FF5040505000000000000000000000000050405040000000FF0000
          0000000000000000000000000000000000000000000000000000000000FF0000
          00FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF0000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
        Footer.FormulaKind = fkSum
        Header.Color = clBtnFace
        Header.Caption = 'Sallary'
        Header.DisplayMode = dmTextAndImage
        Header.Glyph.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000A0C8D0601078B0FF1070A0FF205870FF2038
          40FF507890900000000000000000000000000000000000000000E0D8D080C0A8
          A0FFA09080FF907060FF705840FF90A0A0FFD0FFFFFF60D8FFFF40D0FFFF40B8
          F0FF305860FF0000000000000000000000000000000000000000E0D0D0FFFFFF
          FFFFFFF8F0FFFFF0F0FFF0E0D0FFA08870FF1068A0FF1070A0FF205870FF2038
          40FF808890FFA09080FF907060FF705840FFA088707000000000E0D8D080C0A8
          A0FFA09080FF907060FF705840FF90A0A0FFD0FFFFFF60D8FFFF40D0FFFF40B8
          F0FF204860FFFFF8F0FFFFF0E0FFF0E0D0FFA08870FF00000000E0D0D0FFFFFF
          FFFFFFF8F0FFFFF0E0FFF0E0D0FFA08870FF0068A0FF1070A0FF205870FF2030
          40FF8098A0FFA09080FF907060FF705840FFA088707000000000E0D8D070D0B8
          B0FFD0B8B0FFC0A8A0FFA09080FF90A8C0FFC0F0F0FF40D0FFFF30C0FFFF30A8
          F0FF205070FFFFF8F0FFFFF0F0FFF0E0D0FFA08870FF00000000000000000000
          0000000000000000000000000000A0D8F06080B0E0FFA0C0D0FF8098B0FF7080
          A0FF909090FFA09080FF907060FF705840FFA08870800000000000000000D098
          80FFD0988080000000000000000000000000C07040FF0000000000000000E0D0
          D0FFFFFFFFFFFFF8F0FFFFF0E0FFF0E0D0FFA08870FF0000000000000000A050
          20FFD09880FFD09880700000000000000000B05830FFC07040FF00000000E0D8
          D070D0B8B0FFD0B8B0FFC0A8A0FFA09080FFA08870600000000000000000B058
          30FFA05020FFC07040FFD08860FFB0583080B05830FFB05830FFC07040FF0000
          000000000000000000000000000000000000000000000000000000000000B058
          3050C06840FFB06030FFC06030FFB05830FFD07040FFFF9060FFF09060FFC070
          40FF000000000000000000000000000000000000000000000000000000000000
          0000B0583060E07850F0E08860FFE08050FFF08850FFFF9060FFFFA880FFE098
          70FF000000000000000000000000000000000000000000000000000000000000
          000000000000E0805060F0885060E0805090F08850FFFFA880FFE09870FF0000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000D07840FFE09870FF000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000E09060FF00000000000000000000
          0000000000000000000000000000000000000000000000000000}
        Options = [coCanClick, coCanSort, coEditing, coCanInput, coEditorAutoSelect, coPublicUsing]
        ParentFont = False
        Position = 5
        SlideBounds.Height = 16
        SlideBounds.Left = 200
        SlideBounds.Top = 24
        SlideBounds.Width = 80
        Sorted = False
        SortKind = skAscending
        SortType = stNumeric
        VerticalAlignment = vaMiddle
        Visible = True
        Width = 80
        WrapKind = wkEllipsis
        FormatMask = '###,###,###,###'
        Increment = 10.000000000000000000
        Max = 50000
        Min = 0
        TextAfter = ' USD'
      end
      object TProgressColumn
        Alignment = taLeftJustify
        Color = clWindow
        Cursor = crDefault
        DefaultValue = '50'
        DefaultWidth = 80
        DrawingOptions = doNormal
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Footer.Color = clWindow
        Footer.DisplayMode = dmTextOnly
        Footer.FormulaKind = fkNone
        Header.Color = clBtnFace
        Header.Caption = 'Status'
        Header.DisplayMode = dmTextOnly
        Options = [coCanClick, coCanSort]
        ParentFont = False
        Position = 6
        SlideBounds.Height = 14
        SlideBounds.Left = 4
        SlideBounds.Top = 40
        SlideBounds.Width = 180
        Sorted = True
        SortKind = skAscending
        SortType = stNumeric
        VerticalAlignment = vaMiddle
        Visible = True
        Width = 80
        WrapKind = wkEllipsis
        BorderColor = clHighlight
        HideWhenEmpty = True
        Margin = 3
        Max = 100
        ProgressColor = clHighlight
        ProgressHeight = 0
        ProgressStyle = psSolid
        ShowText = True
        Transparent = False
      end
      object colCard: TComboBoxColumn
        Alignment = taLeftJustify
        Color = clWindow
        Cursor = crDefault
        DefaultValue = 'MasterCard'
        DefaultWidth = 80
        DrawingOptions = doNormal
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Footer.Color = clWindow
        Footer.DisplayMode = dmTextOnly
        Footer.FormulaKind = fkNone
        Header.Color = clBtnFace
        Header.Caption = 'Card'
        Header.DisplayMode = dmTextAndImage
        Header.Glyph.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000C0A8A0FF6048
          30FF604830FF604830FF604830FF604830FF604830FF604830FF604830FF6048
          30FF604830FF604830FF604830FF604830FF604830FF604830FFC0B0A0FFF0D0
          C0FF303030FF303030FF303030FF303030FFE0C0B0FFE0C0B0FFE0C0B0FFD0B8
          A0FFD0B8A0FFD0B0A0FFD0B0A0FFD0B0A0FFC0A890FF604830FFC0B0A0FFF0D8
          C0FFF0D0C0FFE0C8B0FF407820FF409840FF104800FFE0C0B0FFE0C0B0FFD0B8
          B0FFD0B8A0FFD0B8A0FFD0B0A0FFD0B0A0FFD0A890FF604830FFC0B0A0FF3030
          30FF303030FFF0D0C0FF407820FF40A050FF004800FFE0C0B0FF303030FF3030
          30FF303030FFD0B0A0FFD0B0A0FF303030FF303030FF604830FFC0B0A0FFF0D8
          D0FFF0D8C0FFF0D0C0FF307020FF50A850FF105810FFD0B8A0FFE0C0B0FFE0C0
          B0FFD0B8B0FFD0B8A0FFD0B0A0FFD0B0A0FFD0B0A0FF604830FFD0B8B0FFF0E0
          D0FFF0E0D0FFE0D0C0FF306820FF50B860FF207020FF909870FFE0C8B0FFE0C8
          B0FFE0C0B0FFE0C0B0FFD0C0B0FFD0B8A0FFD0B8A0FF604830FFD0B8B0FFC0A8
          90FFB0A090FF407030FF40A050FF60C070FF50B060FF206010FF707850FF9078
          60FF907060FF907050FF907050FF906850FF906850FF604830FFD0C0B0FFFFF0
          F0FFA0B090FF206010FF60C070FF60C070FF409040FF50B060FF105000FFFFE0
          D0FFFFE0D0FFFFE0D0FFF0D8C0FFFFD8C0FFF0D8C0FF604830FFD0C0B0FFFFF0
          F0FF407820FF70C880FF409040FF60C070FF106810FF60C070FF105000FFFFE0
          D0FFFFE0D0FFFFE0D0FFFFE0D0FFFFD8D0FFFFD8C0FF604830FFD0C0B0FFFFF0
          F0FF407830FF90D090FF206010FF60C060FF105800FF207010FFE0D8C0FFFFE0
          D0FFD0C8C0FF2078A0FF105070FFD0C0B0FFFFD8C0FF604830FFD0C8B0FFFFF0
          F0FFF0E8E0FF407810FF206810FF70C080FF105800FFFFE8E0FFFFE8E0FFFFE8
          D0FF407090FF60D8F0FF40C0F0FF205880FFFFD8D0FF604830FFD0C8C0FFFFF8
          F0FFFFF0F0FFFFF0F0FF207020FF90C890FF105800FFFFE8E0FFFFE8E0FFFFE8
          E0FF607880FFA0F0FFFF60D8F0FF3078A0FFFFD8D0FF604830FFE0C8C0FFFFF8
          F0FFFFF0F0FFFFF0F0FFD0D8C0FF206010FFC0C8A0FFFFE8E0FFFFE8E0FFFFE8
          E0FFE0D0C0FF707890FF507090FFE0D0C0FFFFE0D0FF604830FFE0C8C0FFFFF8
          F0FFFFF8F0FFFFF0F0FFFFF0F0FFFFF0E0FFFFF0E0FFFFE8E0FFFFE8E0FFFFE8
          E0FFFFE8E0FFFFE0D0FFFFE0D0FFFFE0D0FFFFE0D0FF604830FFE0D0C0FFE0C8
          C0FFE0C8C0FFE0C8C0FFD0C8C0FFD0C0B0FFD0C0B0FFD0C0B0FFD0B8B0FFD0B8
          B0FFD0B8A0FFC0B0A0FFC0B0A0FFC0B0A0FFC0B0A0FFC0A8A0FF}
        Options = [coCanClick, coCanSort, coEditing, coCanInput, coPublicUsing]
        ParentFont = False
        Position = 7
        SlideBounds.Height = 16
        SlideBounds.Left = 450
        SlideBounds.Top = 4
        SlideBounds.Width = 100
        Sorted = False
        SortKind = skAscending
        SortType = stAlphabetic
        VerticalAlignment = vaMiddle
        Visible = True
        Width = 80
        WrapKind = wkEllipsis
        AutoExecute = False
        DropDownCount = 8
        Items.Strings = (
          'Visa'
          'MasterCard'
          'Express'
          'Other')
        ShowImages = False
        Style = cbsDropDownList
      end
      object TRateColumn
        Alignment = taCenter
        Color = clWindow
        Cursor = crDefault
        DefaultValue = '2'
        DefaultWidth = 80
        DrawingOptions = doNormal
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Footer.Color = clWindow
        Footer.DisplayMode = dmTextOnly
        Footer.FormulaKind = fkNone
        Header.Color = clBtnFace
        Header.Caption = 'Score'
        Header.DisplayMode = dmTextOnly
        Options = [coCanClick, coCanSort, coEditing]
        ParentFont = False
        Position = 8
        SlideBounds.Height = 16
        SlideBounds.Left = 300
        SlideBounds.Top = 4
        SlideBounds.Width = 100
        Sorted = False
        SortKind = skAscending
        SortType = stNumeric
        VerticalAlignment = vaMiddle
        Visible = True
        Width = 80
        WrapKind = wkEllipsis
        EmptyGlyph.Data = {
          B6010000424DB60100000000000036000000280000000A0000000C0000000100
          1800000000008001000000000000000000000000000000000000FF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0000FF00FF796E63
          70665D695F5660584F59514850484248413B403A34FF00FF0000FF00FF83766B
          FFF8F0FFF8F0FFF8F0FFF8F0FFF8F0FFF8F04B443DFF00FF0000FF00FF8C8072
          FFF7F0FFF8F0FFF8F0FFF8F0FFF8F0FFF8F0554E46FF00FF0000FF00FF948679
          FBF4EDFBF5EDFCF6EFFEF7EFFFF8F0FFF8F060574FFF00FF0000FF00FF9D8F80
          F6F0EAF6F1EBF8F2ECFAF5EDFDF6EFFFF8F06A6157FF00FF0000FF00FFA49486
          EFEBE7F0ECE8F3EEE9F6F1EBFAF4EDFDF6EF756A5FFF00FF0000FF00FFAA9B8B
          E9E6E3EAE7E4EDE9E5F1EDE8F5F0EBFBF4ED7E7468FF00FF0000FF00FFAF9F90
          E3E1DFE4E2E0E8E5E2EDE9E6F3EEE8F8F2EC887C6FFF00FF0000FF00FFB0A090
          DEDCDCE0DEDEE4E3E0EAE7E4F1ECE7F6F1EB928476FF00FF0000FF00FFB0A090
          B0A090B0A090AD9D8EAA9A8AA596879F9182998C7EFF00FF0000FF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0000}
        Glyph.Data = {
          B6010000424DB60100000000000036000000280000000A0000000C0000000100
          1800000000008001000000000000000000000000000000000000FF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0000FF00FF796E63
          70665D695F5660584F59514850484248413B403A34FF00FF0000FF00FF83766B
          F4A478F3A275F39F70F29B6BF19664F1925E4B443DFF00FF0000FF00FF8C8072
          F5B088F5AD85F5A97FF4A478F39F70F29867554E46FF00FF0000FF00FF948679
          F7BB9AF6B896F6B38EF5AD86F4A77CF3A07160574FFF00FF0000FF00FF9D8F80
          F9C8ABF8C4A5F8BE9DF6B793F5B089F4A77C6A6157FF00FF0000FF00FFA49486
          FAD3BBF9CFB6F8C9ACF7C0A1F6B894F5AE86756A5FFF00FF0000FF00FFAA9B8B
          FBDECBFBD9C4FAD2B9F8C8ADF8BE9DF6B38F7E7468FF00FF0000FF00FFAF9F90
          FDE7D8FCE2D0FBD9C4F9CFB6F8C3A6F6B895887C6FFF00FF0000FF00FFB0A090
          FEEFE3FDE8D8FCDECBFAD3BCF8C7ABF7BB99928476FF00FF0000FF00FFB0A090
          B0A090B0A090AD9D8EAA9A8AA596879F9182998C7EFF00FF0000FF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF0000}
        HideWhenEmpty = False
        Max = 5
        Transparent = True
      end
      object ImageColumn1: TImageColumn
        Alignment = taCenter
        Color = clWindow
        Cursor = crHandPoint
        DefaultValue = '0'
        DefaultWidth = 50
        DrawingOptions = doNormal
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Footer.Color = clWindow
        Footer.DisplayMode = dmTextOnly
        Footer.FormulaKind = fkNone
        Header.Color = clBtnFace
        Header.Caption = 'Delete'
        Header.DisplayMode = dmTextAndImage
        Header.Glyph.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000202020300008009000000040000800100000000000000000000000000000
          0000000000000000000000000000000000100000000000000000000000001010
          100010181080101010FF202020C0100810201010100000000000000000000000
          0000000000001010100040383090101010303030200000000000000000000000
          000020202050201810FF302820FF302820801008101000000000000000000000
          00000008000030282020202820E0101010203030200000000000000000000000
          000040303010202020A0201820F0303030E03030303000000000000000001010
          101010081010303030D020202090202020000000000000000000000000000000
          00000000000030283020202020D0202020FF303030C020182010101010101010
          101020202090303030F030282020000000000000000000000000000000000000
          0000000000000000000030303020302820D0302820FF302830B0201810302020
          20B0303030FF3028207000000000000000000000000000000000000000000000
          000000000000000000000000000030383020302820D0303030FF303030FF4038
          30FF302830E00000000000000000000000000000000000000000000000000000
          00000000000000000000000000000000000030303040303030FF403840FF3030
          30E0302020100000000000000000000000000000000000000000000000000000
          000000000000000000004040400040404030404040D0403830FF303030F03030
          30F0302820B03028201000000000000000000000000000000000000000000000
          0000000000004040400040404070404040FF404040FF505050A0403840304038
          4090404040FF3030309030282010000000000000000000000000000000004040
          402040404040404040B0404040FF404040FF505050B050505010000000004038
          3010504840B0404040FF30383090303030100000000000000000404040004040
          4060404040B0403830FF404040FF504850805048500000000000000000000000
          00003028201040404040504850F0404040A00000000000000000404040004048
          4060404040FF404040F050485050505050000000000000000000000000000000
          0000000000004040400050505020404840700000000000000000000000005048
          5030504850C05048504050485000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
        Options = [coCanClick, coCanSort, coEditing, coPublicUsing]
        ParentFont = False
        Position = 9
        SlideBounds.Height = 16
        SlideBounds.Left = 300
        SlideBounds.Top = 24
        SlideBounds.Width = 100
        Sorted = False
        SortKind = skAscending
        SortType = stNumeric
        VerticalAlignment = vaMiddle
        Visible = True
        Width = 50
        WrapKind = wkEllipsis
        Images = NormalImageList
        Transparent = True
      end
    end
  end
  object ImageList2: TImageList
    Left = 584
    Top = 260
    Bitmap = {
      494C010115001800040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000006000000001002000000000000060
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000C0686000B0586000B0586000B0585000A05050009048
      5000904840008040400070384000703840000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B0A0900060483000604830006048
      30006048300060483000C0687000D0888000C06050005048400080808000E0D8
      D000B0B8B00050404000A0484000804040000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B0A09000FFFFFF00B0A09000B0A0
      9000B0A09000B0A09000C0707000E0909000D08880006050400070606000B0B0
      A000D0D0C00060585000A0484000804040000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B0A09000FFFFFF00FFFFFF00FFF8
      FF00F0F0F000F0E8E000C0788000E098A000E090900060504000605040006050
      40006050400060504000B0585000904850000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B0A09000FFFFFF00FFFFFF00F0E8
      F000A0A0A00070687000D0808000F0A0A000E098A000E0909000D0888000D078
      8000C0707000C0686000B0605000A05050000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B0A09000FFFFFF00F0F0F0009080
      7000A0803000B0582000D0889000F0A8B000D0787000D0606000C0585000B050
      4000B0402000B0483000C0686000A05050000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C0A89000FFFFFF0090909000E098
      400090B8100020B01000D0909000F0B0B000E0707000FFFFFF00FFF8F000F0E8
      E000E0D8D000B0504000C0707000B05850000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C0A8A000FFFFFF0070686000F0D0
      B00060E8400080C01000E098A000FFB8C000F0888000FFFFFF00FFFFFF00FFF8
      F000F0E8E000C0585000A0606000B05860000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C0B0A000FFFFFF0080808000D0E0
      D000A0E8A000F0B85000E0A0A000FFC0C000FF909000FFFFFF00FFFFFF00FFFF
      FF00FFF8F000D060600080404000B05860000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000D0B0A000FFFFFF00E0E0E0006080
      6000C0E0B000D0D88000E0A8A000E0A0A000E098A000D0909000D0889000D080
      8000C0788000C0707000C0687000C06860000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000D0B8A000FFFFFF00FFFFFF00D0D0
      D0007078700060805000C0C8C000F0F0F000B0A09000B0A09000604830000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000D0B8B000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00B0A090006048300060483000604830000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000D0C0B000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00C0A89000D0C8C00060483000D0B0A0000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E0C0B000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00C0A8A00060483000D0B0A000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E0C0B000E0C0B000E0C0B000E0C0
      B000E0C0B000D0C0B000D0B8B000D0B0A000D0B0A00000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000007088900060809000607880005070
      8000506070004058600040485000303840002030300020203000101820001010
      1000101020000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000007088900090A0B00070B0D0000090
      D0000090D0000090D0000090C0001088C0001080B0001080B0002078A0002070
      9000204860000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000008088900080C0D00090A8B00080E0
      FF0060D0FF0050C8FF0050C8FF0040C0F00030B0F00030A8F00020A0E0001090
      D000206880002028300000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000008090A00080D0F00090A8B00090C0
      D00070D8FF0060D0FF0060D0FF0050C8FF0050C0FF0040B8F00030B0F00030A8
      F0001088D0002048600000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000008090A00080D8F00080C8E00090A8
      B00080E0FF0070D0FF0060D8FF0060D0FF0060D0FF0050C8FF0040C0F00040B8
      F00030B0F0002068800010486000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000808080000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000080808000000000008080800000000000000000000000
      0000000000000000000000000000000000008098A00090E0F00090E0FF0090A8
      B00090B8C00070D8FF0060D8FF0060D8FF0060D8FF0060D0FF0050D0FF0050C8
      FF0040B8F00030A0E00040607000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000008080800000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000008098A00090E0F000A0E8FF0080C8
      E00090A8B00080E0FF0080E0FF0080E0FF0080E0FF0080E0FF0080E0FF0080E0
      FF0070D8FF0070D8FF0050A8D000506070000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000008080800000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000090A0A000A0E8F000A0E8FF00A0E8
      FF0090B0C00090B0C00090A8B00090A8B00080A0B00080A0B0008098A0008098
      A0008090A0008090A00080889000708890000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000080808000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000090A0B000A0E8F000A0F0FF00A0E8
      FF00A0E8FF0080D8FF0060D8FF0060D8FF0060D8FF0060D8FF0060D8FF0060D8
      FF00708890000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000080808000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000090A0B000A0F0F000B0F0F000A0F0
      FF00A0E8FF00A0E8FF0070D8FF0090A0A0008098A0008098A0008090A0008090
      9000708890000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000808080000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000090A8B000A0D0E000B0F0F000B0F0
      F000A0F0FF00A0E8FF0090A0B000000000000000000000000000000000000000
      0000000000009068500090685000906850000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000808080000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000090A8B00090A8B00090A8
      B00090A8B00090A8B00090A8B000000000000000000000000000000000000000
      0000000000000000000090685000906850000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000090786000000000000000
      000000000000A090800000000000907860000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000A0908000A088
      8000B09880000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C0C0C000C0686000B058
      5000A0505000A0505000A0505000904850009048400090484000804040008038
      4000803840007038400070383000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D0687000F0909000E080
      8000B048200040302000C0B8B000C0B8B000D0C0C000D0C8C00050505000A040
      3000A0403000A038300070384000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C0A8A000B0806000B080
      6000A0786000A0705000A0684000905840009050300060483000000000006048
      3000000000006048300000000000000000000000000060483000000000006048
      300000000000C0A8A000B0806000B0806000A0786000A0705000A06840009058
      40009050300060483000000000000000000000000000D0707000FF98A000F088
      8000E0808000705850004040300090787000F0E0E000F0E8E00090807000A040
      3000A0404000A040300080384000000000000000000000000000000000000000
      0000000000000000000000000000A05830000000000000000000000000000000
      00000000000000000000000000000000000000000000C0A8A000FFF0F000D0C0
      B000D0C0B000D0C0B000D0B0A000C0A89000C0A8900060483000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000C0A8A000FFF0F000D0C0B000D0C0B000D0C0B000D0B0A000C0A8
      9000C0A8900060483000000000000000000000000000D0787000FFA0A000F090
      9000F0888000705850000000000040403000F0D8D000F0E0D00080786000B048
      4000B0484000A040400080404000000000000000000000000000000000000000
      00000000000000000000D0704000D05820009048200000000000000000000000
      00000000000000000000000000000000000000000000C0B0A000FFF0F000FFF0
      F000FFF0F00080000000F0D8D000F0C8B000C0A8900060483000000000000000
      0000000000006048300000000000000000000000000060483000000000000000
      000000000000C0B0A000FFF0F000FFF0F000FFF0F00080000000F0D8D000F0C8
      B000C0A8900060483000000000000000000000000000D0788000FFA8B000FFA0
      A000F0909000705850007058500070585000705850007060500080686000C058
      5000B0505000B048400080404000000000000000000000000000000000000000
      000000000000D0784000FF986000F0783000D058200090482000000000000000
      00000000000000000000000000000000000000000000D0B0A000FFF8F000FFF8
      F0008000000080000000FFE8E000F0D8D000C0A8900060483000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000D0B0A000FFF8F000FFF8F000FFF0F0008000000080000000F0D8
      D000C0A8900060483000000000000000000000000000E0808000FFB0B000FFB0
      B000FFA0A000F0909000F0888000E0808000E0788000D0707000D0687000C060
      6000C0585000B050500090484000000000000000000000000000000000000000
      0000E0805000FFB89000FFA87000FF986000F0783000D0582000904820000000
      00000000000000000000000000000000000000000000D0B8A000FFF8F0008000
      0000800000008000000080000000800000008000000080000000800000008000
      0000000000006048300000000000000000000000000060483000000000008000
      0000800000008000000080000000800000008000000080000000800000008000
      0000D0B8B00060483000000000000000000000000000E0889000FFB8C000FFB8
      B000D0606000C0605000C0585000C0504000B0503000B0483000A0402000A038
      1000C0606000C05850009048400000000000000000000000000000000000E088
      6000FFC0A000FFC0A000FFB89000FFA87000FF986000E0885000D07040009048
      20000000000000000000000000000000000000000000D0B0A000FFFFFF00FFFF
      FF008000000080000000FFF8F000FFF0F000D0B8B00060483000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000D0B0A000FFFFFF00FFFFFF00FFF8F0008000000080000000FFF0
      F000D0B8B00060483000000000000000000000000000E0909000FFC0C000D068
      6000FFFFFF00FFFFFF00FFF8F000F0F0F000F0E8E000F0D8D000E0D0C000E0C8
      C000A0381000C060600090485000000000000000000000000000E0987000E098
      7000E0987000E0906000FFC0A000FFB89000FFA87000D0582000D0602000E068
      3000E068300000000000000000000000000000000000D0B8A000FFFFFF00FFFF
      FF00FFF8F00080000000FFF8F000FFF0F000D0B8B00060483000000000000000
      0000000000006048300000000000000000000000000060483000000000000000
      000000000000D0B8A000FFFFFF00FFFFFF00FFF8F00080000000FFF8F000FFF0
      F000D0B8B00060483000000000000000000000000000E098A000FFC0C000D070
      7000FFFFFF00FFFFFF00FFFFFF00FFF8F000F0F0F000F0E8E000F0D8D000E0D0
      C000A0402000D0686000A0505000000000000000000000000000000000000000
      000000000000F0A88000FFC0A000FFC0A000FFB89000E0703000000000000000
      00000000000000000000000000000000000000000000D0B0A000FFFFFF00FFFF
      FF00FFF8F000FFF8F000FFF8F000FFF0F000FFE8E00060483000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000D0B0A000FFFFFF00FFFFFF00FFF8F000FFF8F000FFF8F000FFF0
      F000FFE8E00060483000000000000000000000000000F0A0A000FFC0C000E078
      7000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFF8F000F0F0F000F0E8E000F0D8
      D000B0483000D0707000A0505000000000000000000000000000000000000000
      000000000000F0B09000E0A07000E0906000E0805000E0704000000000000000
      00000000000000000000000000000000000000000000C0B0A000C0B0A000C0B0
      A000C0B0A000C0B0A000C0B0A000C0A8A000C0A89000C0A8A000000000006048
      3000000000006048300000000000000000000000000060483000000000006048
      300000000000C0B0A000C0B0A000C0B0A000C0B0A000C0B0A000C0B0A000C0A8
      A000C0A89000C0A8A000000000000000000000000000F0A8A000FFC0C000E080
      8000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFF8F000F0F0F000F0E8
      E000B0503000E0788000A0505000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F0B0B000FFC0C000F088
      9000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFF8F000F0F0
      F000C050400060303000B0585000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F0B0B000FFC0C000FF90
      9000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFF8
      F000C0585000B0586000B0586000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000F0B8B000F0B8B000F0B0
      B000F0B0B000F0A8B000F0A0A000E098A000E0909000E0909000E0889000E080
      8000D0788000D0787000D0707000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000807060009078600090706000000000000000000000000000000000000000
      0000000000000000000000000000000000006048300060483000604830006048
      3000604830007058400080685000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000A0807000A088
      7000D0B0A000D0B0A000C0B0A000B09880006048300000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFF8F000FFF8F000FFF0
      E000FFF0E000FFE8E00090786000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C0988000E0C0B000D0C0
      B000E0D0C000F0E0E000FFF8F000B0988000A090800060483000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFF8FF00FFF8
      F000FFF0F000FFF0E000A0908000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000D0785000C0704000B0684000B0604000A0583000000000000000
      00000000000000000000000000000000000000000000D0B0A000F0F0E000F0E8
      E000F0F0F000FFF8FF00FFF8F000FFFFFF00B0988000A0908000604830000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFF8F000FFF8F000B0A09000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000D0785000F0703000F0703000F0703000A0583000000000000000
      00000000000000000000000000000000000000000000D0A89000FFF8FF00FFFF
      FF00FFFFFF00F0F0F000F0E8E000F0E0E000FFFFFF00B0988000A09080006048
      3000000000000000000000000000000000006048300060483000604830006048
      3000604830006048300060483000604830006048300070584000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000009080700090706000806850006048300060483000000000000000
      0000000000000000000000000000000000000000000000000000E0885000D080
      5000D0785000D0785000FF804000F0703000F0703000A0583000A05030009050
      3000904820000000000000000000000000000000000000000000D0A89000FFFF
      FF00FFFFFF00FFF8FF00F0F0F000F0E8E000F0E0E000FFFFFF00B0988000A090
      800060483000000000000000000000000000F0C0A000F0B89000F0A88000F0A0
      7000F0987000F0906000F0885000F0885000F088500080605000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000090807000E0906000E0703000E068300060483000000000000000
      000000000000000000000000000000000000000000000000000000000000E088
      6000FFC0A000FF987000FF885000FF804000F0703000F0682000F0682000D068
      300000000000000000000000000000000000000000000000000000000000D0A8
      9000FFFFFF00FFFFFF00FFF8FF00F0F0F000F0E8E000F0E0E000FFFFFF00B098
      8000A0908000604830000000000000000000FFE0D000FFD8C000FFC8B000F0C0
      A000F0B8A000F0B09000F0A88000F0A07000F088500080706000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000090807000F0A07000F0906000E070400060483000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000E0886000FFC0A000FFB08000FFA07000F0885000F0703000D06030000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000D0A89000FFFFFF00FFFFFF00FFF8FF00F0F0F000F0E8E000F0E0E000FFFF
      FF00B0988000806050000000000000000000FFF0F000FFE8E000FFE0D000FFD8
      C000FFD0C000F0C8B000F0C0A000F0B09000F0A88000A0908000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000090807000F0B09000F0A08000E080500060483000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000E0886000FFC0A000FFB09000FFA06000D0683000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000D0A89000FFFFFF00FFFFFF00FFF8FF00F0F0F000F0E8E000F0E0
      E000FFFFFF00A08070000000000000000000B0A09000B0A09000B0A09000B098
      9000A0989000A0989000A0908000A0908000A0908000A0908000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000090888000F0B8A000F0B09000E090600060483000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E0885000FFC0A000E070400000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000D0A89000FFFFFF00FFFFFF00FFF8FF00FFF0F000FFF8
      FF00E0D0C000B09080000000000000000000FFFFFF00FFF8F000FFF0F000FFF0
      E000FFE8E000FFE8E000A0807000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000B0A09000907060007058
      400060483000A0888000FFC8B000F0C0A000E0A0800060483000907060008068
      5000705840006048300000000000000000000000000000000000000000000000
      0000000000000000000000000000E08850000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000D0A89000FFFFFF00FFFFFF00FFF8FF00E0D0
      D000B0887000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFF8
      F000FFF0F000FFF0E000B0989000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000B0A09000FFFFFF00C0C0
      C000C0C0C000A0909000FFD0C000FFC8B000F0A8900060483000FFFFFF00C0C0
      C000C0C0C0006048300000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000D0A89000C0A09000B0907000B090
      800000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFF8F000B0908000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C0A8A000FFFFFF00FFFF
      FF00C0C0C000A0989000FFD8C000FFD0C000F0B8A00060483000FFFFFF00FFFF
      FF00C0C0C0006048300000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C0B8B000C0B0A000C0B0A000C0B0
      A000C0A8A000C0A8A000B0A09000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C0B8B000FFFFFF00FFFF
      FF00FFFFFF00B0A0A000FFD8D000FFD8C000FFD0C00060483000FFFFFF00FFFF
      FF00FFFFFF006048300000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000A0887000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000604830000000000000000000A0887000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000060483000000000006048300060483000604830006048
      3000604830006048300000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000070605000F0906000E0805000E070400060483000000000000000
      000000000000000000000000000000000000B0A09000A0887000806050006048
      3000604830006048300060483000604830006048300060483000604830006048
      300060483000604830006048300060483000B0A09000A0887000806050006048
      3000604830006048300060483000604830006048300060483000604830006048
      300060483000604830006048300060483000FFF8F000FFF8F000FFF0E000FFF0
      E000FFE8E0008060500000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000080706000F0A89000E0906000E080500060483000000000000000
      00000000000000000000000000000000000000000000B0A09000FFF8F000F0D8
      D000E0D8D000E0D0C000E0C8C000E0C8C000E0C0B000E0B8B000E0B8A000D0B0
      A000D0A89000D0A89000604830000000000000000000B0A09000FFF8F000F0D8
      D000E0D8D000E0D0C000E0C8C000E0C8C000E0C0B000E0B8B000E0B8A000D0B0
      A000D0A89000D0A890006048300000000000FFFFFF00FFF8FF00FFF8F000FFF0
      F000FFF0E0009078600000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000090887000F0C8B000F0A88000E090600060504000000000000000
      00000000000000000000000000000000000000000000B0A09000FFFFFF00FFF8
      F000FFF0F000F0F0E000F0E8E000F0E0E000F0E0D000F0D8D000F0D0C000F0D0
      C000E0C8C000D0B0A000604830000000000000000000B0A09000FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000D0B0A0006048300000000000FFFFFF00FFFFFF00FFFFFF00FFF8
      F000FFF8F000A090800000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000A0989000FFD8C000F0C0A000F0A8800070504000000000000000
      00000000000000000000000000000000000000000000B0A09000FFFFFF00FFF8
      FF00FFF8F000FFF0F000F0F0F000F0E8E000F0E0E000F0E0D000F0D8D000F0D8
      C000F0D0C000E0B8A000604830000000000000000000B0A09000FFFFFF00FFF8
      FF00FFF8F000FFF0F000F0F0F000F0E8E000F0E0E000F0E0D000F0D8D000F0D8
      C000F0D0C000E0B8A0006048300000000000D0C0B000C0B8B000C0B0A000C0A8
      A000B0A09000A090800000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000A0989000FFE0D000FFD0C000F0C0A00080605000000000000000
      00000000000000000000000000000000000000000000B0A09000FFFFFF00FFFF
      FF00FFF8FF00FFF8F000FFF0F000F0F0F000F0E8E000F0E8E000F0E0D000F0D8
      D000F0D8D000E0C0B000604830000000000000000000B0A09000FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000E0C0B00060483000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000807060006048
      3000604830006048300060483000604830000000000000000000000000000000
      000000000000B0989000A0989000A08880009078700080706000000000000000
      00000000000000000000000000000000000000000000C0A89000FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000E0C8C000604830000000000000000000C0A89000FFFFFF00FFFF
      FF00FFFFFF00FFF8FF00FFF8F000FFF0F000F0F0F000F0E8E000F0E8E000F0E0
      D000F0D8D000E0C8C00060483000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000090807000F0C0
      A000F0B09000F0987000F0885000E07840000000000000000000000000000000
      0000000000000000000000000000100810000000000000000000000000000000
      00000000000000000000000000000000000000000000C0A8A000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFF8FF00FFF8F000FFF8F000FFF0F000F0E8E000F0E8
      E000F0E0D000E0D0C000604830000000000000000000C0A8A000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFF8FF00FFF8F000FFF8F000FFF0F000F0E8E000F0E8
      E000F0E0D000E0D0C00060483000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000A0908000FFD8
      C000FFD0B000F0C0A000F0A88000F09060000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C0A8A000FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000F0D8D000604830000000000000000000C0A8A000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFF8F000FFF8F000FFF0F000F0E8
      E000F0E8E000F0D8D00060483000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000B0989000FFE8
      E000FFE0D000FFD8C000F0C8B000F0B8A0000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C0B0A000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFF8FF00FFF8F000FFF0
      F000F0F0E000F0E0D000604830000000000000000000C0B0A000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFF8FF00FFF8F000FFF0
      F000F0F0E000F0E0D00060483000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000B0989000B098
      9000A09080009088800080706000807060000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D0B0A000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFF8FF00FFF8
      F000FFF0F000F0E8E000604830000000000000000000D0B0A000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFF8FF00FFF8
      F000FFF0F000F0E8E00060483000000000006048300060483000604830006048
      3000604830006048300000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D0B8A000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFF8
      FF00FFF8F000F0E8E000705850000000000000000000D0B8A000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFF8
      FF00FFF8F000F0E8E0007058500000000000FFF8F000FFF8F000FFF0E000FFF0
      E000FFE8E0008068500000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000B0A09000907060007058
      40006048300060483000000000000000000000000000B0A09000907060008068
      50007058400060483000000000000000000000000000D0B0A000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00907860000000000000000000D0B0A000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF009078600000000000FFFFFF00FFF8FF00FFF8F000FFF0
      F000FFF0E0009078700000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000B0A09000FFF8F000FFF0
      E000FFE0D00060483000000000000000000000000000C0B0A000FFF8F000FFF0
      E000FFE0D000604830000000000000000000D0B0A000D0B0A000D0B8A000D0B8
      A000D0B0A000C0B0A000C0B0A000C0B0A000C0B0A000C0A8A000C0A8A000C0A8
      9000C0A89000B0A09000A090800090786000D0B0A000D0B0A000D0B8A000D0B8
      A000D0B0A000C0B0A000C0B0A000C0B0A000C0B0A000C0A8A000C0A8A000C0A8
      9000C0A89000B0A09000A090800090786000FFFFFF00FFFFFF00FFFFFF00FFF8
      F000FFF8F000A090800000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C0A8A000FFFFFF00FFF8
      FF00FFF0E00060483000000000000000000000000000D0C0C000FFFFFF00FFF8
      FF00FFF0E00060483000000000000000000000000000D0B0A000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B0A090000000000000000000D0B0A000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B0A0900000000000D0B8B000C0B0A000C0A8A000C0A8
      A000B0A09000B090800000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C0B8B000FFFFFF00FFFF
      FF00FFF8FF0060483000000000000000000000000000D0C8C000FFFFFF00FFFF
      FF00FFF8FF006048300000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000A0887000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000060483000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B0A09000A0887000806050006048
      3000604830006048300060483000604830006048300060483000604830006048
      3000604830006048300060483000604830000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000B0A09000F0D8D000F0D8
      D000E0D0C000E0C8C000E0C0B000E0C0B000E0B8A000D0B0A000D0A8A000D0A8
      9000D0A08000D098800060483000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000B0A09000FFF8F000FFF0
      F000F0F0F000F0E8E000F0E0E000F0E0D000F0D8D000F0D0C000E0C8C000E0C8
      C000E0C8B000D0A0900060483000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000B0A09000FFFFFF00FFF8
      F000FFF8F000F0F0F000F0E8E000F0E0E000F0E0D000F0D8D000F0D0C000E0D0
      C000E0C8C000D0A8900060483000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000B0A09000FFFFFF00FFFF
      FF00FFF8FF00FFF8F000FFF0F000F0E8E000F0E8E000F0E0D000F0D8D000F0D0
      C000E0D0C000D0B0A00060483000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C0A89000FFFFFF00FFFF
      FF00FFFFFF00FFF8FF00FFF8F000FFF0F000F0E8E000F0E8E000F0E0D000F0D8
      D000F0D8D000E0C0B00060483000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C0A8A000FFFFFF00FFFF
      FF00FFFFFF00FFF8FF00FFF8F000FFF0F000F0E8E000F0E8E000F0E8E000F0E0
      E000F0D8D000E0C8C00060483000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C0A8A000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFF8F000FFF0F000F0F0F000F0E8
      E000F0E0E000E0D0C00060483000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C0B0A000FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000F0D8D00060483000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D0B0A000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFF8FF00FFF8
      F000FFF0F000F0E0E00060483000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D0B8A000FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000F0E0E00070585000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D0B0A000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0090786000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000D0B0A000D0B0A000D0B8A000D0B8
      A000D0B0A000C0B0A000C0B0A000C0B0A000C0B0A000C0A8A000C0A8A000C0A8
      9000C0A89000B0A09000A0908000907860000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D0B0A000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000B0A0900000000000424D3E000000000000003E000000
      2800000040000000600000000100010000000000000300000000000000000000
      000000000000000000000000FFFFFF00FFFF000000000000FC00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000001F000000000000001F000000000000001F000000000000
      003F000000000000007F000000000000FFFFFFFFFFFFFFFF0007FFFFFFFFFFFF
      0007FFFFFFFFE00F0003FFFFFFFFFFFF0003E01FE07FF83F0001F18FF8FFF11F
      0001F18FF8FFF39F0000F18FFC7FF39F0000F01FFC7FF39F0007F18FFE3FF39F
      0007F18FFE3FF39F01F8F18FFF1FF39F81FCE01FFE0FE10FFFBAFFFFFFFFFFFF
      FFC7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8001
      FFFFFFFFFFFF8001FFFF802BA8038001FEFF803FF8038001FC7F803BB8038001
      F83F803FF8038001F01F800BA0038001E00F803FF8038001C007803BB8038001
      F83F803FF8038001F83F802BA8038001FFFFFFFFFFFF8001FFFFFFFFFFFF8001
      FFFFFFFFFFFF8001FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFF
      F00101FFFC7FFFFFC07F01FFFEFFFFFF803F01FFFEFFF83F801F01FFFEFFF83F
      800F003FF83FC007C007003BF83FE00FE0030001F83FF01FF003003BF83FF83F
      F803003FF83FFC7FFC0301FF8003FEFFFE0701FF8003FFFFFF0F01FF8003FFFF
      FFFF01FF8003FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFDBFFD03FFF83F
      0000000003FFF83F8001800103FFF83F8001800103FFF83F8001800103FFF83F
      80018001FFC0F83F80018001FEC0FEFF80018001FC00FEFF80018001FEC0FC7F
      80018001FFC0FEFF8001800103FFFFFF8001800103FF83838001800103FF8383
      0000000003FF8383BFFDBFFD03FF8383FFFFFFFFFFFFFFFFFFFFFFFFFFFFBFFD
      FFFFFFFFFFFF0000003FC00FF0038001FFFFFFFFFFFF80010003000300038001
      FFFFFFFFFFFF8001003FC00FF0038001FFFFFFFFFFFF80010003000300038001
      FFFFFFFFFFFF8001003FC00FF0038001FFFFFFFFFFFF80010003000300038001
      FFFFFFFFFFFF0000FFFFFFFFFFFFBFFD00000000000000000000000000000000
      000000000000}
  end
  object imlGrid: TImageList
    Left = 324
    Top = 256
    Bitmap = {
      494C010102000400040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000001000000001002000000000000010
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C0908000C0909000C090
      8000C0808000B0808000B0787000B0787000B0787000B0707000B0707000A070
      6000A0686000A060600000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C0909000F0D8C000FFF8
      D000FFF0C000FFE8B000FFD8A000FFD0A000FFC09000F0B08000F0A87000E090
      6000C0806000A068600000000000000000000000000080A8C000507080004070
      9000306880003068800030608000305870003058700030587000305870003050
      6000305060003048600000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C0989000D0908000FFF0
      E000FFF8F000FFF8E000FFF8D000FFF0C000FFE8B000FFD8A000FFD09000F0B0
      8000C0706000A068600000000000000000000000000080A8C000D0FFFF00A0E8
      FF0080E0F00080D8F00070D0F00070D0F00070C8F00070C8F00070C8F00060C8
      F00060C0F0003050600000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D0989000FFE8B000D090
      8000F0F0E000FFFFF000FFF8E000FFF8E000FFF0D000FFE8B000F0D0A000C080
      6000F0B89000A070700000000000000000000000000080A8C000C0E8F000B0F8
      FF0090F0FF0090F0FF0090F0FF0090F0FF0090F0FF0090F0FF0090F0FF0080E0
      FF0060B8E0003050600000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D0A09000FFFFE000F0D8
      B000C0A0A000F0F0E000FFF0E000FFF0E000F0E8D000F0D0B000C0787000F0D0
      B000F0D0A000A078700000000000000000000000000080B0C00080B8D00090E0
      F00090F8FF0090F0FF0080E8FF0070E0FF0080E8FF0080E8FF0090F0FF0070D8
      F0004088B0004058600000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D0A8A000F0E8C000D098
      9000A0F8FF00C0A09000C0989000C0888000C0888000B090900070D8FF00B098
      9000F0D0B000B080800000000000000000000000000090B0C000B0E8F00060B8
      D00080E8FF0070E0F00050B0E00030A0D0003090C00070D0F00070D8F0004098
      C00060C0E0004058700000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D0A8A000D0B0A000C0FF
      FF00C0FFFF00B0F8FF00B0F8FF00A0F0FF0090E8FF0080E0FF0070D8FF0070D8
      FF00B0908000A078700000000000000000000000000090B8D000D0FFFF00A0E8
      F00070C8F00050B0E00080D8F00080E8FF0080E8F00040A0C00050C0E00080E0
      F00070C8F0004060700000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D0A8A000A0E8FF00A0E8
      FF00A0E8FF00A0E8FF0090E0FF0080D8FF0080D8F00070D0F00070C8F00060C8
      F00060C8F000B47F870000000000000000000000000090C0D000D0FFFF0090E8
      F00060B8E00080E0F000A0F8FF0090F0FF0090F0FF0090E8FF0050A8D00080E0
      F00070D0F0004060700000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000C7A49D00E0FF
      FF00E0FFFF00F0FFFF00F0FFFF00E0FFFF00C0F8FF00A0F0FF0080E8FF0080E0
      FF00B48F87000000000000000000000000000000000090C0D000C0F8FF0060C0
      E00090E0F000A0F8FF00A0F8FF00A0F8FF00A0F8FF0090F0FF0090E8FF0050A0
      C00060C0E0005068700000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000CBA4
      A400F0FFFF00F0FFFF00FFFFFF00F0FFFF00D0FFFF00B0F8FF0090E8FF00B47F
      8700000000000000000000000000000000000000000090C8D000A0E0F000C0F0
      FF00C0FFFF00C0F8FF00B0F8FF00B0F8FF00B0F8FF00A0F8FF0090F0FF0090E8
      FF004098C0005068700000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000CBA4A400F0FFFF00F0FFFF00F0FFFF00E0FFFF00B0F8FF00B47F87000000
      0000000000000000000000000000000000000000000090C8D000D0F8FF00E0FF
      FF00E0FFFF00E0FFFF00E0FFFF00E0FFFF00E0FFFF00D0FFFF00D0FFFF00B0F8
      FF0090E0F0005070800000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000C7A49D00C3A5A500C3A5A500C0989000C0989000000000000000
      0000000000000000000000000000000000000000000090C8D00090C8D00090C8
      D00090C8D00090C0D00090C0D00090B8D00090B8C00080B0C00080B0C00080A8
      C00080A8C00080A8C00000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000100000000100010000000000800000000000000000000000
      000000000000000000000000FFFFFF00FFFFFFFF00000000FFFFFFFF00000000
      8003FFFF00000000800380030000000080038003000000008003800300000000
      8003800300000000800380030000000080038003000000008003800300000000
      C007800300000000E00F800300000000F01F800300000000F83F800300000000
      FFFFFFFF00000000FFFFFFFF0000000000000000000000000000000000000000
      000000000000}
  end
  object MainMenu1: TMainMenu
    Left = 244
    Top = 200
    object Actions1: TMenuItem
      Caption = '&Actions'
      object urnOnAutoSize1: TMenuItem
        AutoCheck = True
        Caption = '&Auto Size Columns'
        OnClick = urnOnAutoSize1Click
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object SaveSettingsToINIFile1: TMenuItem
        Caption = '&Save To INI File'
        ShortCut = 16467
        OnClick = SaveSettingsToINIFile1Click
      end
      object LoadSettingsFromINIFile1: TMenuItem
        Caption = '&Load From INI File'
        ShortCut = 16460
        OnClick = LoadSettingsFromINIFile1Click
      end
      object N2: TMenuItem
        Caption = '-'
      end
      object Print1: TMenuItem
        Caption = '&Print'
        ShortCut = 16464
        OnClick = Print1Click
      end
      object N3: TMenuItem
        Caption = '-'
      end
      object Exit1: TMenuItem
        Caption = '&Exit'
        OnClick = Exit1Click
      end
    end
    object Edit1: TMenuItem
      Caption = '&Edit'
      object Search1: TMenuItem
        Caption = '&Search'
        OnClick = Search1Click
      end
    end
    object View1: TMenuItem
      Caption = '&View'
      object Footer2: TMenuItem
        AutoCheck = True
        Caption = '&Footer'
        Checked = True
        OnClick = Footer2Click
      end
      object Header2: TMenuItem
        AutoCheck = True
        Caption = '&Header'
        Checked = True
        OnClick = Header2Click
      end
      object InputLine2: TMenuItem
        AutoCheck = True
        Caption = '&Input Line'
        Checked = True
        OnClick = InputLine2Click
      end
      object Indicator1: TMenuItem
        AutoCheck = True
        Caption = 'I&ndicator'
        OnClick = Indicator1Click
      end
      object N4: TMenuItem
        Caption = '-'
      end
      object HideColumnsWithMouse1: TMenuItem
        AutoCheck = True
        Caption = 'Hi&de Columns With Mouse'
        OnClick = HideColumnsWithMouse1Click
      end
      object DisableColumnMoving1: TMenuItem
        AutoCheck = True
        Caption = '&Disable Column Moving'
        OnClick = DisableColumnMoving1Click
      end
    end
    object Select1: TMenuItem
      Caption = '&Select'
      object SelectFullRow2: TMenuItem
        AutoCheck = True
        Caption = '&Select Full Row'
        OnClick = SelectFullRow2Click
      end
      object IndicateSelectedCell1: TMenuItem
        AutoCheck = True
        Caption = '&Indicate Selected Cell'
        OnClick = IndicateSelectedCell1Click
      end
      object N5: TMenuItem
        Caption = '-'
      end
      object MultiSelect1: TMenuItem
        AutoCheck = True
        Caption = '&Multi Select'
        OnClick = MultiSelect1Click
      end
    end
    object Action1: TMenuItem
      Caption = 'Methods'
      object InsertColumn31: TMenuItem
        Caption = 'InsertColumn(3)'
        OnClick = InsertColumn31Click
      end
      object DeleteColumn21: TMenuItem
        Caption = 'DeleteColumn(2)'
        OnClick = DeleteColumn21Click
      end
      object DeleteSelectedRow1: TMenuItem
        AutoLineReduction = maAutomatic
        Caption = 'DeleteSelectedRow'
        OnClick = DeleteSelectedRow1Click
      end
      object Cells12Test1: TMenuItem
        Caption = 'Cells[1,2] := '#39'Test'#39
        OnClick = Cells12Test1Click
      end
      object AddRow201: TMenuItem
        Caption = 'AddRow(10);'
        OnClick = AddRow201Click
      end
      object EditCell261: TMenuItem
        Caption = 'EditCell(2,6);'
        OnClick = EditCell261Click
      end
      object Columns2SortedTrue1: TMenuItem
        Caption = 'Columns[6].Sorted := True'
        OnClick = Columns2SortedTrue1Click
      end
      object Cell24ColorclRed1: TMenuItem
        Caption = 'Cell[2,4].Color := clRed;'
        OnClick = Cell24ColorclRed1Click
      end
    end
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.htm'
    Filter = 'Html Files|*.html;*.htm'
    Title = 'Savet to HTML'
    Left = 624
    Top = 384
  end
  object SaveDialog2: TSaveDialog
    DefaultExt = '*.txt'
    Filter = 'Text file|*.txt'
    Title = 'Save to text file'
    Left = 572
    Top = 356
  end
  object OpenDialog1: TOpenDialog
    DefaultExt = '*.txt'
    Filter = 'Text file|*.txt'
    Title = 'Load from text file'
    Left = 672
    Top = 304
  end
  object NormalImageList: TImageList
    Left = 248
    Top = 296
    Bitmap = {
      494C010101000400040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000001000000001002000000000000010
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000006048300060483000604830006048
      3000604830006048300070584000806850000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFF8F000FFF8
      F000FFF0E000FFF0E000FFE8E000907860000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFF8
      FF00FFF8F000FFF0F000FFF0E000A09080000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFF8F000FFF8F000B0A090000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000006048300060483000604830006048
      3000604830006048300060483000604830006048300060483000705840000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFD8C000F0C0A000F0B89000F0A8
      8000F0A07000F0987000F0906000F0885000F0885000F0885000806050000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFE8E000FFE0D000FFD8C000FFC8
      B000F0C0A000F0B8A000F0B09000F0A88000F0A07000F0885000807060000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFF8F000FFF0F000FFE8E000FFE0
      D000FFD8C000FFD0C000F0C8B000F0C0A000F0B09000F0A88000A09080000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B0A09000B0A09000B0A09000B0A0
      9000B0989000A0989000A0989000A0908000A0908000A0908000A09080000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFF8F000FFF0
      F000FFF0E000FFE8E000FFE8E000A08070000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFF8F000FFF0F000FFF0E000B09890000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFF8F000B09080000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C0B8B000C0B8B000C0B0A000C0B0
      A000C0B0A000C0A8A000C0A8A000B0A090000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000100000000100010000000000800000000000000000000000
      000000000000000000000000FFFFFF00FFFF000000000000FFFF000000000000
      00FF00000000000000FF00000000000000FF00000000000000FF000000000000
      001F000000000000001D0000000000000000000000000000001D000000000000
      001F00000000000000FF00000000000000FF00000000000000FF000000000000
      00FF000000000000FFFF00000000000000000000000000000000000000000000
      000000000000}
  end
  object GridPrint1: TGridPrint
    FromRow = 0
    Associate = GridView1
    HeaderSize = 100
    Margins.Bottom = 20
    Margins.Left = 10
    Margins.Right = 20
    Margins.Top = 10
    Options = [gpoHorzGridLines]
    RowSize = 150
    ToRow = 0
    Left = 412
    Top = 192
  end
  object PrintDialog1: TPrintDialog
    Left = 320
    Top = 172
  end
  object XPManifest1: TXPManifest
    Left = 536
    Top = 192
  end
  object SaveDialog3: TSaveDialog
    DefaultExt = '*.htm'
    Filter = 'Html File|*.htm'
    Title = 'Export To Html'
    Left = 681
    Top = 106
  end
end
