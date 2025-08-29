object frmDetalle: TfrmDetalle
  Left = 305
  Top = 156
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Detalle'
  ClientHeight = 343
  ClientWidth = 508
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnActivate = FormActivate
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 8
    Top = 14
    Width = 40
    Height = 13
    Caption = 'C'#243'digo'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label4: TLabel
    Left = 320
    Top = 11
    Width = 104
    Height = 13
    Caption = 'Unidad de Medida'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    Visible = False
  end
  object Label5: TLabel
    Left = 8
    Top = 55
    Width = 68
    Height = 13
    Caption = 'Descripci'#243'n'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object grpProducto: TGroupBox
    Left = 344
    Top = 64
    Width = 145
    Height = 65
    TabOrder = 6
    Visible = False
    object lblIDProducto: TLabel
      Left = 8
      Top = 19
      Width = 57
      Height = 13
      Caption = 'ID Producto'
    end
    object lblNombre: TLabel
      Left = 8
      Top = 43
      Width = 82
      Height = 13
      Caption = 'Nombre producto'
    end
    object Label2: TLabel
      Left = 8
      Top = 99
      Width = 76
      Height = 13
      Caption = 'Nombre art'#237'culo'
    end
    object Label3: TLabel
      Left = 8
      Top = 72
      Width = 51
      Height = 13
      Caption = 'ID Art'#237'culo'
    end
    object lblNombreArticulo: TLabel
      Left = 152
      Top = 77
      Width = 3
      Height = 13
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object txtID: TEdit
      Left = 104
      Top = 16
      Width = 41
      Height = 21
      Color = clWhite
      Enabled = False
      TabOrder = 0
    end
    object txtNombre: TEdit
      Left = 104
      Top = 40
      Width = 209
      Height = 21
      Color = clWhite
      Enabled = False
      TabOrder = 1
    end
    object cbxArticulo: TDBLookupComboBox
      Left = 104
      Top = 96
      Width = 209
      Height = 21
      Color = clBtnFace
      Enabled = False
      KeyField = 'id_articulo'
      ListField = 'nombre'
      ListSource = DArticulos
      TabOrder = 2
      OnClick = cbxArticuloClick
    end
    object txtIDArticulo: TEdit
      Left = 104
      Top = 72
      Width = 41
      Height = 21
      Enabled = False
      TabOrder = 3
    end
    object chkAsociar: TCheckBox
      Left = 336
      Top = 98
      Width = 73
      Height = 17
      Caption = 'Asociar art.'
      TabOrder = 4
      OnClick = chkAsociarClick
    end
  end
  object GDetalle: TDBGrid
    Left = 8
    Top = 80
    Width = 489
    Height = 217
    DataSource = DProductoAsociado
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 3
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = [fsBold]
    OnCellClick = GDetalleCellClick
    OnKeyPress = GDetalleKeyPress
    OnKeyUp = GDetalleKeyUp
    Columns = <
      item
        Expanded = False
        FieldName = 'CODIGO'
        ReadOnly = True
        Title.Caption = 'C'#243'digo'
        Width = 154
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ID_PRODUCTO'
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'DESCRIPCION'
        Title.Caption = 'Descripci'#243'n'
        Width = 299
        Visible = True
      end>
  end
  object txtCodigo: TEdit
    Left = 88
    Top = 8
    Width = 161
    Height = 21
    MaxLength = 100
    TabOrder = 0
    OnExit = txtCodigoExit
    OnKeyUp = txtCodigoKeyUp
  end
  object btnCancelar: TBitBtn
    Left = 400
    Top = 304
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cerrar'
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
    TabOrder = 5
    OnClick = btnCancelarClick
  end
  object btnEnter: TBitBtn
    Left = 264
    Top = 8
    Width = 75
    Height = 25
    Caption = 'Enter'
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
    TabOrder = 1
    OnClick = btnEnterClick
  end
  object btnBorrar: TBitBtn
    Left = 320
    Top = 304
    Width = 75
    Height = 25
    Caption = 'Borrar'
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
    TabOrder = 4
    OnClick = btnBorrarClick
  end
  object chkEscanearEscribir: TCheckBox
    Left = 368
    Top = 25
    Width = 121
    Height = 17
    Caption = 'Escanear y escribir'
    TabOrder = 2
    OnClick = chkEscanearEscribirClick
  end
  object cbx_unidad: TComboBox
    Left = 88
    Top = 314
    Width = 129
    Height = 21
    TabOrder = 7
    Visible = False
  end
  object txt_descripcion: TEdit
    Left = 88
    Top = 48
    Width = 337
    Height = 21
    TabOrder = 8
    OnExit = txt_descripcionExit
  end
  object chkusabalanza: TCheckBox
    Left = 344
    Top = 176
    Width = 161
    Height = 25
    Caption = 'Usa Balanza en el PDV?'
    TabOrder = 9
    Visible = False
  end
  object BitBtn1: TBitBtn
    Left = 240
    Top = 304
    Width = 73
    Height = 25
    Caption = 'Actualizar'
    Glyph.Data = {
      DE010000424DDE01000000000000760000002800000024000000120000000100
      0400000000006801000000000000000000001000000000000000000000000000
      80000080000000808000800000008000800080800000C0C0C000808080000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333444444
      33333333333F8888883F33330000324334222222443333388F3833333388F333
      000032244222222222433338F8833FFFFF338F3300003222222AAAAA22243338
      F333F88888F338F30000322222A33333A2224338F33F8333338F338F00003222
      223333333A224338F33833333338F38F00003222222333333A444338FFFF8F33
      3338888300003AAAAAAA33333333333888888833333333330000333333333333
      333333333333333333FFFFFF000033333333333344444433FFFF333333888888
      00003A444333333A22222438888F333338F3333800003A2243333333A2222438
      F38F333333833338000033A224333334422224338338FFFFF8833338000033A2
      22444442222224338F3388888333FF380000333A2222222222AA243338FF3333
      33FF88F800003333AA222222AA33A3333388FFFFFF8833830000333333AAAAAA
      3333333333338888883333330000333333333333333333333333333333333333
      0000}
    ModalResult = 4
    NumGlyphs = 2
    TabOrder = 10
    OnClick = BitBtn1Click
  end
  object DProductoAsociado: TDataSource
    DataSet = tSSTProductoAsociado
    Left = 392
    Top = 136
  end
  object Timer1: TTimer
    OnTimer = Timer1Timer
    Left = 8
    Top = 304
  end
  object DArticulos: TDataSource
    Left = 304
    Top = 80
  end
  object tSSTProductoAsociado: TADOTable
    Connection = ModuloBD.bd_sqlserver
    TableName = 'producto_asociado'
    Left = 296
    Top = 208
  end
end
