object FrmMantenedorStock: TFrmMantenedorStock
  Left = 0
  Top = 0
  Caption = 'Stock M'#237'nimo M'#225'ximo'
  ClientHeight = 496
  ClientWidth = 874
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnActivate = FormActivate
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 385
    Height = 469
    TabOrder = 0
    object Bodega: TDBLookupComboBox
      Left = 79
      Top = 6
      Width = 145
      Height = 21
      KeyField = 'id_bodega'
      ListField = 'nombre'
      ListSource = DataBodega
      TabOrder = 0
    end
    object Articulo: TDBLookupComboBox
      Left = 79
      Top = 33
      Width = 145
      Height = 21
      Enabled = False
      KeyField = 'id_articulo'
      ListField = 'nombre'
      ListSource = DataArticulo
      TabOrder = 1
    end
    object DBResultado: TDBGrid
      Left = 5
      Top = 108
      Width = 377
      Height = 358
      Hint = 'Doble Click Para Mostrar'
      DataSource = DataStockBodega
      Options = [dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'ID_BODEGA'
          Title.Caption = 'ID BODEGA'
          Width = 71
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NOMBRE'
          Width = 192
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'cantidad'
          Title.Caption = 'Cantidad Articulos'
          Visible = True
        end>
    end
    object Descargar: TcxButton
      Left = 13
      Top = 60
      Width = 108
      Height = 25
      Hint = 'Permite Carga / Descarga Masiva'
      Caption = 'Carga / Descarga'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = DescargarClick
    end
    object Buscar: TcxButton
      Left = 271
      Top = 9
      Width = 54
      Height = 26
      Caption = 'Filtrar'
      TabOrder = 4
      OnClick = BuscarClick
    end
    object Button4: TcxButton
      Left = 271
      Top = 41
      Width = 54
      Height = 27
      Caption = 'Cerrar'
      TabOrder = 5
      OnClick = Button4Click
    end
    object RBodega: TRadioButton
      Left = 13
      Top = 10
      Width = 60
      Height = 17
      Caption = 'Bodega'
      Checked = True
      TabOrder = 6
      TabStop = True
      OnClick = RBodegaClick
    end
    object RArticulo: TRadioButton
      Left = 13
      Top = 37
      Width = 68
      Height = 17
      Caption = 'Art'#237'culo'
      TabOrder = 7
      OnClick = RArticuloClick
    end
  end
  object CargaMasiva: TPanel
    Left = 21
    Top = 91
    Width = 330
    Height = 375
    TabOrder = 1
    object GroupBox2: TGroupBox
      Left = 9
      Top = 8
      Width = 314
      Height = 97
      Caption = 'Descargar'
      TabOrder = 0
      object LblBodega: TLabel
        Left = 13
        Top = 65
        Width = 36
        Height = 13
        Caption = 'Bodega'
      end
      object Button3: TcxButton
        Left = 223
        Top = 19
        Width = 77
        Height = 25
        Caption = 'Descargar'
        TabOrder = 0
        OnClick = Button3Click
      end
      object ComboBodega: TDBLookupComboBox
        Left = 59
        Top = 61
        Width = 145
        Height = 21
        KeyField = 'id_bodega'
        ListField = 'nombre'
        ListSource = DataBodega
        TabOrder = 1
      end
      object AllBodega: TRadioButton
        Left = 13
        Top = 17
        Width = 113
        Height = 17
        Caption = '&Todos las Bodegas'
        TabOrder = 2
        OnClick = AllBodegaClick
      end
      object XBodega: TRadioButton
        Left = 13
        Top = 36
        Width = 113
        Height = 17
        Caption = '&Por Bodega'
        TabOrder = 3
        OnClick = XBodegaClick
      end
    end
    object GroupBox3: TGroupBox
      Left = 9
      Top = 127
      Width = 314
      Height = 182
      Caption = 'Carga'
      TabOrder = 1
      object Button2: TcxButton
        Left = 96
        Top = 16
        Width = 108
        Height = 25
        Caption = 'Subir'
        TabOrder = 0
        OnClick = Button2Click
      end
      object Memo1: TMemo
        Left = 3
        Top = 47
        Width = 307
        Height = 130
        Lines.Strings = (
          'Memo1')
        ScrollBars = ssVertical
        TabOrder = 1
      end
    end
    object Button1: TcxButton
      Left = 242
      Top = 315
      Width = 69
      Height = 25
      Caption = 'Cerrar'
      TabOrder = 2
      OnClick = Button1Click
    end
    object ProgressBar1: TProgressBar
      Left = 1
      Top = 357
      Width = 328
      Height = 17
      Align = alBottom
      TabOrder = 3
      ExplicitWidth = 324
    end
  end
  object DataBodega: TDataSource
    DataSet = qSS_Bodega
    Left = 440
  end
  object DataArticulo: TDataSource
    DataSet = qSS_Articulo
    Left = 436
    Top = 64
  end
  object DataStockBodega: TDataSource
    Left = 552
    Top = 144
  end
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 408
    Top = 408
  end
  object OpenDialog1: TOpenDialog
    Filter = 'Excel 2016|*.xlsx|Excel 97|*.xls'
    Left = 162
    Top = 268
  end
  object Guardar: TSaveDialog
    Left = 445
    Top = 408
  end
  object qSS_Bodega: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_bodega, nombre from bodega where merma <> 1')
    Left = 504
    Top = 1
  end
  object qSS_Articulo: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_articulo, nombre from articulo where activo=1')
    Left = 504
    Top = 65
  end
end
