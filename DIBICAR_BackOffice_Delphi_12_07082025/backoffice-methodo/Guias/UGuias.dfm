object frmGuias: TfrmGuias
  Left = 215
  Top = 108
  Caption = 'Guia de despacho (Gu'#237'a sin Orden)'
  ClientHeight = 610
  ClientWidth = 1052
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  OnActivate = FormActivate
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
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
    Top = 165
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
  object btn_Grabar: TcxButton
    Left = 646
    Top = 567
    Width = 89
    Height = 33
    Caption = 'Grabar'
    TabOrder = 0
    OnClick = btn_GrabarClick
  end
  object txt_Guia: TEdit
    Left = 350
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
  object btn_Agrega: TcxButton
    Left = 739
    Top = 532
    Width = 89
    Height = 33
    Caption = 'Agregar'
    TabOrder = 2
    Visible = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
    OnClick = btn_AgregaClick
  end
  object txt_NumeroGuia: TEdit
    Left = 61
    Top = 1
    Width = 276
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
  object btn_Salir: TcxButton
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
      Date = 38285.000000000000000000
      Time = 0.573094247702101700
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
  object btn_elimina: TcxButton
    Left = 646
    Top = 532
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
      Left = 16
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
    Left = 0
    Top = 182
    Width = 1029
    Height = 318
    ColCount = 13
    FixedCols = 0
    RowCount = 2
    FixedRows = 0
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goEditing, goTabs]
    TabOrder = 11
    OnClick = SG1Click
    OnDrawCell = SG1DrawCell
    OnGetEditMask = SG1GetEditMask
    OnKeyDown = SG1KeyDown
    OnKeyPress = SG1KeyPress
    OnSelectCell = SG1SelectCell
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
    Left = 1064
    Top = 1
    Width = 494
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
  object Imprimir: TcxButton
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
  object Q1: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 8
    Top = 296
  end
  object Qlee1: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 328
    Top = 408
  end
  object Qguia: TADOQuery
    Connection = ModuloBD.bd_sqlserver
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
    Left = 376
    Top = 408
    object Qguiaid_guia: TIntegerField
      FieldName = 'id_guia'
    end
  end
  object QBarra: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 208
    Top = 424
  end
  object Q2: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 592
    Top = 392
  end
  object QShowFactura: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 280
    Top = 312
  end
  object QlockFactura: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 372
    Top = 336
  end
  object memartborrar: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    Left = 496
    Top = 200
    object memartborrarcodart: TStringField
      FieldName = 'codart'
      Size = 10
    end
    object memartborrarcant: TFloatField
      FieldName = 'cant'
    end
  end
end
