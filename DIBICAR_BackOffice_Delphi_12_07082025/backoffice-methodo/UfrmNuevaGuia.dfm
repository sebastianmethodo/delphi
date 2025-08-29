object frmNuevaGuia: TfrmNuevaGuia
  Left = 173
  Top = 103
  BorderStyle = bsSingle
  Caption = 'Nueva Guia'
  ClientHeight = 566
  ClientWidth = 957
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnActivate = FormActivate
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object Label9: TLabel
    Left = 438
    Top = 471
    Width = 83
    Height = 13
    Caption = 'SubTotal Neto'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lblT: TLabel
    Left = 295
    Top = 414
    Width = 6
    Height = 13
    Caption = '0'
    Visible = False
  end
  object Label21: TLabel
    Left = 438
    Top = 505
    Width = 33
    Height = 13
    Caption = 'I.V.A.'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label23: TLabel
    Left = 438
    Top = 521
    Width = 52
    Height = 13
    Caption = 'Imp. Var.'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label25: TLabel
    Left = 438
    Top = 537
    Width = 30
    Height = 13
    Caption = 'Total'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lbl_total: TLabel
    Left = 627
    Top = 471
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
    Left = 627
    Top = 505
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
    Left = 627
    Top = 521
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
  object lblTotal: TLabel
    Left = 627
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
  object Label22: TLabel
    Left = 526
    Top = 471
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
    Left = 526
    Top = 505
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
    Left = 526
    Top = 521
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
    Left = 526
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
  object Label6: TLabel
    Left = 361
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
    Left = 412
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
  object Label2: TLabel
    Left = 486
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
  object Label4: TLabel
    Left = 553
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
    Left = 600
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
  object Label8: TLabel
    Left = 786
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
  object Label16: TLabel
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
  object Label17: TLabel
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
  object Label3: TLabel
    Left = 664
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
  object Label5: TLabel
    Left = 723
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
  object TFlete: TLabel
    Left = 627
    Top = 488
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
  object Label31: TLabel
    Left = 526
    Top = 488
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
  object Label32: TLabel
    Left = 438
    Top = 488
    Width = 62
    Height = 13
    Caption = 'Total Flete'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label30: TLabel
    Left = 860
    Top = 164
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
  object btn_Agrega: TcxButton
    Left = 733
    Top = 459
    Width = 70
    Height = 35
    Caption = 'Agregar'
    TabOrder = 4
    Visible = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    OnClick = btn_AgregaClick
  end
  object btn_Elimina: TcxButton
    Left = 657
    Top = 460
    Width = 70
    Height = 34
    Caption = 'Eliminar'
    TabOrder = 5
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    OnClick = btn_EliminaClick
  end
  object btn_graba: TcxButton
    Left = 657
    Top = 505
    Width = 70
    Height = 34
    Caption = 'Grabar'
    TabOrder = 6
    OnClick = btn_grabaClick
  end
  object Button2: TcxButton
    Left = 733
    Top = 505
    Width = 70
    Height = 34
    Caption = 'Cancelar'
    TabOrder = 7
    OnClick = Button2Click
  end
  object GroupBox1: TGroupBox
    Left = 7
    Top = 0
    Width = 456
    Height = 153
    Caption = 'Proveedor'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    object Label11: TLabel
      Left = 17
      Top = 19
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
    object Label12: TLabel
      Left = 75
      Top = 19
      Width = 44
      Height = 13
      Caption = 'Nombre'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label13: TLabel
      Left = 321
      Top = 19
      Width = 21
      Height = 13
      Caption = 'Rut'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label14: TLabel
      Left = 408
      Top = 26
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
    object Label1: TLabel
      Left = 18
      Top = 64
      Width = 45
      Height = 13
      Caption = 'N'#186' Guia'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label10: TLabel
      Left = 306
      Top = 64
      Width = 36
      Height = 13
      Caption = 'Fecha'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lbl_guia_recepcionada: TLabel
      Left = 425
      Top = 63
      Width = 131
      Height = 13
      Caption = 'N'#186' Guia Recepcionada'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label28: TLabel
      Left = 18
      Top = 106
      Width = 90
      Height = 13
      Caption = 'Bodega Compra'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object txt_codigo: TEdit
      Left = 17
      Top = 35
      Width = 48
      Height = 21
      CharCase = ecUpperCase
      TabOrder = 0
      OnExit = txt_codigoExit
      OnKeyPress = txt_codigoKeyPress
    end
    object txt_nombre: TEdit
      Left = 74
      Top = 35
      Width = 239
      Height = 21
      AutoSize = False
      MaxLength = 49
      TabOrder = 1
      OnExit = txt_nombreExit
    end
    object txt_rut: TEdit
      Left = 320
      Top = 35
      Width = 79
      Height = 20
      AutoSize = False
      Color = clBtnFace
      Enabled = False
      MaxLength = 9
      TabOrder = 4
    end
    object txt_dv: TEdit
      Left = 424
      Top = 35
      Width = 18
      Height = 21
      Color = clBtnFace
      Enabled = False
      TabOrder = 5
    end
    object txt_nguia: TEdit
      Left = 18
      Top = 79
      Width = 277
      Height = 24
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      MaxLength = 20
      NumbersOnly = True
      ParentFont = False
      TabOrder = 2
      OnExit = txt_nguiaExit
      OnKeyPress = txt_nguiaKeyPress
    end
    object cbx_fecha: TDateTimePicker
      Left = 304
      Top = 79
      Width = 97
      Height = 23
      Date = 38285.000000000000000000
      Time = 0.558741319400724000
      TabOrder = 3
    end
    object txt_guia_recepcionada: TEdit
      Left = 424
      Top = 78
      Width = 121
      Height = 21
      Color = clScrollBar
      Enabled = False
      TabOrder = 6
      Text = 'txt_guia_recepcionada'
    end
    object txt_id_guia_recepcionada: TEdit
      Left = 240
      Top = 128
      Width = 97
      Height = 21
      TabOrder = 7
      Text = 'txt_id_guia_recepcionada'
      Visible = False
    end
    object txt_id_guia_original: TEdit
      Left = 344
      Top = 128
      Width = 105
      Height = 21
      TabOrder = 8
      Text = 'txt_id_guia_original'
      Visible = False
    end
    object chk_bcompra: TCheckBox
      Left = 18
      Top = 125
      Width = 24
      Height = 17
      TabOrder = 9
      Visible = False
      OnClick = chk_bcompraClick
    end
    object cbx_bcompra: TDBLookupComboBox
      Left = 43
      Top = 122
      Width = 189
      Height = 21
      KeyField = 'id_bodega'
      ListField = 'nombre'
      ListSource = DS_bcompra
      TabOrder = 10
      Visible = False
    end
  end
  object grpCodigoBarra: TGroupBox
    Left = 7
    Top = 478
    Width = 425
    Height = 73
    Enabled = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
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
    object btnEnter: TcxButton
      Left = 184
      Top = 28
      Width = 89
      Height = 25
      Caption = 'Enter'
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
      Left = 288
      Top = 32
      Width = 129
      Height = 17
      Caption = 'Ingresar cantidad'
      Enabled = False
      TabOrder = 2
      OnClick = chkIngresarCantidadClick
    end
  end
  object chkActivarCodigoBarra: TCheckBox
    Left = 6
    Top = 455
    Width = 161
    Height = 17
    Caption = 'Activar c'#243'digo de barra'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
    OnClick = chkActivarCodigoBarraClick
  end
  object GroupBox2: TGroupBox
    Left = 469
    Top = 26
    Width = 412
    Height = 43
    Caption = 'Descuentos'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
    object Label18: TLabel
      Left = 64
      Top = 22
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
      Left = 145
      Top = 21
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
      Left = 205
      Top = 22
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
      Top = 19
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
      OnExit = optDescuentoTotalExit
    end
    object optNinguno: TRadioButton
      Left = 272
      Top = 20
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
      Left = 25
      Top = 19
      Width = 33
      Height = 21
      Color = clBtnFace
      Enabled = False
      TabOrder = 1
      OnExit = txtDescuentoTotalExit
      OnKeyPress = txtDescuentoTotalKeyPress
    end
    object optPesosTotal: TRadioButton
      Left = 128
      Top = 19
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
      Left = 157
      Top = 19
      Width = 49
      Height = 21
      Color = clBtnFace
      Enabled = False
      TabOrder = 3
      OnExit = txtPesosTotalExit
      OnKeyPress = txtDescuentoTotalKeyPress
    end
  end
  object GroupBox3: TGroupBox
    Left = 462
    Top = 99
    Width = 412
    Height = 43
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
      Top = 19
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
      Left = 145
      Top = 19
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
      Left = 17
      Top = 16
      Width = 65
      Height = 21
      Color = clBtnFace
      Enabled = False
      TabOrder = 0
      OnExit = txtRecargoExit
      OnKeyPress = txtDescuentoTotalKeyPress
    end
    object optNada: TRadioButton
      Left = 224
      Top = 20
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
  object Button1: TcxButton
    Left = 956
    Top = 455
    Width = 122
    Height = 25
    Caption = 'Rechazar Guia de EasyCloud'
    TabOrder = 8
    Visible = False
    OnClick = Button1Click
  end
  object Panel1: TPanel
    Left = 244
    Top = 263
    Width = 304
    Height = 41
    TabOrder = 11
    Visible = False
    object Label29: TLabel
      Left = 32
      Top = 16
      Width = 251
      Height = 13
      Caption = 'Procesando la informaci'#243'n espere un momento .........'
    end
  end
  object GroupBox4: TGroupBox
    Left = 6
    Top = 554
    Width = 876
    Height = 15
    TabOrder = 12
  end
  object SG1: TStringGrid
    Left = 5
    Top = 183
    Width = 945
    Height = 266
    ColCount = 13
    FixedCols = 0
    RowCount = 2
    FixedRows = 0
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goEditing, goTabs]
    TabOrder = 10
    OnClick = SG1Click
    OnDrawCell = SG1DrawCell
    OnGetEditMask = SG1GetEditMask
    OnKeyDown = SG1KeyDown
    OnKeyPress = SG1KeyPress
    OnSelectCell = SG1SelectCell
    OnSetEditText = SG1SetEditText
  end
  object Q1: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 960
    Top = 384
  end
  object QBarra: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 1040
    Top = 320
  end
  object Qlee1: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 1017
    Top = 170
  end
  object DS_bcompra: TDataSource
    DataSet = Qbcompra
    Left = 969
    Top = 234
  end
  object Qbcompra: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    SQL.Strings = (
      
        'select id_bodega, nombre from bodega where externa <> 1 and id_b' +
        'odega <> 0  order by nombre')
    Left = 1017
    Top = 234
  end
  object QlockFactura: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 1000
    Top = 320
  end
  object QShowFactura: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 960
    Top = 320
  end
  object DataLocales: TDataSource
    Left = 967
    Top = 172
  end
  object memrecetas: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 944
    Top = 64
    object memrecetasidreceta: TIntegerField
      FieldName = 'idreceta'
    end
    object memrecetascostoporcion: TFloatField
      FieldName = 'costoporcion'
    end
  end
end
