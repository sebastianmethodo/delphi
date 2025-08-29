object FrmConsumoDirecto: TFrmConsumoDirecto
  Left = 350
  Top = 135
  Caption = 'Consumo Directo'
  ClientHeight = 604
  ClientWidth = 532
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
  object Flag: TLabel
    Left = 456
    Top = 256
    Width = 9
    Height = 13
    Caption = '-1'
    Visible = False
  end
  object Flag2: TLabel
    Left = 488
    Top = 256
    Width = 5
    Height = 13
    Caption = 'x'
    Visible = False
  end
  object FlagEditaCant: TLabel
    Left = 512
    Top = 256
    Width = 5
    Height = 13
    Caption = 'x'
    Visible = False
  end
  object SgIngredientes: TStringGrid
    Left = 8
    Top = 151
    Width = 433
    Height = 322
    Hint = 'Haga doble click para Editar Receta'
    ColCount = 6
    FixedCols = 0
    RowCount = 2
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goEditing, goTabs]
    ParentShowHint = False
    ShowHint = True
    TabOrder = 0
    OnDrawCell = SgIngredientesDrawCell
    OnKeyDown = SgIngredientesKeyDown
    OnKeyPress = SgIngredientesKeyPress
    OnMouseUp = SgIngredientesMouseUp
    OnSelectCell = SgIngredientesSelectCell
    ColWidths = (
      24
      47
      174
      54
      47
      77)
  end
  object Unidad: TComboBox
    Left = 314
    Top = 82
    Width = 51
    Height = 21
    TabOrder = 1
    Text = 'Unidad'
    Visible = False
    OnChange = UnidadChange
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 2
    Width = 513
    Height = 145
    TabOrder = 2
    object bo: TLabel
      Left = 12
      Top = 24
      Width = 11
      Height = 13
      Caption = 'ID'
    end
    object bd: TLabel
      Left = 248
      Top = 24
      Width = 62
      Height = 13
      Caption = 'Centro Gasto'
    end
    object Label1: TLabel
      Left = 408
      Top = 24
      Width = 30
      Height = 13
      Caption = 'Fecha'
      Visible = False
    end
    object Label2: TLabel
      Left = 81
      Top = 24
      Width = 96
      Height = 13
      Caption = 'Origen Bodega/C.C.'
    end
    object Label3: TLabel
      Left = 12
      Top = 73
      Width = 53
      Height = 13
      Caption = 'Comentario'
    end
    object Label4: TLabel
      Left = 12
      Top = 104
      Width = 32
      Height = 13
      Caption = 'Cliente'
    end
    object BOri: TComboBox
      Left = 80
      Top = 40
      Width = 153
      Height = 21
      Style = csDropDownList
      TabOrder = 0
    end
    object BDest: TComboBox
      Left = 248
      Top = 40
      Width = 145
      Height = 21
      Style = csDropDownList
      TabOrder = 1
    end
    object Fecha: TDateTimePicker
      Left = 408
      Top = 40
      Width = 89
      Height = 21
      Date = 37769.000000000000000000
      Time = 0.932819791698420900
      TabOrder = 2
      Visible = False
    end
    object eid_mov: TEdit
      Left = 8
      Top = 40
      Width = 57
      Height = 21
      Enabled = False
      TabOrder = 3
    end
    object comentario: TEdit
      Left = 74
      Top = 70
      Width = 423
      Height = 21
      MaxLength = 250
      TabOrder = 4
    end
    object CB_cliente: TDBLookupComboBox
      Left = 74
      Top = 104
      Width = 353
      Height = 21
      KeyField = 'id_cliente'
      ListField = 'nombre'
      ListSource = DataClientes
      TabOrder = 5
    end
  end
  object BtnProcesar: TcxButton
    Left = 351
    Top = 553
    Width = 83
    Height = 32
    Caption = '&Procesar'
    TabOrder = 3
    OnClick = BtnProcesarClick
  end
  object BtnAgregar: TcxButton
    Left = 447
    Top = 201
    Width = 75
    Height = 25
    Hint = 'Haga click para Agregar Ingrediente o SubReceta'
    Caption = 'A&gregar'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 4
    OnClick = BtnAgregarClick
  end
  object Eliminar: TcxButton
    Left = 447
    Top = 249
    Width = 75
    Height = 25
    Hint = 'Haga click para Eliminar Ingrediente o SubReceta'
    Caption = '&Eliminar'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 5
    OnClick = EliminarClick
  end
  object Volver: TcxButton
    Left = 441
    Top = 552
    Width = 83
    Height = 32
    Caption = '&Salir'
    OptionsImage.NumGlyphs = 2
    TabOrder = 6
    OnClick = VolverClick
  end
  object sgc: TStringGrid
    Left = 10
    Top = 230
    Width = 416
    Height = 155
    Hint = 'Haga doble click para Editar Receta'
    ColCount = 6
    FixedCols = 0
    RowCount = 2
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goEditing, goTabs]
    ParentShowHint = False
    ShowHint = True
    TabOrder = 7
    Visible = False
    OnKeyDown = SgIngredientesKeyDown
    OnMouseUp = SgIngredientesMouseUp
    OnSelectCell = SgIngredientesSelectCell
    ColWidths = (
      24
      47
      174
      54
      52
      66)
  end
  object Txt_IdMov: TEdit
    Left = 447
    Top = 296
    Width = 89
    Height = 21
    TabOrder = 8
    Visible = False
  end
  object Txt_IDMovCant: TEdit
    Left = 447
    Top = 323
    Width = 89
    Height = 21
    TabOrder = 9
    Visible = False
  end
  object Id_ConsumoDirecto: TEdit
    Left = 447
    Top = 350
    Width = 49
    Height = 21
    TabOrder = 10
    Visible = False
  end
  object chkActivarCodigoBarra: TCheckBox
    Left = 8
    Top = 486
    Width = 161
    Height = 17
    Caption = 'Activar c'#243'digo de barra'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 11
    OnClick = chkActivarCodigoBarraClick
  end
  object grpCodigoBarra: TGroupBox
    Left = 8
    Top = 509
    Width = 337
    Height = 78
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 12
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
      Left = 64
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
      Caption = 'Enter'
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
  object exp_excel: TCheckBox
    Left = 248
    Top = 486
    Width = 97
    Height = 17
    Caption = 'Exportar Excel'
    TabOrder = 13
  end
  object btnimprimir: TcxButton
    Left = 351
    Top = 509
    Width = 83
    Height = 32
    Caption = '&Imprimir'
    OptionsImage.NumGlyphs = 2
    TabOrder = 14
    OnClick = btnimprimirClick
  end
  object QBarra: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT id_articulo, nombre FROM articulo')
    Left = 448
    Top = 439
    object QBarraid_articulo: TAutoIncField
      FieldName = 'id_articulo'
      ReadOnly = True
    end
    object QBarranombre: TWideStringField
      FieldName = 'nombre'
      Size = 200
    end
  end
  object DataClientes: TDataSource
    DataSet = qSS_QClientes
    Left = 456
    Top = 152
  end
  object Excel: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 336
    Top = 88
  end
  object Guardar: TSaveDialog
    DefaultExt = '.xlsx'
    Left = 488
    Top = 152
  end
  object qSS_QClientes: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_cliente,nombre from clientes')
    Left = 480
    Top = 496
    object qSS_QClientesid_cliente: TAutoIncField
      FieldName = 'id_cliente'
      ReadOnly = True
    end
    object qSS_QClientesnombre: TWideStringField
      FieldName = 'nombre'
      Size = 250
    end
  end
  object tSSTUnidad: TADOTable
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    TableName = 'unidad'
    Left = 448
    Top = 384
    object tSSTUnidadID_UNIDAD: TIntegerField
      FieldName = 'ID_UNIDAD'
    end
    object tSSTUnidadNOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Size = 15
    end
    object tSSTUnidadABREV: TWideStringField
      FieldName = 'ABREV'
    end
    object tSSTUnidadSUBIDA_CLOUD: TIntegerField
      FieldName = 'SUBIDA_CLOUD'
    end
    object tSSTUnidadELIMINADO: TIntegerField
      FieldName = 'ELIMINADO'
    end
  end
  object tSSSubReceta: TADOTable
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    TableName = 'receta'
    Left = 480
    Top = 384
    object tSSSubRecetaID_RECETA: TIntegerField
      FieldName = 'ID_RECETA'
    end
    object tSSSubRecetaNOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Size = 200
    end
    object tSSSubRecetaDESCRIPCION: TWideStringField
      FieldName = 'DESCRIPCION'
      Size = 200
    end
    object tSSSubRecetaFCREACION: TDateField
      FieldName = 'FCREACION'
    end
    object tSSSubRecetaFMODIFICACION: TDateField
      FieldName = 'FMODIFICACION'
    end
    object tSSSubRecetaporciones: TBCDField
      FieldName = 'porciones'
      Precision = 12
      Size = 2
    end
    object tSSSubRecetacostoporcion: TBCDField
      FieldName = 'costoporcion'
      Precision = 12
      Size = 2
    end
    object tSSSubRecetaDESC1: TWideStringField
      FieldName = 'DESC1'
      Size = 100
    end
    object tSSSubRecetaprecio: TBCDField
      FieldName = 'precio'
      Precision = 12
      Size = 2
    end
    object tSSSubRecetaVARIACION_COSTO: TBCDField
      FieldName = 'VARIACION_COSTO'
      Precision = 12
      Size = 2
    end
    object tSSSubRecetaCOSTO_INICIAL: TBCDField
      FieldName = 'COSTO_INICIAL'
      Precision = 12
      Size = 2
    end
    object tSSSubRecetastock: TIntegerField
      FieldName = 'stock'
    end
    object tSSSubRecetaPRODUCCION: TIntegerField
      FieldName = 'PRODUCCION'
    end
    object tSSSubRecetasubida_cloud: TIntegerField
      FieldName = 'subida_cloud'
    end
    object tSSSubRecetaELIMINADO: TIntegerField
      FieldName = 'ELIMINADO'
    end
  end
  object tSSArticulo: TADOTable
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    TableName = 'articulo'
    Left = 512
    Top = 384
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
  object qSS_QCGasto: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'Select * from centro_gasto where id<>0 order by nombre asc;')
    Left = 480
    Top = 440
    object qSS_QCGastoID: TAutoIncField
      FieldName = 'ID'
      ReadOnly = True
    end
    object qSS_QCGastonombre: TStringField
      FieldName = 'nombre'
      Size = 200
    end
    object qSS_QCGastoid_centroingreso: TIntegerField
      FieldName = 'id_centroingreso'
    end
  end
  object qryexecute: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    Left = 448
    Top = 496
  end
end
