object frmCPremio: TfrmCPremio
  Left = 181
  Top = 98
  BorderStyle = bsDialog
  Caption = 'Configuración de Premios'
  ClientHeight = 522
  ClientWidth = 443
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnActivate = FormActivate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object lbl_Item: TLabel
    Left = 8
    Top = 224
    Width = 153
    Height = 14
    Caption = 'Para editar seleccione item:'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 8
    Width = 425
    Height = 201
    Caption = 'Configuración de premios'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    object lbl_Cod: TLabel
      Left = 8
      Top = 24
      Width = 53
      Height = 14
      Caption = 'ID Premio'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lbl_Tipo: TLabel
      Left = 8
      Top = 64
      Width = 20
      Height = 14
      Caption = 'Tipo'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object lbl_Nombre: TLabel
      Left = 8
      Top = 88
      Width = 37
      Height = 14
      Caption = 'Nombre'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object lbl_Producto: TLabel
      Left = 8
      Top = 136
      Width = 43
      Height = 14
      Caption = 'Producto'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object lbl_Puntaje: TLabel
      Left = 8
      Top = 112
      Width = 35
      Height = 14
      Caption = 'Puntaje'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object lbl_Valor: TLabel
      Left = 8
      Top = 160
      Width = 26
      Height = 14
      Caption = 'Valor'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object txt_cod: TEdit
      Left = 65
      Top = 24
      Width = 37
      Height = 21
      Color = clBtnFace
      Enabled = False
      TabOrder = 0
    end
    object cbx_tipop: TComboBox
      Left = 64
      Top = 64
      Width = 161
      Height = 21
      Style = csDropDownList
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ItemHeight = 13
      ParentFont = False
      TabOrder = 4
      OnChange = cbx_tipopChange
      Items.Strings = (
        'Regalo Producto'
        'Regalo Desc. en %')
    end
    object txt_nombre: TEdit
      Left = 64
      Top = 88
      Width = 329
      Height = 21
      MaxLength = 100
      TabOrder = 5
    end
    object txt_puntaje: TEdit
      Left = 64
      Top = 112
      Width = 49
      Height = 21
      MaxLength = 5
      TabOrder = 6
      OnKeyPress = txt_puntajeKeyPress
    end
    object chk_selecpro: TCheckBox
      Left = 241
      Top = 138
      Width = 176
      Height = 13
      BiDiMode = bdLeftToRight
      Caption = 'Mostrar sólo familia premios'
      Color = clBtnFace
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentBiDiMode = False
      ParentColor = False
      ParentFont = False
      TabOrder = 1
      OnClick = chk_selecproClick
    end
    object dblx_producto: TDBLookupComboBox
      Left = 64
      Top = 136
      Width = 169
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      KeyField = 'id_producto'
      ListField = 'descripcion'
      ListSource = DSpropremio
      ParentFont = False
      ParentShowHint = False
      ShowHint = False
      TabOrder = 7
      OnClick = dblx_productoClick
    end
    object txt_desc: TEdit
      Left = 272
      Top = 176
      Width = 65
      Height = 21
      Enabled = False
      ParentShowHint = False
      ShowHint = False
      TabOrder = 2
      Visible = False
    end
    object txt_idpro: TEdit
      Left = 344
      Top = 176
      Width = 65
      Height = 21
      Enabled = False
      ParentShowHint = False
      ShowHint = False
      TabOrder = 3
      Visible = False
    end
    object cboValor: TDBLookupComboBox
      Left = 64
      Top = 160
      Width = 121
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      KeyField = 'id_tipopago'
      ListField = 'nombre'
      ListSource = DValor
      ParentFont = False
      TabOrder = 8
    end
  end
  object btn_Salir: TBitBtn
    Left = 304
    Top = 488
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Salir'
    TabOrder = 6
    OnClick = btn_SalirClick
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
  object bnt_grabar: TBitBtn
    Left = 224
    Top = 488
    Width = 75
    Height = 25
    Caption = 'Grabar'
    TabOrder = 5
    OnClick = bnt_grabarClick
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
  object btn_Nuevo: TBitBtn
    Left = 144
    Top = 488
    Width = 75
    Height = 25
    Caption = 'Nuevo'
    TabOrder = 4
    OnClick = btn_NuevoClick
  end
  object btn_Borrar: TBitBtn
    Left = 64
    Top = 488
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Eliminar'
    TabOrder = 3
    OnClick = btn_BorrarClick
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
    Top = 240
    Width = 425
    Height = 185
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
    TabOrder = 2
    OnClick = GClick
    Editable = False
    PropCell = ()
    PropCol = ()
    PropRow = ()
    PropFixedCol = ()
    PropFixedRow = ()
  end
  object GroupBox2: TGroupBox
    Left = 8
    Top = 432
    Width = 425
    Height = 49
    Caption = 'Otros puntos'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
    object Label1: TLabel
      Left = 8
      Top = 24
      Width = 191
      Height = 13
      Caption = 'Puntos Virtuales Fecha de Cumpleaños :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object txtPVCumpleanos: TEdit
      Left = 208
      Top = 21
      Width = 81
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 0
      OnKeyPress = txtPVCumpleanosKeyPress
    end
  end
  object Q1: TQuery
    DatabaseName = 'bdpos'
    Left = 360
  end
  object DSpropremio: TDataSource
    DataSet = Qpro
    Left = 288
    Top = 128
  end
  object Qpro: TQuery
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'select id_premio,nombre,factor,puntaje,valor from premio')
    Left = 256
    Top = 128
  end
  object QPremio: TQuery
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'SELECT id_premio,nombre,puntaje,valor  FROM `premio` order by fa' +
        'ctor,nombre')
    Left = 8
    Top = 216
    object IntegerField1: TIntegerField
      FieldName = 'id_premio'
    end
    object IntegerField2: TIntegerField
      FieldName = 'puntaje_premio'
    end
    object FloatField1: TFloatField
      FieldName = 'valor'
    end
    object StringField1: TStringField
      FieldName = 'nombre'
      Size = 100
    end
  end
  object DPremio: TDataSource
    DataSet = QPremio
    Left = 40
    Top = 216
  end
  object QProductos: TQuery
    DatabaseName = 'bdpos'
    Left = 8
    Top = 352
  end
  object Q: TQuery
    DatabaseName = 'bdpos'
    Left = 384
  end
  object DValor: TDataSource
    DataSet = QValor
    Left = 240
    Top = 168
  end
  object QValor: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'select id_tipopago,nombre from tipo_pago where factor=5 and valo' +
        'r<>0 and valor <>'#39#39' and valor is not null order by nombre asc')
    Left = 208
    Top = 168
  end
  object QPuntosVirtuales: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      'SELECT valor FROM parametro WHERE codigo=17')
    Left = 304
    Top = 448
  end
end
