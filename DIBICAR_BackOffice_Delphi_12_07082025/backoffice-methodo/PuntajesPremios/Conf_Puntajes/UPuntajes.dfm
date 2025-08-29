object frmPuntajes: TfrmPuntajes
  Left = 218
  Top = 127
  BorderStyle = bsDialog
  Caption = 'Configuración de puntajes'
  ClientHeight = 506
  ClientWidth = 697
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnActivate = FormActivate
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object TAB: TTabbedNotebook
    Left = 8
    Top = 8
    Width = 681
    Height = 489
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    TabFont.Charset = DEFAULT_CHARSET
    TabFont.Color = clBtnText
    TabFont.Height = -11
    TabFont.Name = 'MS Sans Serif'
    TabFont.Style = [fsBold]
    TabOrder = 0
    OnClick = TABClick
    object TTabPage
      Left = 4
      Top = 24
      Caption = 'Configuración de Puntajes'
      object lbl_Item: TLabel
        Left = 8
        Top = 248
        Width = 273
        Height = 14
        Caption = 'Para editar haga doble clic o ENTER sobre un item:'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object grp1: TGroupBox
        Left = 8
        Top = 8
        Width = 657
        Height = 233
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        object lblEditarTipoPuntaje: TLabel
          Left = 488
          Top = 8
          Width = 133
          Height = 13
          Alignment = taCenter
          Caption = 'Nombre tipo de puntaje'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblIDPuntaje: TLabel
          Left = 8
          Top = 24
          Width = 54
          Height = 14
          Caption = 'ID Puntaje'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lblPuntajeDefecto: TLabel
          Left = 160
          Top = 24
          Width = 121
          Height = 13
          Caption = 'Puntaje por defecto :'
        end
        object txtNombreTipoPuntaje: TEdit
          Left = 488
          Top = 24
          Width = 161
          Height = 21
          MaxLength = 100
          TabOrder = 0
        end
        object Panel1: TPanel
          Left = 8
          Top = 56
          Width = 641
          Height = 169
          BevelInner = bvLowered
          BevelOuter = bvNone
          TabOrder = 1
          object Label5: TLabel
            Left = 624
            Top = 40
            Width = 10
            Height = 13
            Caption = '%'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblSiEn: TLabel
            Left = 136
            Top = 128
            Width = 24
            Height = 13
            Caption = 'Si en'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object lblProductos: TLabel
            Left = 304
            Top = 64
            Width = 47
            Height = 13
            Caption = 'productos'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object lblDiasHaVenido: TLabel
            Left = 216
            Top = 128
            Width = 71
            Height = 13
            Caption = 'días ha venido'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object lblVeces: TLabel
            Left = 352
            Top = 128
            Width = 29
            Height = 13
            Caption = 'veces'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object lblEntregar1: TLabel
            Left = 400
            Top = 64
            Width = 39
            Height = 13
            Caption = 'entregar'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object lblEntregar2: TLabel
            Left = 400
            Top = 96
            Width = 39
            Height = 13
            Caption = 'entregar'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object lblEntregar3: TLabel
            Left = 400
            Top = 128
            Width = 39
            Height = 13
            Caption = 'entregar'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object lblPuntos1: TLabel
            Left = 528
            Top = 64
            Width = 35
            Height = 13
            Caption = 'puntos.'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object lblPuntos2: TLabel
            Left = 528
            Top = 96
            Width = 35
            Height = 13
            Caption = 'puntos.'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object lblPuntos3: TLabel
            Left = 528
            Top = 128
            Width = 35
            Height = 13
            Caption = 'puntos.'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object Label1: TLabel
            Left = 624
            Top = 136
            Width = 10
            Height = 13
            Caption = '%'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label2: TLabel
            Left = 624
            Top = 104
            Width = 10
            Height = 13
            Caption = '%'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label3: TLabel
            Left = 624
            Top = 72
            Width = 10
            Height = 13
            Caption = '%'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lblPorcentajeIncidencia: TLabel
            Left = 555
            Top = 8
            Width = 73
            Height = 13
            Alignment = taRightJustify
            Caption = '% Incidencia'
            Color = clSilver
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
          end
          object Label4: TLabel
            Left = 232
            Top = 99
            Width = 8
            Height = 13
            Caption = '$'
          end
          object txtPorCantidadItems: TEdit
            Left = 240
            Top = 64
            Width = 57
            Height = 21
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            MaxLength = 9
            ParentFont = False
            TabOrder = 2
            OnEnter = txtPorCantidadItemsEnter
            OnExit = txtPorCantidadItemsExit
            OnKeyPress = txtPorCantidadItemsKeyPress
          end
          object txtPorPesos: TEdit
            Left = 240
            Top = 96
            Width = 57
            Height = 21
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            MaxLength = 9
            ParentFont = False
            TabOrder = 7
            OnEnter = txtPorPesosEnter
            OnExit = txtPorPesosExit
            OnKeyPress = txtPorPesosKeyPress
          end
          object txtPorDias: TEdit
            Left = 168
            Top = 128
            Width = 41
            Height = 21
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            MaxLength = 9
            ParentFont = False
            TabOrder = 10
            OnKeyPress = txtPorDiasKeyPress
          end
          object txtVeces: TEdit
            Left = 304
            Top = 128
            Width = 33
            Height = 21
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            MaxLength = 9
            ParentFont = False
            TabOrder = 11
            OnKeyPress = txtVecesKeyPress
          end
          object txtFrecuenciaPuntos: TEdit
            Left = 464
            Top = 128
            Width = 57
            Height = 21
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            MaxLength = 9
            ParentFont = False
            TabOrder = 12
            OnEnter = txtFrecuenciaPuntosEnter
            OnExit = txtFrecuenciaPuntosExit
            OnKeyPress = txtFrecuenciaPuntosKeyPress
          end
          object txtPrecioPuntos: TEdit
            Left = 464
            Top = 96
            Width = 57
            Height = 21
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            MaxLength = 9
            ParentFont = False
            TabOrder = 8
            OnEnter = txtPrecioPuntosEnter
            OnExit = txtPrecioPuntosExit
            OnKeyPress = txtPrecioPuntosKeyPress
          end
          object txtItemPuntos: TEdit
            Left = 464
            Top = 64
            Width = 57
            Height = 21
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            MaxLength = 9
            ParentFont = False
            TabOrder = 3
            OnEnter = txtItemPuntosEnter
            OnExit = txtItemPuntosExit
            OnKeyPress = txtItemPuntosKeyPress
          end
          object txtPFrecuencia: TEdit
            Left = 576
            Top = 128
            Width = 41
            Height = 21
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            MaxLength = 3
            ParentFont = False
            TabOrder = 13
            OnExit = txtPFrecuenciaExit
            OnKeyPress = txtPFrecuenciaKeyPress
          end
          object txtPPrecio: TEdit
            Left = 576
            Top = 96
            Width = 41
            Height = 21
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            MaxLength = 3
            ParentFont = False
            TabOrder = 9
            OnExit = txtPPrecioExit
            OnKeyPress = txtPPrecioKeyPress
          end
          object txtPCantidad: TEdit
            Left = 576
            Top = 64
            Width = 41
            Height = 21
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            MaxLength = 3
            ParentFont = False
            TabOrder = 5
            OnExit = txtPCantidadExit
            OnKeyPress = txtPCantidadKeyPress
          end
          object txtPProductos: TEdit
            Left = 576
            Top = 32
            Width = 41
            Height = 21
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            MaxLength = 3
            ParentFont = False
            TabOrder = 0
            OnExit = txtPProductosExit
            OnKeyPress = txtPProductosKeyPress
          end
          object Panel2: TPanel
            Left = 8
            Top = 32
            Width = 121
            Height = 129
            BevelOuter = bvNone
            Color = clSilver
            TabOrder = 4
            object lblPorProductos: TLabel
              Left = 8
              Top = 0
              Width = 66
              Height = 13
              Caption = 'Por productos'
              Color = clSilver
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lblPorCantidadItems: TLabel
              Left = 8
              Top = 32
              Width = 102
              Height = 13
              Caption = 'Por cantidad de items'
              Color = clSilver
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lblPorPrecioTotal: TLabel
              Left = 8
              Top = 64
              Width = 71
              Height = 13
              Caption = 'Por precio total'
              Color = clSilver
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
            object lblPorFrecuencia: TLabel
              Left = 8
              Top = 96
              Width = 69
              Height = 13
              Caption = 'Por frecuencia'
              Color = clSilver
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentColor = False
              ParentFont = False
            end
          end
          object cboCantidadItems: TComboBox
            Left = 136
            Top = 64
            Width = 81
            Height = 21
            Style = csDropDownList
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ItemHeight = 13
            ParentFont = False
            TabOrder = 1
            Items.Strings = (
              'Cada'
              'Al Alcanzar')
          end
          object cboPrecioTotal: TComboBox
            Left = 136
            Top = 96
            Width = 81
            Height = 21
            Style = csDropDownList
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ItemHeight = 13
            ParentFont = False
            TabOrder = 6
            Items.Strings = (
              'Cada'
              'Al Alcanzar')
          end
        end
        object txtIDPuntaje: TEdit
          Left = 81
          Top = 24
          Width = 37
          Height = 21
          Color = clBtnFace
          Enabled = False
          TabOrder = 2
        end
        object chkPuntajeDefecto: TCheckBox
          Left = 304
          Top = 24
          Width = 177
          Height = 17
          TabOrder = 3
          OnClick = chkPuntajeDefectoClick
        end
      end
      object btnCancelar: TBitBtn
        Left = 464
        Top = 428
        Width = 75
        Height = 25
        Cancel = True
        Caption = 'Salir'
        TabOrder = 6
        OnClick = btnCancelarClick
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000120B0000120B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00330000000000
          03333377777777777F333301BBBBBBBB033333773F3333337F3333011BBBBBBB
          0333337F73F333337F33330111BBBBBB0333337F373F33337F333301110BBBBB
          0333337F337F33337F333301110BBBBB0333337F337F33337F333301110BBBBB
          0333337F337F33337F333301110BBBBB0333337F337F33337F333301110BBBBB
          0333337F337F33337F333301110BBBBB0333337F337FF3337F33330111B0BBBB
          0333337F337733337F333301110BBBBB0333337F337F33337F333301110BBBBB
          0333337F3F7F33337F333301E10BBBBB0333337F7F7F33337F333301EE0BBBBB
          0333337F777FFFFF7F3333000000000003333377777777777333}
        NumGlyphs = 2
      end
      object btnGrabar: TBitBtn
        Left = 384
        Top = 428
        Width = 75
        Height = 25
        Caption = 'Grabar'
        TabOrder = 5
        OnClick = btnGrabarClick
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
      object btnNuevo: TBitBtn
        Left = 304
        Top = 428
        Width = 75
        Height = 25
        Caption = 'Nuevo'
        TabOrder = 4
        OnClick = btnNuevoClick
      end
      object btnEliminar: TBitBtn
        Left = 224
        Top = 428
        Width = 75
        Height = 25
        Cancel = True
        Caption = 'Eliminar'
        TabOrder = 3
        OnClick = btnEliminarClick
        Glyph.Data = {
          DE010000424DDE01000000000000760000002800000024000000120000000100
          0400000000006801000000000000000000001000000000000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          333333333333333333333333000033338833333333333333333F333333333333
          0000333911833333983333333388F333333F3333000033391118333911833333
          38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
          911118111118333338F3338F833338F3000033333911111111833333338F3338
          3333F8330000333333911111183333333338F333333F83330000333333311111
          8333333333338F3333383333000033333339111183333333333338F333833333
          00003333339111118333333333333833338F3333000033333911181118333333
          33338333338F333300003333911183911183333333383338F338F33300003333
          9118333911183333338F33838F338F33000033333913333391113333338FF833
          38F338F300003333333333333919333333388333338FFF830000333333333333
          3333333333333333333888330000333333333333333333333333333333333333
          0000}
        NumGlyphs = 2
      end
      object G: TStringAlignGrid
        Left = 8
        Top = 264
        Width = 657
        Height = 145
        DefaultRowHeight = 17
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
        TabOrder = 1
        OnDblClick = GDblClick
        OnKeyPress = GKeyPress
        Editable = False
        PropCell = ()
        PropCol = ()
        PropRow = ()
        PropFixedCol = ()
        PropFixedRow = ()
      end
      object BitBtn1: TBitBtn
        Left = 144
        Top = 428
        Width = 75
        Height = 25
        Caption = 'Editar'
        TabOrder = 2
        OnClick = GDblClick
      end
    end
    object TTabPage
      Left = 4
      Top = 24
      Caption = 'Configuración de Puntos por Productos'
      object GProductos: TDBGrid
        Left = 32
        Top = 40
        Width = 609
        Height = 361
        Color = clWhite
        DataSource = DProductos
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = [fsBold]
        OnCellClick = GProductosCellClick
        OnExit = GProductosExit
        OnKeyUp = GProductosKeyUp
      end
      object chkFamilia: TCheckBox
        Left = 465
        Top = 10
        Width = 176
        Height = 13
        BiDiMode = bdLeftToRight
        Caption = 'Mostrar sólo familia premios'
        Color = clBtnFace
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentBiDiMode = False
        ParentColor = False
        ParentFont = False
        TabOrder = 1
        OnClick = chkFamiliaClick
      end
      object GroupBox1: TGroupBox
        Left = 32
        Top = 408
        Width = 321
        Height = 49
        Caption = 'Buscar productos'
        TabOrder = 2
        object txtBuscar: TEdit
          Left = 16
          Top = 16
          Width = 289
          Height = 21
          TabOrder = 0
          OnChange = txtBuscarChange
          OnEnter = txtBuscarEnter
          OnExit = txtBuscarExit
          OnKeyDown = txtBuscarKeyDown
        end
      end
    end
  end
  object QTipoPuntaje: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select id_tipo, nombre from tipo_puntaje')
    Left = 72
  end
  object QDetalle: TQuery
    DatabaseName = 'bdpos'
    Left = 40
  end
  object QParametro: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select valor from parametro where codigo=16')
    Left = 8
  end
  object QClientes: TQuery
    DatabaseName = 'bdpos'
    Left = 104
  end
  object TProductos: TTable
    Active = True
    DatabaseName = 'bdpos'
    FieldDefs = <
      item
        Name = 'ID_PRODUCTO'
        Attributes = [faRequired]
        DataType = ftInteger
      end
      item
        Name = 'NOMBRE'
        DataType = ftString
        Size = 12
      end
      item
        Name = 'DESCRIPCION'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'ID_FAMILIA'
        DataType = ftInteger
      end
      item
        Name = 'PRECIO1'
        DataType = ftFloat
      end
      item
        Name = 'PRECIO2'
        DataType = ftFloat
      end
      item
        Name = 'PRECIO3'
        DataType = ftFloat
      end
      item
        Name = 'ID_RECETA'
        DataType = ftInteger
      end
      item
        Name = 'PRODFAMREQ'
        DataType = ftInteger
      end
      item
        Name = 'CLASEPRODUCTO'
        DataType = ftInteger
      end
      item
        Name = 'ID_PV'
        DataType = ftInteger
      end
      item
        Name = 'activo'
        DataType = ftInteger
      end
      item
        Name = 'PUNTOS'
        DataType = ftInteger
      end>
    IndexDefs = <
      item
        Name = 'PRIMARY'
        Fields = 'ID_PRODUCTO'
        Options = [ixUnique]
      end
      item
        Name = 'DESCRIP'
        Fields = 'DESCRIPCION'
      end
      item
        Name = 'NOM'
        Fields = 'NOMBRE'
      end>
    IndexName = 'DESCRIP'
    StoreDefs = True
    TableName = 'producto'
    Left = 448
    Top = 8
    object TProductosDESCRIPCION: TStringField
      DisplayLabel = 'Descripción'
      FieldName = 'DESCRIPCION'
      KeyFields = 'DESCRIPCION'
      ReadOnly = True
      Size = 50
    end
    object TProductosPRECIO1: TFloatField
      DisplayLabel = 'Precio 1'
      FieldName = 'PRECIO1'
      ReadOnly = True
    end
    object TProductosPRECIO2: TFloatField
      DisplayLabel = 'Precio 2'
      FieldName = 'PRECIO2'
      ReadOnly = True
    end
    object TProductosPRECIO3: TFloatField
      DisplayLabel = 'Precio 3'
      FieldName = 'PRECIO3'
      ReadOnly = True
    end
    object TProductosPUNTOS: TIntegerField
      DisplayLabel = 'Puntos'
      DisplayWidth = 10
      FieldName = 'PUNTOS'
      OnSetText = TProductosPUNTOSSetText
      MaxValue = 65000
    end
    object TProductosID_FAMILIA: TIntegerField
      FieldName = 'ID_FAMILIA'
      Visible = False
    end
  end
  object DProductos: TDataSource
    DataSet = TProductos
    Left = 488
    Top = 8
  end
  object QPremios: TQuery
    DatabaseName = 'bdpos'
    Left = 656
    Top = 32
  end
end
