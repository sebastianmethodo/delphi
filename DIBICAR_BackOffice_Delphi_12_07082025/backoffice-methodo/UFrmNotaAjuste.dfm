object FrmNotaAjuste: TFrmNotaAjuste
  Left = 273
  Top = 140
  Caption = 'Notas de Ajuste'
  ClientHeight = 557
  ClientWidth = 882
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnActivate = FormActivate
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object Label1: TLabel
    Left = 240
    Top = 336
    Width = 24
    Height = 13
    Caption = 'Total'
  end
  object Total: TLabel
    Left = 777
    Top = 434
    Width = 8
    Height = 13
    Alignment = taRightJustify
    Caption = '0'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object sImp1: TLabel
    Left = 777
    Top = 410
    Width = 8
    Height = 13
    Alignment = taRightJustify
    Caption = '0'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object SImp2: TLabel
    Left = 972
    Top = 351
    Width = 8
    Height = 13
    Alignment = taRightJustify
    Caption = '0'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    Visible = False
  end
  object SubT: TLabel
    Left = 777
    Top = 386
    Width = 8
    Height = 13
    Alignment = taRightJustify
    Caption = '0'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label11: TLabel
    Left = 561
    Top = 386
    Width = 43
    Height = 13
    Caption = 'SubTotal'
  end
  object Label12: TLabel
    Left = 561
    Top = 410
    Width = 23
    Height = 13
    Caption = 'I.V.A'
  end
  object Label14: TLabel
    Left = 963
    Top = 368
    Width = 36
    Height = 13
    Caption = 'Imp Var'
    Visible = False
  end
  object Label15: TLabel
    Left = 561
    Top = 434
    Width = 24
    Height = 13
    Caption = 'Total'
  end
  object Flag: TLabel
    Left = 963
    Top = 212
    Width = 9
    Height = 13
    Caption = '-1'
    Visible = False
  end
  object DescripcionNota: TLabel
    Left = 320
    Top = 472
    Width = 79
    Height = 13
    Caption = 'DescripcionNota'
    Visible = False
  end
  object Label4: TLabel
    Left = 955
    Top = 43
    Width = 33
    Height = 13
    Caption = 'C'#243'digo'
    Visible = False
  end
  object Label7: TLabel
    Left = 955
    Top = 62
    Width = 89
    Height = 13
    Caption = 'Nombre Proveedor'
    Visible = False
  end
  object Label5: TLabel
    Left = 955
    Top = 81
    Width = 17
    Height = 13
    Caption = 'Rut'
    Visible = False
  end
  object Eliminar: TcxButton
    Left = 803
    Top = 164
    Width = 75
    Height = 25
    Hint = 'Haga click para Eliminar Ingrediente o SubReceta'
    Caption = '&Eliminar'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 0
    OnClick = EliminarClick
  end
  object GroupBox1: TGroupBox
    Left = 4
    Top = 5
    Width = 622
    Height = 116
    TabOrder = 1
    object label2: TLabel
      Left = 12
      Top = 13
      Width = 44
      Height = 13
      Caption = 'N'#176' Docto'
    end
    object Label8: TLabel
      Left = 84
      Top = 13
      Width = 30
      Height = 13
      Caption = 'Fecha'
    end
    object Label9: TLabel
      Left = 212
      Top = 13
      Width = 84
      Height = 13
      Caption = 'Bodega de Ajuste'
    end
    object Label13: TLabel
      Left = 445
      Top = 13
      Width = 41
      Height = 13
      Caption = 'ID_MOV'
      Visible = False
    end
    object Label17: TLabel
      Left = 389
      Top = 13
      Width = 32
      Height = 13
      Caption = 'ID_NA'
      Visible = False
    end
    object txtglosa: TLabel
      Left = 12
      Top = 59
      Width = 100
      Height = 13
      Caption = 'Descripcion / Detalle'
      Visible = False
    end
    object ndocto: TEdit
      Left = 5
      Top = 32
      Width = 73
      Height = 21
      CharCase = ecUpperCase
      TabOrder = 0
      OnKeyPress = ndoctoKeyPress
    end
    object Fecha: TDateTimePicker
      Left = 84
      Top = 32
      Width = 122
      Height = 21
      Date = 36525.000000000000000000
      Time = 0.876870833300927200
      TabOrder = 1
    end
    object eId_mov: TEdit
      Left = 444
      Top = 33
      Width = 57
      Height = 21
      CharCase = ecUpperCase
      Enabled = False
      TabOrder = 2
    end
    object cbBodega: TComboBox
      Left = 212
      Top = 32
      Width = 171
      Height = 21
      Style = csDropDownList
      TabOrder = 3
      OnExit = cbBodegaExit
    end
    object enc: TEdit
      Left = 389
      Top = 32
      Width = 49
      Height = 21
      CharCase = ecUpperCase
      Enabled = False
      TabOrder = 4
    end
    object edglosa: TDBLookupComboBox
      Left = 3
      Top = 78
      Width = 375
      Height = 21
      KeyField = 'ID'
      ListField = 'NOMBRE'
      ListSource = DataSource1
      TabOrder = 5
    end
  end
  object SgIngredientes: TStringGrid
    Left = 4
    Top = 127
    Width = 793
    Height = 254
    ColCount = 10
    DefaultRowHeight = 18
    FixedCols = 0
    RowCount = 2
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goEditing, goTabs]
    TabOrder = 2
    OnDrawCell = SgIngredientesDrawCell
    OnKeyDown = SgIngredientesKeyDown
    OnKeyPress = SgIngredientesKeyPress
    OnSelectCell = SgIngredientesSelectCell
    OnSetEditText = SgIngredientesSetEditText
    ColWidths = (
      32
      175
      49
      48
      35
      59
      51
      50
      64
      64)
  end
  object sgc: TStringGrid
    Left = 116
    Top = 184
    Width = 429
    Height = 169
    ColCount = 8
    DefaultRowHeight = 18
    FixedCols = 0
    RowCount = 2
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goEditing, goTabs]
    ScrollBars = ssVertical
    TabOrder = 3
    Visible = False
    OnKeyDown = SgIngredientesKeyDown
    OnSelectCell = SgIngredientesSelectCell
    ColWidths = (
      32
      175
      34
      48
      35
      59
      58
      50)
  end
  object gbNota: TGroupBox
    Left = 632
    Top = 1
    Width = 161
    Height = 120
    Caption = 'Nota'
    TabOrder = 4
    object rbCCantidad: TRadioButton
      Left = 8
      Top = 16
      Width = 121
      Height = 17
      Caption = 'Por Cantidad'
      Checked = True
      TabOrder = 0
      TabStop = True
      OnClick = rbCCantidadClick
    end
    object rbCPrecio: TRadioButton
      Left = 10
      Top = 40
      Width = 118
      Height = 15
      Caption = 'Por Precio'
      TabOrder = 1
      OnClick = rbCPrecioClick
    end
  end
  object GroupBox2: TGroupBox
    Left = 256
    Top = 384
    Width = 105
    Height = 73
    Caption = 'Nota:'
    TabOrder = 5
    Visible = False
    object Comentario: TLabel
      Left = 8
      Top = 16
      Width = 321
      Height = 49
      AutoSize = False
      Visible = False
      WordWrap = True
    end
  end
  object Button1: TcxButton
    Left = 955
    Top = 292
    Width = 75
    Height = 25
    Caption = 'Ver Arreglo'
    TabOrder = 6
    Visible = False
    OnClick = Button1Click
  end
  object txt_editabodega: TEdit
    Left = 955
    Top = 228
    Width = 49
    Height = 21
    TabOrder = 7
    Visible = False
  end
  object GrillaBorra: TStringGrid
    Left = 156
    Top = 272
    Width = 429
    Height = 97
    ColCount = 8
    DefaultRowHeight = 18
    FixedCols = 0
    RowCount = 2
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goEditing, goTabs]
    ScrollBars = ssVertical
    TabOrder = 8
    Visible = False
    ColWidths = (
      32
      175
      34
      48
      35
      59
      58
      50)
  end
  object chkActivarCodigoBarra: TCheckBox
    Left = 8
    Top = 387
    Width = 161
    Height = 17
    Caption = 'Activar c'#243'digo de barra'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 9
    OnClick = chkActivarCodigoBarraClick
  end
  object grpCodigoBarra: TGroupBox
    Left = 8
    Top = 408
    Width = 445
    Height = 129
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 10
    object lblCodigo: TLabel
      Left = 8
      Top = 23
      Width = 40
      Height = 13
      Caption = 'C'#243'digo'
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object txtCodigo: TEdit
      Left = 56
      Top = 21
      Width = 121
      Height = 21
      Enabled = False
      MaxLength = 100
      TabOrder = 0
      OnKeyDown = txtCodigoKeyDown
    end
    object btnEnter: TcxButton
      Left = 192
      Top = 20
      Width = 89
      Height = 25
      Caption = 'Ingresar'
      Default = True
      Enabled = False
      OptionsImage.Glyph.SourceDPI = 96
      OptionsImage.Glyph.Data = {
        424D560A00000000000036000000280000002400000012000000010020000000
        000000000000C40E0000C40E0000000000000000000000808000008080000080
        8000008080000080800000808000008080000080800000808000008080000080
        8000008080000080800000808000008080000080800000808000008080000080
        8000008080000080800000808000008080000080800000808000008080000080
        8000008080000080800000808000008080000080800000808000008080000080
        8000008080000080800000808000008080000080800000808000008080000080
        8000008080000080800000808000008080000080800000808000008080000080
        8000008080000080800000808000008080000080800000808000008080000080
        800000808000FFFFFFFF00808000008080000080800000808000008080000080
        8000008080000080800000808000008080000080800000808000008080000080
        80000080800000808000800000FF800000FF0080800000808000008080000080
        8000008080000080800000808000008080000080800000808000008080000080
        800000808000008080000080800000808000808080FF808080FFFFFFFFFF0080
        8000008080000080800000808000008080000080800000808000008080000080
        80000080800000808000008080000080800000808000800000FF008000FF0080
        00FF800000FF0080800000808000008080000080800000808000008080000080
        8000008080000080800000808000008080000080800000808000008080008080
        80FF0080800000808000808080FFFFFFFFFF0080800000808000008080000080
        8000008080000080800000808000008080000080800000808000008080000080
        8000800000FF008000FF008000FF008000FF008000FF800000FF008080000080
        8000008080000080800000808000008080000080800000808000008080000080
        80000080800000808000808080FF008080000080800000808000008080008080
        80FFFFFFFFFF0080800000808000008080000080800000808000008080000080
        8000008080000080800000808000800000FF008000FF008000FF008000FF0080
        00FF008000FF008000FF800000FF008080000080800000808000008080000080
        80000080800000808000008080000080800000808000808080FF008080000080
        800000808000008080000080800000808000808080FFFFFFFFFF008080000080
        8000008080000080800000808000008080000080800000808000800000FF0080
        00FF008000FF008000FF00FF00FF008000FF008000FF008000FF008000FF8000
        00FF008080000080800000808000008080000080800000808000008080000080
        8000808080FFFFFFFFFF0080800000808000808080FFFFFFFFFF008080000080
        800000808000808080FFFFFFFFFF008080000080800000808000008080000080
        80000080800000808000008000FF008000FF008000FF00FF00FF0080800000FF
        00FF008000FF008000FF008000FF800000FF0080800000808000008080000080
        800000808000008080000080800000808000808080FFFFFFFFFF008080008080
        80FF00808000808080FFFFFFFFFF0080800000808000808080FFFFFFFFFF0080
        800000808000008080000080800000808000008080000080800000FF00FF0080
        00FF00FF00FF00808000008080000080800000FF00FF008000FF008000FF0080
        00FF800000FF0080800000808000008080000080800000808000008080000080
        8000808080FFFFFFFFFF808080FF008080000080800000808000808080FFFFFF
        FFFF0080800000808000808080FFFFFFFFFF0080800000808000008080000080
        800000808000008080000080800000FF00FF0080800000808000008080000080
        80000080800000FF00FF008000FF008000FF008000FF800000FF008080000080
        80000080800000808000008080000080800000808000808080FF008080000080
        8000008080000080800000808000808080FFFFFFFFFF00808000008080008080
        80FFFFFFFFFF0080800000808000008080000080800000808000008080000080
        800000808000008080000080800000808000008080000080800000FF00FF0080
        00FF008000FF008000FF800000FF008080000080800000808000008080000080
        8000008080000080800000808000008080000080800000808000008080000080
        8000808080FFFFFFFFFF0080800000808000808080FFFFFFFFFF008080000080
        8000008080000080800000808000008080000080800000808000008080000080
        800000808000008080000080800000FF00FF008000FF008000FF008000FF8000
        00FF008080000080800000808000008080000080800000808000008080000080
        80000080800000808000008080000080800000808000808080FFFFFFFFFF0080
        800000808000808080FFFFFFFFFF008080000080800000808000008080000080
        8000008080000080800000808000008080000080800000808000008080000080
        800000FF00FF008000FF008000FF008000FF800000FF00808000008080000080
        8000008080000080800000808000008080000080800000808000008080000080
        80000080800000808000808080FFFFFFFFFF0080800000808000808080FFFFFF
        FFFF008080000080800000808000008080000080800000808000008080000080
        8000008080000080800000808000008080000080800000FF00FF008000FF0080
        00FF008000FF800000FF00808000008080000080800000808000008080000080
        8000008080000080800000808000008080000080800000808000008080008080
        80FFFFFFFFFF0080800000808000808080FFFFFFFFFF00808000008080000080
        8000008080000080800000808000008080000080800000808000008080000080
        8000008080000080800000FF00FF008000FF008000FF800000FF008080000080
        8000008080000080800000808000008080000080800000808000008080000080
        800000808000008080000080800000808000808080FFFFFFFFFF008080008080
        80FFFFFFFFFF0080800000808000008080000080800000808000008080000080
        80000080800000808000008080000080800000808000008080000080800000FF
        00FF008000FF008000FF00808000008080000080800000808000008080000080
        8000008080000080800000808000008080000080800000808000008080000080
        800000808000808080FFFFFFFFFF808080FF0080800000808000008080000080
        8000008080000080800000808000008080000080800000808000008080000080
        80000080800000808000008080000080800000FF00FF00808000008080000080
        8000008080000080800000808000008080000080800000808000008080000080
        8000008080000080800000808000008080000080800000808000808080FF0080
        8000008080000080800000808000008080000080800000808000008080000080
        8000008080000080800000808000008080000080800000808000008080000080
        8000008080000080800000808000008080000080800000808000008080000080
        8000008080000080800000808000008080000080800000808000008080000080
        80000080800000808000008080000080800000808000}
      OptionsImage.NumGlyphs = 2
      TabOrder = 1
      OnClick = btnEnterClick
    end
    object chkIngresarCantidad: TCheckBox
      Left = 8
      Top = 48
      Width = 129
      Height = 17
      Caption = 'Ingresar cantidad'
      Enabled = False
      TabOrder = 2
      OnClick = chkIngresarCantidadClick
    end
  end
  object Txt_FacturaProveedor: TEdit
    Left = 530
    Top = 15
    Width = 74
    Height = 21
    TabOrder = 11
    Text = 'Txt_FacturaProveedor'
    Visible = False
  end
  object txt_idfactura: TEdit
    Left = 955
    Top = 260
    Width = 65
    Height = 21
    TabOrder = 12
    Text = 'txt_idfactura'
    Visible = False
  end
  object bt_agrega: TcxButton
    Left = 803
    Top = 133
    Width = 75
    Height = 25
    Caption = 'Agregar'
    TabOrder = 13
    OnClick = bt_agregaClick
  end
  object GroupBox3: TGroupBox
    Left = 459
    Top = 450
    Width = 334
    Height = 87
    TabOrder = 14
    object bt_imprime: TcxButton
      Left = 102
      Top = 45
      Width = 83
      Height = 31
      Caption = '&Imprimir'
      TabOrder = 0
      OnClick = bt_imprimeClick
    end
    object Volver: TcxButton
      Left = 13
      Top = 45
      Width = 83
      Height = 31
      Caption = '&Salir'
      OptionsImage.NumGlyphs = 2
      TabOrder = 1
      OnClick = VolverClick
    end
    object exp_excel: TCheckBox
      Left = 218
      Top = 59
      Width = 97
      Height = 17
      Caption = 'Exportar Excel'
      TabOrder = 2
    end
    object btnsolicita: TcxButton
      Left = 13
      Top = 8
      Width = 83
      Height = 31
      Caption = '&Solicitud'
      TabOrder = 3
      OnClick = btnsolicitaClick
    end
    object BtnAutorizar: TcxButton
      Left = 102
      Top = 8
      Width = 83
      Height = 31
      Caption = '&Autorizar'
      TabOrder = 4
      OnClick = BtnAutorizarClick
    end
  end
  object edglosaOLD: TEdit
    Left = 955
    Top = 8
    Width = 46
    Height = 21
    AutoSize = False
    MaxLength = 49
    TabOrder = 15
    Visible = False
  end
  object BtnProcesar: TcxButton
    Left = 958
    Top = 323
    Width = 70
    Height = 22
    Caption = '&Procesar'
    TabOrder = 16
    Visible = False
  end
  object CodProv: TEdit
    Left = 955
    Top = 100
    Width = 48
    Height = 21
    CharCase = ecUpperCase
    TabOrder = 17
    Visible = False
    OnExit = CodProvExit
  end
  object Prov: TEdit
    Left = 955
    Top = 127
    Width = 48
    Height = 21
    AutoSize = False
    MaxLength = 49
    TabOrder = 18
    Visible = False
    OnExit = ProvExit
  end
  object Rut: TEdit
    Left = 955
    Top = 154
    Width = 48
    Height = 20
    AutoSize = False
    MaxLength = 9
    TabOrder = 19
    Visible = False
  end
  object Dv: TEdit
    Left = 954
    Top = 180
    Width = 18
    Height = 21
    TabOrder = 20
    Visible = False
  end
  object IdSSLIOHandlerSocketOpenSSL1: TIdSSLIOHandlerSocketOpenSSL
    MaxLineAction = maException
    Port = 0
    DefaultPort = 0
    SSLOptions.Mode = sslmUnassigned
    SSLOptions.VerifyMode = []
    SSLOptions.VerifyDepth = 0
    Left = 673
    Top = 376
  end
  object Guardar: TSaveDialog
    DefaultExt = '.xls'
    Left = 448
    Top = 280
  end
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 632
    Top = 32
  end
  object qSS_Qprov: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select * from proveedor')
    Left = 896
    Top = 48
    object qSS_Qprovid_proveedor: TAutoIncField
      FieldName = 'id_proveedor'
      ReadOnly = True
    end
    object qSS_QprovRUT: TIntegerField
      FieldName = 'RUT'
    end
    object qSS_QprovDV: TWideStringField
      FieldName = 'DV'
      FixedChar = True
      Size = 1
    end
    object qSS_QprovNOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Size = 200
    end
    object qSS_QprovGIRO: TWideStringField
      FieldName = 'GIRO'
      Size = 200
    end
    object qSS_QprovDIRECCION: TWideStringField
      FieldName = 'DIRECCION'
      Size = 200
    end
    object qSS_QprovCOMUNA: TWideStringField
      FieldName = 'COMUNA'
      Size = 60
    end
    object qSS_QprovCIUDAD: TWideStringField
      FieldName = 'CIUDAD'
      Size = 60
    end
    object qSS_QprovTELEFONO_OP1: TWideStringField
      FieldName = 'TELEFONO_OP1'
      Size = 15
    end
    object qSS_QprovTELEFONO_OP2: TWideStringField
      FieldName = 'TELEFONO_OP2'
      Size = 15
    end
    object qSS_QprovFECHA_INGRESO: TWideStringField
      FieldName = 'FECHA_INGRESO'
      Size = 10
    end
    object qSS_QprovFECHA_MOD: TDateField
      FieldName = 'FECHA_MOD'
    end
    object qSS_Qprovid_local: TIntegerField
      FieldName = 'id_local'
    end
    object qSS_QprovSUBIDA_CLOUD: TIntegerField
      FieldName = 'SUBIDA_CLOUD'
    end
  end
  object qSS_Qlee: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select *'
      'from conversion_unid c,unidad u,articulo ar'
      'where c.id_articulo=3'
      'and id_unid_compra=id_unidad')
    Left = 824
    Top = 72
    object qSS_QleeABREV: TWideStringField
      FieldName = 'ABREV'
    end
    object qSS_QleeNOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Size = 15
    end
  end
  object tSSArticulo: TADOTable
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Filter = 'activo=1'
    Filtered = True
    TableName = 'articulo'
    Left = 826
    Top = 17
    object tSSArticuloID_ARTICULO: TAutoIncField
      FieldName = 'ID_ARTICULO'
      ReadOnly = True
    end
    object tSSArticuloNOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Size = 200
    end
    object tSSArticuloprecio: TBCDField
      FieldName = 'precio'
      Precision = 12
      Size = 2
    end
    object tSSArticuloSINICIAL: TFloatField
      FieldName = 'SINICIAL'
    end
    object tSSArticuloSMIN: TFloatField
      FieldName = 'SMIN'
    end
    object tSSArticuloSMAX: TFloatField
      FieldName = 'SMAX'
    end
    object tSSArticuloID_BODEGA: TIntegerField
      FieldName = 'ID_BODEGA'
    end
    object tSSArticuloID_GRUPO: TIntegerField
      FieldName = 'ID_GRUPO'
    end
    object tSSArticuloDESCRIPCION: TWideStringField
      FieldName = 'DESCRIPCION'
      Size = 200
    end
    object tSSArticuloSFINAL: TFloatField
      FieldName = 'SFINAL'
    end
    object tSSArticuloPERIODO: TIntegerField
      FieldName = 'PERIODO'
    end
    object tSSArticuloMARCA: TIntegerField
      FieldName = 'MARCA'
    end
    object tSSArticuloIMPUESTO1: TFloatField
      FieldName = 'IMPUESTO1'
    end
    object tSSArticuloIMPUESTO2: TFloatField
      FieldName = 'IMPUESTO2'
    end
    object tSSArticuloactivo: TIntegerField
      FieldName = 'activo'
    end
    object tSSArticuloULTPRECIO: TFloatField
      FieldName = 'ULTPRECIO'
    end
    object tSSArticuloID_RECETA: TIntegerField
      FieldName = 'ID_RECETA'
    end
    object tSSArticulocostoini: TBCDField
      FieldName = 'costoini'
      Precision = 12
      Size = 2
    end
    object tSSArticulocostoini_anterior: TBCDField
      FieldName = 'costoini_anterior'
      Precision = 12
      Size = 2
    end
    object tSSArticuloid_artpadre: TIntegerField
      FieldName = 'id_artpadre'
    end
    object tSSArticuloCODIGO_BARRA_UCOMPRA: TWideStringField
      FieldName = 'CODIGO_BARRA_UCOMPRA'
      Size = 50
    end
    object tSSArticuloCODIGO_BARRA_UINVENTARIO: TWideStringField
      FieldName = 'CODIGO_BARRA_UINVENTARIO'
      Size = 50
    end
    object tSSArticuloDIAS_REFRIGERADO: TIntegerField
      FieldName = 'DIAS_REFRIGERADO'
    end
    object tSSArticuloDIAS_DESCONGELACION: TIntegerField
      FieldName = 'DIAS_DESCONGELACION'
    end
    object tSSArticuloDIAS_CONGELACION: TIntegerField
      FieldName = 'DIAS_CONGELACION'
    end
    object tSSArticuloDIAS_SECO: TIntegerField
      FieldName = 'DIAS_SECO'
    end
    object tSSArticulocodigo_softland: TWideStringField
      FieldName = 'codigo_softland'
      Size = 50
    end
    object tSSArticuloflete: TBCDField
      FieldName = 'flete'
      Precision = 12
      Size = 2
    end
    object tSSArticuloTRANSFORMADO: TIntegerField
      FieldName = 'TRANSFORMADO'
    end
    object tSSArticuloreduce_imp: TIntegerField
      FieldName = 'reduce_imp'
    end
    object tSSArticuloSUBIDA_CLOUD: TIntegerField
      FieldName = 'SUBIDA_CLOUD'
    end
    object tSSArticuloELIMINADO: TIntegerField
      FieldName = 'ELIMINADO'
    end
    object tSSArticuloDIAS_VENCIMIENTO: TIntegerField
      FieldName = 'DIAS_VENCIMIENTO'
    end
  end
  object Query3: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 896
    Top = 112
  end
  object qryrazones: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select * from razones_ajuste_bodega where activo=1 '
      'order by nombre')
    Left = 688
    Top = 64
    object qryrazonesID: TAutoIncField
      FieldName = 'ID'
      ReadOnly = True
    end
    object qryrazonesNOMBRE: TStringField
      FieldName = 'NOMBRE'
      Size = 250
    end
    object qryrazonesACTIVO: TIntegerField
      FieldName = 'ACTIVO'
    end
    object qryrazonesSUBIDA_CLOUD: TIntegerField
      FieldName = 'SUBIDA_CLOUD'
    end
  end
  object DataSource1: TDataSource
    DataSet = qryrazones
    Left = 736
    Top = 65
  end
end
