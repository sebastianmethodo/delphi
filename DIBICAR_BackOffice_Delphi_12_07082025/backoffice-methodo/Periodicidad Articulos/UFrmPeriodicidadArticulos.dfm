object FrmPeriodicidadArticulos: TFrmPeriodicidadArticulos
  Left = 369
  Top = 161
  Caption = 'Periodicidad de Inventario para Art'#237'culos'
  ClientHeight = 488
  ClientWidth = 685
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnCreate = FormCreate
  TextHeight = 13
  object Button1: TcxButton
    Left = 216
    Top = 447
    Width = 97
    Height = 33
    Caption = 'Aceptar'
    TabOrder = 0
    OnClick = Button1Click
  end
  object Button2: TcxButton
    Left = 360
    Top = 448
    Width = 89
    Height = 33
    Caption = 'Cancelar'
    TabOrder = 1
    OnClick = Button2Click
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 8
    Width = 321
    Height = 289
    Caption = ' Origen '
    TabOrder = 2
    object Label1: TLabel
      Left = 16
      Top = 196
      Width = 36
      Height = 13
      Caption = 'Buscar:'
    end
    object rdb_AllArt: TRadioButton
      Left = 16
      Top = 22
      Width = 185
      Height = 17
      Caption = 'Traspasar por Art'#237'culos'
      TabOrder = 0
      OnClick = rdb_AllArtClick
    end
    object rdb_GrpArt: TRadioButton
      Left = 16
      Top = 232
      Width = 241
      Height = 17
      Caption = 'Traspasar por Grupo Art'#237'culo'
      TabOrder = 1
      OnClick = rdb_GrpArtClick
    end
    object Txt_busca: TEdit
      Left = 56
      Top = 192
      Width = 145
      Height = 21
      TabOrder = 2
      OnChange = Txt_buscaChange
    end
    object cbx_GrpArt: TDBLookupComboBox
      Left = 32
      Top = 248
      Width = 273
      Height = 21
      KeyField = 'id_grupo'
      ListField = 'nombre'
      ListSource = DataSource2
      TabOrder = 3
    end
    object DBGrid1: TDBGrid
      Left = 32
      Top = 40
      Width = 273
      Height = 137
      DataSource = DataSource1
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 4
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'id_articulo'
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'nombre'
          Title.Caption = 'Nombre'
          Visible = True
        end>
    end
  end
  object GroupBox2: TGroupBox
    Left = 384
    Top = 8
    Width = 289
    Height = 289
    Caption = ' Destino '
    TabOrder = 3
    object gr_art: TAdvStringGrid
      Left = 29
      Top = 22
      Width = 257
      Height = 247
      ColCount = 2
      DrawingStyle = gdsClassic
      FixedCols = 0
      RowCount = 2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = gr_artClick
      GridLineColor = 15527152
      GridFixedLineColor = 13947601
      OnDblClickCell = gr_artDblClickCell
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ActiveCellColor = 16575452
      ActiveCellColorTo = 16571329
      ControlLook.FixedGradientFrom = 16645370
      ControlLook.FixedGradientTo = 16445670
      ControlLook.FixedGradientMirrorFrom = 16049884
      ControlLook.FixedGradientMirrorTo = 16247261
      ControlLook.FixedGradientHoverFrom = 16710648
      ControlLook.FixedGradientHoverTo = 16446189
      ControlLook.FixedGradientHoverMirrorFrom = 16049367
      ControlLook.FixedGradientHoverMirrorTo = 15258305
      ControlLook.FixedGradientDownFrom = 15853789
      ControlLook.FixedGradientDownTo = 15852760
      ControlLook.FixedGradientDownMirrorFrom = 15522767
      ControlLook.FixedGradientDownMirrorTo = 15588559
      ControlLook.FixedGradientDownBorder = 14007466
      ControlLook.DropDownHeader.Font.Charset = DEFAULT_CHARSET
      ControlLook.DropDownHeader.Font.Color = clWindowText
      ControlLook.DropDownHeader.Font.Height = -11
      ControlLook.DropDownHeader.Font.Name = 'Tahoma'
      ControlLook.DropDownHeader.Font.Style = []
      ControlLook.DropDownHeader.Visible = True
      ControlLook.DropDownHeader.Buttons = <>
      ControlLook.DropDownFooter.Font.Charset = DEFAULT_CHARSET
      ControlLook.DropDownFooter.Font.Color = clWindowText
      ControlLook.DropDownFooter.Font.Height = -11
      ControlLook.DropDownFooter.Font.Name = 'Tahoma'
      ControlLook.DropDownFooter.Font.Style = []
      ControlLook.DropDownFooter.Visible = True
      ControlLook.DropDownFooter.Buttons = <>
      ControlLook.ToggleSwitch.BackgroundBorderWidth = 1.000000000000000000
      ControlLook.ToggleSwitch.ButtonBorderWidth = 1.000000000000000000
      ControlLook.ToggleSwitch.CaptionFont.Charset = DEFAULT_CHARSET
      ControlLook.ToggleSwitch.CaptionFont.Color = clWindowText
      ControlLook.ToggleSwitch.CaptionFont.Height = -12
      ControlLook.ToggleSwitch.CaptionFont.Name = 'Segoe UI'
      ControlLook.ToggleSwitch.CaptionFont.Style = []
      ControlLook.ToggleSwitch.Shadow = False
      Filter = <>
      FilterDropDown.Font.Charset = DEFAULT_CHARSET
      FilterDropDown.Font.Color = clWindowText
      FilterDropDown.Font.Height = -11
      FilterDropDown.Font.Name = 'Tahoma'
      FilterDropDown.Font.Style = []
      FilterDropDown.TextChecked = 'Checked'
      FilterDropDown.TextUnChecked = 'Unchecked'
      FilterDropDownClear = '(All)'
      FilterEdit.TypeNames.Strings = (
        'Starts with'
        'Ends with'
        'Contains'
        'Not contains'
        'Equal'
        'Not equal'
        'Larger than'
        'Smaller than'
        'Clear')
      FixedColWidth = 18
      FixedRowHeight = 22
      FixedFont.Charset = DEFAULT_CHARSET
      FixedFont.Color = clWindowText
      FixedFont.Height = -11
      FixedFont.Name = 'Tahoma'
      FixedFont.Style = [fsBold]
      FloatFormat = '%.2f'
      HoverButtons.Buttons = <>
      HTMLSettings.ImageFolder = 'images'
      HTMLSettings.ImageBaseName = 'img'
      Look = glCustom
      PrintSettings.DateFormat = 'dd/mm/yyyy'
      PrintSettings.Font.Charset = DEFAULT_CHARSET
      PrintSettings.Font.Color = clWindowText
      PrintSettings.Font.Height = -11
      PrintSettings.Font.Name = 'Tahoma'
      PrintSettings.Font.Style = []
      PrintSettings.FixedFont.Charset = DEFAULT_CHARSET
      PrintSettings.FixedFont.Color = clWindowText
      PrintSettings.FixedFont.Height = -11
      PrintSettings.FixedFont.Name = 'Tahoma'
      PrintSettings.FixedFont.Style = []
      PrintSettings.HeaderFont.Charset = DEFAULT_CHARSET
      PrintSettings.HeaderFont.Color = clWindowText
      PrintSettings.HeaderFont.Height = -11
      PrintSettings.HeaderFont.Name = 'Tahoma'
      PrintSettings.HeaderFont.Style = []
      PrintSettings.FooterFont.Charset = DEFAULT_CHARSET
      PrintSettings.FooterFont.Color = clWindowText
      PrintSettings.FooterFont.Height = -11
      PrintSettings.FooterFont.Name = 'Tahoma'
      PrintSettings.FooterFont.Style = []
      PrintSettings.PageNumSep = '/'
      SearchFooter.Color = 16645370
      SearchFooter.ColorTo = 16247261
      SearchFooter.FindNextCaption = 'Find &next'
      SearchFooter.FindPrevCaption = 'Find &previous'
      SearchFooter.Font.Charset = DEFAULT_CHARSET
      SearchFooter.Font.Color = clWindowText
      SearchFooter.Font.Height = -11
      SearchFooter.Font.Name = 'Tahoma'
      SearchFooter.Font.Style = []
      SearchFooter.HighLightCaption = 'Highlight'
      SearchFooter.HintClose = 'Close'
      SearchFooter.HintFindNext = 'Find next occurrence'
      SearchFooter.HintFindPrev = 'Find previous occurrence'
      SearchFooter.HintHighlight = 'Highlight occurrences'
      SearchFooter.MatchCaseCaption = 'Match case'
      SearchFooter.ResultFormat = '(%d of %d)'
      ShowDesignHelper = False
      SortSettings.HeaderColor = 16579058
      SortSettings.HeaderColorTo = 16579058
      SortSettings.HeaderMirrorColor = 16380385
      SortSettings.HeaderMirrorColorTo = 16182488
      Version = '9.1.2.0'
      ColWidths = (
        18
        239)
      RowHeights = (
        22
        22)
    end
  end
  object Button3: TcxButton
    Left = 337
    Top = 98
    Width = 41
    Height = 25
    Caption = '>'
    TabOrder = 4
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    OnClick = Button3Click
  end
  object Button4: TcxButton
    Left = 336
    Top = 160
    Width = 41
    Height = 25
    Caption = '>>'
    TabOrder = 5
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    OnClick = Button4Click
  end
  object GroupBox3: TGroupBox
    Left = 8
    Top = 304
    Width = 665
    Height = 137
    Caption = ' Seleccione periodicidad para tomar inventario'
    TabOrder = 6
    object pnl_mensual: TPanel
      Left = 136
      Top = 16
      Width = 513
      Height = 113
      BevelInner = bvLowered
      TabOrder = 4
      Visible = False
      object Label3: TLabel
        Left = 32
        Top = 16
        Width = 114
        Height = 13
        Caption = 'Seleccione d'#237'a del mes:'
      end
      object cbx_numdia: TComboBox
        Left = 32
        Top = 32
        Width = 49
        Height = 21
        Style = csDropDownList
        TabOrder = 0
        Items.Strings = (
          '1'
          '2'
          '3'
          '4'
          '5'
          '6'
          '7'
          '8'
          '9'
          '10'
          '11'
          '12'
          '13'
          '14'
          '15'
          '16'
          '17'
          '18'
          '19'
          '20'
          '21'
          '22'
          '23'
          '24'
          '25'
          '26'
          '27'
          '28'
          '29'
          '30'
          '')
      end
    end
    object pnl_semanal: TPanel
      Left = 136
      Top = 16
      Width = 513
      Height = 113
      BevelInner = bvLowered
      TabOrder = 3
      Visible = False
      object Label2: TLabel
        Left = 16
        Top = 16
        Width = 183
        Height = 13
        Caption = 'Seleccione los d'#237'as a tomar inventario:'
      end
      object chk_lu: TCheckBox
        Left = 16
        Top = 54
        Width = 57
        Height = 17
        Caption = 'Lunes'
        TabOrder = 0
      end
      object chk_ma: TCheckBox
        Left = 85
        Top = 54
        Width = 57
        Height = 17
        Caption = 'Martes'
        TabOrder = 1
      end
      object chk_mie: TCheckBox
        Left = 153
        Top = 54
        Width = 73
        Height = 17
        Caption = 'Mi'#233'rcoles'
        TabOrder = 2
      end
      object chk_jue: TCheckBox
        Left = 232
        Top = 54
        Width = 57
        Height = 17
        Caption = 'Jueves'
        TabOrder = 3
      end
      object chk_vie: TCheckBox
        Left = 301
        Top = 54
        Width = 60
        Height = 17
        Caption = 'Viernes'
        TabOrder = 4
      end
      object chk_sab: TCheckBox
        Left = 368
        Top = 54
        Width = 65
        Height = 17
        Caption = 'S'#225'bado'
        TabOrder = 5
      end
      object chk_dmg: TCheckBox
        Left = 440
        Top = 54
        Width = 62
        Height = 17
        Caption = 'Domingo'
        TabOrder = 6
      end
    end
    object rdb_diario: TRadioButton
      Left = 16
      Top = 24
      Width = 113
      Height = 17
      Caption = 'Diario'
      TabOrder = 0
      OnClick = rdb_diarioClick
    end
    object rdb_semanal: TRadioButton
      Left = 16
      Top = 64
      Width = 113
      Height = 17
      Caption = 'Semanal'
      TabOrder = 1
      OnClick = rdb_semanalClick
    end
    object rdb_mensual: TRadioButton
      Left = 16
      Top = 104
      Width = 113
      Height = 17
      Caption = 'Mensual'
      TabOrder = 2
      OnClick = rdb_mensualClick
    end
  end
  object Button5: TcxButton
    Left = 337
    Top = 129
    Width = 41
    Height = 25
    Caption = '<'
    TabOrder = 7
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    OnClick = Button5Click
  end
  object DataSource1: TDataSource
    DataSet = qSS_Query1
    Left = 312
    Top = 24
  end
  object DataSource2: TDataSource
    DataSet = qSS_Query2
    Left = 216
    Top = 232
  end
  object qSS_Query1: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select id_articulo, nombre from articulo where activo=1 order by' +
        ' nombre')
    Left = 360
    Top = 24
  end
  object qSS_Query2: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_grupo, nombre from grupo_articulos order by nombre')
    Left = 336
    Top = 280
  end
  object qSS_Art_inventario: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'Select tipo_inventario,id_articulo,lapso from articulo_inventari' +
        'o')
    Left = 560
    Top = 296
  end
end
