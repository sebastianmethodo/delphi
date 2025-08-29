object Form1: TForm1
  Left = 353
  Top = 182
  Width = 699
  Height = 495
  Caption = 'DBGridView - ZeosDBO'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 691
    Height = 65
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object Label1: TLabel
      Left = 8
      Top = 8
      Width = 34
      Height = 13
      Caption = 'Query:'
    end
    object Memo1: TMemo
      Left = 8
      Top = 28
      Width = 345
      Height = 33
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Verdana'
      Font.Style = []
      Lines.Strings = (
        'SELECT * FROM articles')
      ParentFont = False
      TabOrder = 0
    end
    object Button2: TButton
      Left = 428
      Top = 12
      Width = 93
      Height = 23
      Caption = 'Activate'
      TabOrder = 1
      OnClick = Button2Click
    end
    object Button3: TButton
      Left = 532
      Top = 12
      Width = 93
      Height = 23
      Caption = 'Deactivate'
      TabOrder = 2
      OnClick = Button3Click
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 65
    Width = 691
    Height = 362
    Align = alClient
    BevelOuter = bvNone
    BorderWidth = 4
    TabOrder = 1
    object DBGridView1: TDBGridView
      Left = 4
      Top = 4
      Width = 683
      Height = 354
      Align = alClient
      AppearanceOptions = [aoHideSelection, aoHintMarks]
      AutoScroll = False
      BorderStyle = bsSingle
      EnableVisualStyles = False
      GridStyle = gsReport
      GridLinesColor = clBtnFace
      GridLinesStyle = lsNormal
      HeaderSize = 18
      HeaderStyle = hsAuto
      HideScrollBar = True
      HighlightedTextColor = clHighlightText
      InputSize = 16
      Options = [goHeader, goIndicator]
      RowSize = 16
      ParentColor = False
      SelectionMoveDirection = mdDown
      SlideSize = 80
      TabOrder = 0
      TabStop = True
      WantReturns = False
      DataAwareOptions = [doBufferRecords]
      DataSource = DataSource1
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 427
    Width = 691
    Height = 34
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 2
    object DBNavigator1: TDBNavigator
      Left = 8
      Top = 5
      Width = 200
      Height = 18
      DataSource = DataSource1
      TabOrder = 0
    end
  end
  object ZConnection1: TZConnection
    Port = 0
    AutoCommit = True
    ReadOnly = True
    TransactIsolationLevel = tiNone
    Connected = False
    LoginPrompt = True
    SQLHourGlass = False
    Left = 496
    Top = 204
  end
  object ZQuery1: TZQuery
    Connection = ZConnection1
    RequestLive = False
    CachedUpdates = False
    ParamCheck = True
    Params = <>
    ShowRecordTypes = [utModified, utInserted, utUnmodified]
    UpdateMode = umUpdateChanged
    WhereMode = wmWhereKeyOnly
    Options = [doCalcDefaults]
    Left = 456
    Top = 144
  end
  object DataSource1: TDataSource
    DataSet = ZQuery1
    Left = 180
    Top = 204
  end
  object XPManifest1: TXPManifest
    Left = 432
    Top = 237
  end
end
