object FrmNotaAjuste: TFrmNotaAjuste
  Left = 273
  Top = 140
  Caption = 'Notas de Ajuste'
  ClientHeight = 569
  ClientWidth = 875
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
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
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
    Left = 712
    Top = 431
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
    Left = 496
    Top = 431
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
    Left = 804
    Top = 248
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
  object Eliminar: TButton
    Left = 794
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
    Left = 2
    Top = 1
    Width = 622
    Height = 124
    TabOrder = 1
    object label2: TLabel
      Left = 9
      Top = 50
      Width = 44
      Height = 13
      Caption = 'N'#176' Docto'
    end
    object Label4: TLabel
      Left = 9
      Top = 10
      Width = 33
      Height = 13
      Caption = 'C'#243'digo'
    end
    object Label5: TLabel
      Left = 381
      Top = 10
      Width = 17
      Height = 13
      Caption = 'Rut'
    end
    object Label6: TLabel
      Left = 468
      Top = 17
      Width = 8
      Height = 29
      Caption = '-'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -24
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label7: TLabel
      Left = 67
      Top = 10
      Width = 89
      Height = 13
      Caption = 'Nombre Proveedor'
    end
    object Label8: TLabel
      Left = 84
      Top = 50
      Width = 30
      Height = 13
      Caption = 'Fecha'
    end
    object Label9: TLabel
      Left = 212
      Top = 50
      Width = 84
      Height = 13
      Caption = 'Bodega de Ajuste'
    end
    object Label13: TLabel
      Left = 445
      Top = 50
      Width = 41
      Height = 13
      Caption = 'ID_MOV'
      Visible = False
    end
    object Label17: TLabel
      Left = 393
      Top = 50
      Width = 32
      Height = 13
      Caption = 'ID_NA'
      Visible = False
    end
    object Lbl_IdFactura: TLabel
      Left = 8
      Top = 99
      Width = 85
      Height = 13
      Caption = 'Factura asociada:'
      Visible = False
    end
    object txtglosa: TLabel
      Left = 9
      Top = 48
      Width = 100
      Height = 13
      Caption = 'Descripcion / Detalle'
    end
    object ndocto: TEdit
      Left = 8
      Top = 65
      Width = 73
      Height = 21
      CharCase = ecUpperCase
      TabOrder = 4
      OnKeyPress = ndoctoKeyPress
    end
    object Prov: TEdit
      Left = 66
      Top = 26
      Width = 304
      Height = 21
      AutoSize = False
      MaxLength = 49
      TabOrder = 1
      OnExit = ProvExit
    end
    object CodProv: TEdit
      Left = 9
      Top = 26
      Width = 48
      Height = 21
      CharCase = ecUpperCase
      TabOrder = 0
      OnExit = CodProvExit
    end
    object Fecha: TDateTimePicker
      Left = 83
      Top = 65
      Width = 122
      Height = 21
      Date = 36525.876870833300000000
      Time = 36525.876870833300000000
      TabOrder = 5
    end
    object Rut: TEdit
      Left = 380
      Top = 26
      Width = 79
      Height = 20
      AutoSize = False
      MaxLength = 9
      TabOrder = 2
    end
    object Dv: TEdit
      Left = 484
      Top = 26
      Width = 18
      Height = 21
      TabOrder = 3
    end
    object eId_mov: TEdit
      Left = 445
      Top = 64
      Width = 57
      Height = 21
      CharCase = ecUpperCase
      Enabled = False
      TabOrder = 6
    end
    object cbBodega: TComboBox
      Left = 211
      Top = 64
      Width = 171
      Height = 21
      Style = csDropDownList
      TabOrder = 7
      OnExit = cbBodegaExit
    end
    object enc: TEdit
      Left = 392
      Top = 64
      Width = 49
      Height = 21
      CharCase = ecUpperCase
      Enabled = False
      TabOrder = 8
    end
    object cbx_factura: TDBLookupComboBox
      Left = 96
      Top = 96
      Width = 409
      Height = 21
      KeyField = 'id_factura'
      ListField = 'glosa'
      ListSource = DS_FACTURA
      TabOrder = 9
      Visible = False
      OnClick = cbx_facturaClick
    end
    object edglosa: TEdit
      Left = 10
      Top = 65
      Width = 493
      Height = 21
      AutoSize = False
      MaxLength = 49
      TabOrder = 10
    end
  end
  object SgIngredientes: TStringGrid
    Left = 0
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
    Height = 124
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
  object Button1: TButton
    Left = 796
    Top = 328
    Width = 75
    Height = 25
    Caption = 'Ver Arreglo'
    TabOrder = 6
    Visible = False
    OnClick = Button1Click
  end
  object txt_editabodega: TEdit
    Left = 796
    Top = 264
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
    Height = 122
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 10
    OnClick = grpCodigoBarraClick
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
    object btnEnter: TBitBtn
      Left = 192
      Top = 20
      Width = 89
      Height = 25
      Caption = 'Ingresar'
      Default = True
      Enabled = False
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
    Top = 65
    Width = 121
    Height = 21
    TabOrder = 11
    Text = 'Txt_FacturaProveedor'
    Visible = False
  end
  object txt_idfactura: TEdit
    Left = 796
    Top = 296
    Width = 65
    Height = 21
    TabOrder = 12
    Text = 'txt_idfactura'
    Visible = False
  end
  object bt_agrega: TButton
    Left = 794
    Top = 136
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
    Height = 80
    TabOrder = 14
    object bt_imprime: TBitBtn
      Left = 191
      Top = 36
      Width = 83
      Height = 31
      Caption = '&Imprimir'
      TabOrder = 0
      OnClick = bt_imprimeClick
    end
    object BtnProcesar: TBitBtn
      Left = 13
      Top = 36
      Width = 83
      Height = 31
      Caption = '&Procesar'
      TabOrder = 1
      OnClick = BtnProcesarClick
    end
    object Volver: TBitBtn
      Left = 102
      Top = 36
      Width = 83
      Height = 31
      Caption = '&Salir'
      NumGlyphs = 2
      TabOrder = 2
      OnClick = VolverClick
    end
    object exp_excel: TCheckBox
      Left = 18
      Top = 9
      Width = 97
      Height = 17
      Caption = 'Exportar Excel'
      TabOrder = 3
    end
    object btnsolicita: TBitBtn
      Left = 253
      Top = 8
      Width = 83
      Height = 31
      Caption = '&Solicitud'
      TabOrder = 4
      Visible = False
      OnClick = btnsolicitaClick
    end
    object BtnAutorizar: TBitBtn
      Left = 262
      Top = 22
      Width = 83
      Height = 31
      Caption = '&Autorizar'
      TabOrder = 5
      Visible = False
      OnClick = BtnAutorizarClick
    end
  end
  object DS_FACTURA: TDataSource
    DataSet = qSS_Q4
    Left = 26
    Top = 305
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
    Left = 24
    Top = 184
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
  object qSS_Q4: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select f.id_factura, CONCAT('#39'N.FACT: '#39',f.nfactura,'#39' - FECHA. '#39',C' +
        'AST(f.fecha AS CHAR)) as glosa'
      
        'from factura f , proveedor p where f.id_proveedor=p.id_proveedor' +
        ' and Not f.id_factura In (Select id_factura From nota_credito)'
      'order by f.nfactura,p.nombre'
      '')
    Left = 16
    Top = 248
    object qSS_Q4id_factura: TAutoIncField
      FieldName = 'id_factura'
      ReadOnly = True
    end
    object qSS_Q4glosa: TWideStringField
      FieldName = 'glosa'
      ReadOnly = True
      Size = 68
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
    Left = 72
    Top = 232
    object qSS_QleeID_CONVERSION: TIntegerField
      FieldName = 'ID_CONVERSION'
    end
    object qSS_QleeID_ARTICULO: TIntegerField
      FieldName = 'ID_ARTICULO'
    end
    object qSS_QleeID_UNID_COMPRA: TIntegerField
      FieldName = 'ID_UNID_COMPRA'
    end
    object qSS_QleeID_UNID_INVENTARIO: TIntegerField
      FieldName = 'ID_UNID_INVENTARIO'
    end
    object qSS_QleeID_UNID_RECETA: TIntegerField
      FieldName = 'ID_UNID_RECETA'
    end
    object qSS_QleeINVXCOMPRA: TFloatField
      FieldName = 'INVXCOMPRA'
    end
    object qSS_QleeRECETAXINV: TFloatField
      FieldName = 'RECETAXINV'
    end
    object qSS_Qleeprecio: TBCDField
      FieldName = 'precio'
      Precision = 12
      Size = 2
    end
    object qSS_QleeSUBIDA_CLOUD: TIntegerField
      FieldName = 'SUBIDA_CLOUD'
    end
    object qSS_QleeINVXUTILIZABLE: TFloatField
      FieldName = 'INVXUTILIZABLE'
    end
    object qSS_QleeID_UNIDAD: TIntegerField
      FieldName = 'ID_UNIDAD'
    end
    object qSS_QleeNOMBRE: TWideStringField
      FieldName = 'NOMBRE'
      Size = 15
    end
    object qSS_QleeABREV: TWideStringField
      FieldName = 'ABREV'
    end
    object qSS_QleeSUBIDA_CLOUD_1: TIntegerField
      FieldName = 'SUBIDA_CLOUD_1'
    end
    object qSS_QleeELIMINADO: TIntegerField
      FieldName = 'ELIMINADO'
    end
    object qSS_QleeID_ARTICULO_1: TAutoIncField
      FieldName = 'ID_ARTICULO_1'
      ReadOnly = True
    end
    object qSS_QleeNOMBRE_1: TWideStringField
      FieldName = 'NOMBRE_1'
      Size = 200
    end
    object qSS_Qleeprecio_1: TBCDField
      FieldName = 'precio_1'
      Precision = 12
      Size = 2
    end
    object qSS_QleeSINICIAL: TFloatField
      FieldName = 'SINICIAL'
    end
    object qSS_QleeSMIN: TFloatField
      FieldName = 'SMIN'
    end
    object qSS_QleeSMAX: TFloatField
      FieldName = 'SMAX'
    end
    object qSS_QleeID_BODEGA: TIntegerField
      FieldName = 'ID_BODEGA'
    end
    object qSS_QleeID_GRUPO: TIntegerField
      FieldName = 'ID_GRUPO'
    end
    object qSS_QleeDESCRIPCION: TWideStringField
      FieldName = 'DESCRIPCION'
      Size = 200
    end
    object qSS_QleeSFINAL: TFloatField
      FieldName = 'SFINAL'
    end
    object qSS_QleePERIODO: TIntegerField
      FieldName = 'PERIODO'
    end
    object qSS_QleeMARCA: TIntegerField
      FieldName = 'MARCA'
    end
    object qSS_QleeIMPUESTO1: TFloatField
      FieldName = 'IMPUESTO1'
    end
    object qSS_QleeIMPUESTO2: TFloatField
      FieldName = 'IMPUESTO2'
    end
    object qSS_Qleeactivo: TIntegerField
      FieldName = 'activo'
    end
    object qSS_QleeULTPRECIO: TFloatField
      FieldName = 'ULTPRECIO'
    end
    object qSS_QleeID_RECETA: TIntegerField
      FieldName = 'ID_RECETA'
    end
    object qSS_Qleecostoini: TBCDField
      FieldName = 'costoini'
      Precision = 12
      Size = 2
    end
    object qSS_Qleecostoini_anterior: TBCDField
      FieldName = 'costoini_anterior'
      Precision = 12
      Size = 2
    end
    object qSS_Qleeid_artpadre: TIntegerField
      FieldName = 'id_artpadre'
    end
    object qSS_QleeCODIGO_BARRA_UCOMPRA: TWideStringField
      FieldName = 'CODIGO_BARRA_UCOMPRA'
      Size = 50
    end
    object qSS_QleeCODIGO_BARRA_UINVENTARIO: TWideStringField
      FieldName = 'CODIGO_BARRA_UINVENTARIO'
      Size = 50
    end
    object qSS_QleeDIAS_REFRIGERADO: TIntegerField
      FieldName = 'DIAS_REFRIGERADO'
    end
    object qSS_QleeDIAS_DESCONGELACION: TIntegerField
      FieldName = 'DIAS_DESCONGELACION'
    end
    object qSS_QleeDIAS_CONGELACION: TIntegerField
      FieldName = 'DIAS_CONGELACION'
    end
    object qSS_QleeDIAS_SECO: TIntegerField
      FieldName = 'DIAS_SECO'
    end
    object qSS_Qleecodigo_softland: TWideStringField
      FieldName = 'codigo_softland'
      Size = 50
    end
    object qSS_Qleeflete: TBCDField
      FieldName = 'flete'
      Precision = 12
      Size = 2
    end
    object qSS_QleeTRANSFORMADO: TIntegerField
      FieldName = 'TRANSFORMADO'
    end
    object qSS_Qleereduce_imp: TIntegerField
      FieldName = 'reduce_imp'
    end
    object qSS_QleeSUBIDA_CLOUD_2: TIntegerField
      FieldName = 'SUBIDA_CLOUD_2'
    end
    object qSS_QleeELIMINADO_1: TIntegerField
      FieldName = 'ELIMINADO_1'
    end
    object qSS_QleeDIAS_VENCIMIENTO: TIntegerField
      FieldName = 'DIAS_VENCIMIENTO'
    end
  end
  object tSSArticulo: TADOTable
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Filter = 'activo=1'
    Filtered = True
    TableName = 'articulo'
    Left = 218
    Top = 113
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
    Left = 344
    Top = 128
  end
end
