object frmGuias: TfrmGuias
  Left = 215
  Top = 108
  AutoSize = True
  Caption = 'Guia de despacho (Editar Gu'#237'a)'
  ClientHeight = 610
  ClientWidth = 1540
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
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 8
    Top = 5
    Width = 47
    Height = 13
    Caption = 'Gu'#237'a N'#186
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label2: TLabel
    Left = 49
    Top = 165
    Width = 46
    Height = 13
    Caption = 'Art'#237'culo'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label4: TLabel
    Left = 2
    Top = 165
    Width = 40
    Height = 13
    Caption = 'Codigo'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label6: TLabel
    Left = 379
    Top = 165
    Width = 31
    Height = 13
    Caption = 'Cant.'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label7: TLabel
    Left = 418
    Top = 165
    Width = 44
    Height = 13
    Caption = 'P. Unit.'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label8: TLabel
    Left = 798
    Top = 165
    Width = 60
    Height = 13
    Caption = 'Sub Total '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label9: TLabel
    Left = 430
    Top = 522
    Width = 87
    Height = 13
    Caption = 'Sub Total Neto'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label13: TLabel
    Left = 482
    Top = 165
    Width = 45
    Height = 13
    Caption = '% Dcto.'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label14: TLabel
    Left = 538
    Top = 165
    Width = 43
    Height = 13
    Caption = 'Dcto. $'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label15: TLabel
    Left = 598
    Top = 165
    Width = 60
    Height = 13
    Caption = 'Recargo $'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lblT: TLabel
    Left = 406
    Top = 414
    Width = 6
    Height = 13
    Caption = '0'
    Visible = False
  end
  object Label22: TLabel
    Left = 518
    Top = 522
    Width = 8
    Height = 13
    Caption = '$'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label24: TLabel
    Left = 518
    Top = 554
    Width = 8
    Height = 13
    Caption = '$'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label26: TLabel
    Left = 518
    Top = 570
    Width = 8
    Height = 13
    Caption = '$'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label27: TLabel
    Left = 518
    Top = 586
    Width = 8
    Height = 13
    Caption = '$'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lblTotal: TLabel
    Left = 612
    Top = 586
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
  object lblImp2: TLabel
    Left = 612
    Top = 570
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
  object lblImp1: TLabel
    Left = 612
    Top = 554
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
  object lbl_total: TLabel
    Left = 612
    Top = 522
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
  object Label16: TLabel
    Left = 430
    Top = 554
    Width = 29
    Height = 13
    Caption = 'I.V.A'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label17: TLabel
    Left = 430
    Top = 570
    Width = 44
    Height = 13
    Caption = 'Imp Var'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label21: TLabel
    Left = 430
    Top = 586
    Width = 30
    Height = 13
    Caption = 'Total'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object flag: TLabel
    Left = 270
    Top = 414
    Width = 9
    Height = 13
    Caption = '-1'
    Visible = False
  end
  object Flag2: TLabel
    Left = 254
    Top = 414
    Width = 5
    Height = 13
    Caption = 'x'
    Visible = False
  end
  object Label3: TLabel
    Left = 290
    Top = 165
    Width = 65
    Height = 13
    Caption = 'P. Unit. OC'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label23: TLabel
    Left = 728
    Top = 165
    Width = 52
    Height = 13
    Caption = 'T Flete $'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label25: TLabel
    Left = 666
    Top = 165
    Width = 60
    Height = 13
    Caption = 'Flete Unit.'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label28: TLabel
    Left = 430
    Top = 537
    Width = 62
    Height = 13
    Caption = 'Total Flete'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label30: TLabel
    Left = 518
    Top = 537
    Width = 8
    Height = 13
    Caption = '$'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Tflete: TLabel
    Left = 612
    Top = 537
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
  object Label5: TLabel
    Left = 878
    Top = 163
    Width = 69
    Height = 13
    Caption = 'Fecha Venc'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object btn_Grabar: TButton
    Left = 646
    Top = 567
    Width = 89
    Height = 33
    Caption = 'Grabar'
    TabOrder = 0
    OnClick = btn_GrabarClick
  end
  object txt_Guia: TEdit
    Left = 262
    Top = 1
    Width = 113
    Height = 24
    Color = clBtnFace
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
    Text = '1900'
    Visible = False
  end
  object btn_Agrega: TBitBtn
    Left = 646
    Top = 531
    Width = 89
    Height = 33
    Caption = 'Agregar'
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    OnClick = btn_AgregaClick
  end
  object txt_NumeroGuia: TEdit
    Left = 61
    Top = 6
    Width = 113
    Height = 24
    Color = clBtnFace
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
    Text = '1900'
  end
  object btn_Salir: TButton
    Left = 738
    Top = 567
    Width = 89
    Height = 33
    Caption = 'Cancelar'
    TabOrder = 4
    OnClick = btn_SalirClick
  end
  object GroupBox1: TGroupBox
    Left = 0
    Top = 25
    Width = 463
    Height = 134
    Caption = 'Proveedor'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 5
    object Label_nombre: TLabel
      Left = 14
      Top = 19
      Width = 44
      Height = 13
      Caption = 'Nombre'
    end
    object label_rut: TLabel
      Left = 248
      Top = 18
      Width = 21
      Height = 13
      Caption = 'Rut'
    end
    object Label10: TLabel
      Left = 349
      Top = 29
      Width = 8
      Height = 24
      Caption = '-'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label11: TLabel
      Left = 13
      Top = 66
      Width = 36
      Height = 13
      Caption = 'Fecha'
    end
    object Label12: TLabel
      Left = 125
      Top = 66
      Width = 41
      Height = 13
      Caption = 'id_mov'
    end
    object FlagEditaCantidad: TLabel
      Left = 352
      Top = 64
      Width = 7
      Height = 13
      Caption = 'x'
      Visible = False
    end
    object FlagEditaPrecio: TLabel
      Left = 352
      Top = 79
      Width = 7
      Height = 13
      Caption = 'x'
      Visible = False
    end
    object txt_nombre: TEdit
      Left = 13
      Top = 34
      Width = 228
      Height = 21
      Color = clBtnFace
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      Text = 'txt_Nombre'
    end
    object txt_rut: TEdit
      Left = 248
      Top = 33
      Width = 97
      Height = 21
      Color = clBtnFace
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      Text = 'txt_rut'
    end
    object txt_dv: TEdit
      Left = 360
      Top = 32
      Width = 25
      Height = 21
      Color = clBtnFace
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      Text = 'txt_dv'
    end
    object cbx_fecha: TDateTimePicker
      Left = 13
      Top = 80
      Width = 105
      Height = 21
      Date = 38285.573094247700000000
      Time = 38285.573094247700000000
      TabOrder = 3
    end
    object eid_mov: TEdit
      Left = 125
      Top = 80
      Width = 73
      Height = 21
      Color = clScrollBar
      Enabled = False
      TabOrder = 4
      Text = 'eid_mov'
    end
  end
  object btn_elimina: TButton
    Left = 738
    Top = 531
    Width = 89
    Height = 33
    Caption = 'Eliminar'
    TabOrder = 6
    OnClick = btn_eliminaClick
  end
  object grpCodigoBarra: TGroupBox
    Left = 6
    Top = 522
    Width = 417
    Height = 88
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 7
    object lblCodigo: TLabel
      Left = 8
      Top = 32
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
      Top = 29
      Width = 121
      Height = 21
      Enabled = False
      MaxLength = 100
      TabOrder = 0
      OnKeyDown = txtCodigoKeyDown
    end
    object btnEnter: TBitBtn
      Left = 184
      Top = 28
      Width = 89
      Height = 25
      Caption = 'Enter'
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
      Left = 288
      Top = 32
      Width = 121
      Height = 17
      Caption = 'Ingresar cantidad'
      Enabled = False
      TabOrder = 2
      OnClick = chkIngresarCantidadClick
    end
  end
  object chkActivarCodigoBarra: TCheckBox
    Left = 6
    Top = 506
    Width = 161
    Height = 17
    Caption = 'Activar c'#243'digo de barra'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 8
    OnClick = chkActivarCodigoBarraClick
  end
  object GroupBox2: TGroupBox
    Left = 470
    Top = 0
    Width = 369
    Height = 87
    Caption = 'Descuentos'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 10
    object Label18: TLabel
      Left = 64
      Top = 36
      Width = 46
      Height = 13
      Caption = '% al Total'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label19: TLabel
      Left = 208
      Top = 35
      Width = 6
      Height = 13
      Caption = '$'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label20: TLabel
      Left = 271
      Top = 33
      Width = 35
      Height = 13
      Caption = 'al Total'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object optDescuentoTotal: TRadioButton
      Left = 8
      Top = 32
      Width = 17
      Height = 17
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = optDescuentoTotalClick
    end
    object optNinguno: TRadioButton
      Left = 8
      Top = 56
      Width = 113
      Height = 17
      Caption = 'Ninguno'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      TabStop = True
      OnClick = optNingunoClick
    end
    object txtDescuentoTotal: TEdit
      Left = 24
      Top = 31
      Width = 33
      Height = 21
      Color = clBtnFace
      Enabled = False
      TabOrder = 1
      OnExit = txtDescuentoTotalExit
      OnKeyPress = txtDescuentoTotalKeyPress
    end
    object optPesosTotal: TRadioButton
      Left = 192
      Top = 32
      Width = 17
      Height = 17
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnClick = optPesosTotalClick
    end
    object txtPesosTotal: TEdit
      Left = 216
      Top = 31
      Width = 49
      Height = 21
      Color = clBtnFace
      Enabled = False
      TabOrder = 3
      OnExit = txtPesosTotalExit
      OnKeyPress = txtPesosTotalKeyPress
    end
  end
  object GroupBox3: TGroupBox
    Left = 469
    Top = 94
    Width = 370
    Height = 65
    Caption = 'Recargo'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 9
    object optPesos: TRadioButton
      Left = 88
      Top = 23
      Width = 49
      Height = 17
      Caption = 'Pesos'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = optPesosClick
    end
    object optPorcentaje: TRadioButton
      Left = 144
      Top = 23
      Width = 73
      Height = 17
      Caption = 'Porcentaje'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnClick = optPorcentajeClick
    end
    object txtRecargo: TEdit
      Left = 11
      Top = 18
      Width = 65
      Height = 21
      Color = clBtnFace
      Enabled = False
      TabOrder = 0
      OnExit = txtRecargoExit
      OnKeyPress = txtRecargoKeyPress
    end
    object optNada: TRadioButton
      Left = 224
      Top = 24
      Width = 65
      Height = 17
      Caption = 'Ninguno'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      TabStop = True
      OnClick = optNadaClick
    end
  end
  object SG1: TStringGrid
    Left = 2
    Top = 182
    Width = 1029
    Height = 318
    ColCount = 13
    FixedCols = 0
    RowCount = 2
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goEditing, goTabs]
    TabOrder = 11
    OnClick = SG1Click
    OnDrawCell = SG1DrawCell
    OnGetEditMask = SG1GetEditMask
    OnKeyDown = SG1KeyDown
    OnKeyPress = SG1KeyPress
    OnSetEditText = sg1SetEditText
    ColWidths = (
      40
      279
      60
      76
      60
      60
      60
      60
      60
      80
      64
      64
      64)
  end
  object SG2: TStringGrid
    Left = 862
    Top = 1
    Width = 696
    Height = 303
    ColCount = 12
    FixedCols = 0
    RowCount = 2
    TabOrder = 12
    Visible = False
    OnKeyPress = SG1KeyPress
    OnSetEditText = sg1SetEditText
    ColWidths = (
      64
      84
      64
      64
      64
      64
      64
      64
      64
      64
      64
      64)
  end
  object Imprimir: TButton
    Left = 646
    Top = 506
    Width = 181
    Height = 25
    Caption = '&Imprimir'
    TabOrder = 13
    OnClick = ImprimirClick
  end
  object Panel1: TPanel
    Left = 262
    Top = 263
    Width = 304
    Height = 41
    TabOrder = 14
    Visible = False
    object Label29: TLabel
      Left = 32
      Top = 16
      Width = 251
      Height = 13
      Caption = 'Procesando la informaci'#243'n espere un momento .........'
    end
  end
  object qSS_Qguia: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      ''
      'select '
      '  p.dv,'
      '  g.id_guia,'
      '  (g.nguia+0) as nguia,'
      '  g.id_proveedor,'
      '  g.fecha,'
      '  p.rut,'
      '  p.nombre  '
      'from '
      '  guia g , '
      '  proveedor p '
      'where  '
      '  g.id_proveedor=p.id_proveedor '
      'order by '
      '  g.nguia,'
      '  p.nombre')
    Left = 600
    Top = 384
    object qSS_Qguiadv: TWideStringField
      FieldName = 'dv'
      FixedChar = True
      Size = 1
    end
    object qSS_Qguiaid_guia: TAutoIncField
      FieldName = 'id_guia'
      ReadOnly = True
    end
    object qSS_Qguianguia: TIntegerField
      FieldName = 'nguia'
      ReadOnly = True
    end
    object qSS_Qguiaid_proveedor: TIntegerField
      FieldName = 'id_proveedor'
    end
    object qSS_Qguiafecha: TDateField
      FieldName = 'fecha'
    end
    object qSS_Qguiarut: TIntegerField
      FieldName = 'rut'
    end
    object qSS_Qguianombre: TWideStringField
      FieldName = 'nombre'
      Size = 200
    end
  end
end
