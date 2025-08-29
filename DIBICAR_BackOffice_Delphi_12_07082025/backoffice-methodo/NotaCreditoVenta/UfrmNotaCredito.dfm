object FrmNotaCredito: TFrmNotaCredito
  Left = 205
  Top = 114
  Caption = 'Nota de Cr'#233'dito'
  ClientHeight = 449
  ClientWidth = 736
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  Scaled = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Image1: TImage
    Left = 0
    Top = 0
    Width = 736
    Height = 449
    Align = alClient
    Stretch = True
    ExplicitWidth = 744
    ExplicitHeight = 456
  end
  object pnl_NC_Docto: TPanel
    Left = 8
    Top = 8
    Width = 721
    Height = 433
    BevelInner = bvLowered
    BorderWidth = 3
    TabOrder = 0
    object Label11: TLabel
      Left = 88
      Top = 8
      Width = 567
      Height = 24
      Caption = 'NOTA DE CREDITO - ANULA DOCUMENTO ELECTRONICO'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -19
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label1: TLabel
      Left = 40
      Top = 51
      Width = 38
      Height = 13
      Caption = 'FECHA:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label10: TLabel
      Left = 40
      Top = 87
      Width = 47
      Height = 13
      Caption = 'CUENTA:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 40
      Top = 123
      Width = 50
      Height = 13
      Caption = 'NOMBRE:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 40
      Top = 159
      Width = 62
      Height = 13
      Caption = 'DIRECCION:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 40
      Top = 195
      Width = 50
      Height = 13
      Caption = 'COMUNA:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 40
      Top = 231
      Width = 44
      Height = 13
      Caption = 'CIUDAD:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label7: TLabel
      Left = 40
      Top = 267
      Width = 30
      Height = 13
      Caption = 'GIRO:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label8: TLabel
      Left = 40
      Top = 308
      Width = 92
      Height = 13
      Caption = 'FORMA DE PAGO:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label9: TLabel
      Left = 40
      Top = 341
      Width = 110
      Height = 13
      Caption = 'MOTIVO ANULACION:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 500
      Top = 123
      Width = 26
      Height = 13
      Caption = 'RUT:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label12: TLabel
      Left = 263
      Top = 87
      Width = 88
      Height = 13
      Caption = 'N'#186' DOCUMENTO:'
    end
    object Label13: TLabel
      Left = 500
      Top = 87
      Width = 28
      Height = 13
      Caption = 'TIPO:'
    end
    object Label14: TLabel
      Left = 263
      Top = 51
      Width = 64
      Height = 13
      Caption = 'OPERADOR:'
    end
    object Txt_Fecha: TEdit
      Left = 105
      Top = 47
      Width = 121
      Height = 21
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object txtcuenta: TEdit
      Left = 105
      Top = 83
      Width = 121
      Height = 21
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnExit = txtcuentaExit
      OnKeyPress = txtcuentaKeyPress
    end
    object txtnombre: TEdit
      Left = 105
      Top = 119
      Width = 375
      Height = 21
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
    end
    object txtdireccion: TEdit
      Left = 105
      Top = 155
      Width = 255
      Height = 21
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
    end
    object txtcomuna: TEdit
      Left = 105
      Top = 191
      Width = 182
      Height = 21
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
    object txtciudad: TEdit
      Left = 105
      Top = 227
      Width = 182
      Height = 21
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 6
    end
    object txtgiro: TEdit
      Left = 105
      Top = 263
      Width = 255
      Height = 21
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 7
    end
    object txtfpago: TEdit
      Left = 157
      Top = 304
      Width = 203
      Height = 21
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 8
    end
    object txtmotivo: TEdit
      Left = 157
      Top = 337
      Width = 520
      Height = 21
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 9
    end
    object txtrut: TEdit
      Left = 531
      Top = 119
      Width = 91
      Height = 21
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnExit = txtrutExit
    end
    object txtdv: TEdit
      Left = 626
      Top = 119
      Width = 25
      Height = 21
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 12
    end
    object btnaceptar: TButton
      Left = 216
      Top = 384
      Width = 89
      Height = 33
      Caption = 'ACEPTAR'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 10
      OnClick = btnaceptarClick
    end
    object btncancelar: TButton
      Left = 368
      Top = 384
      Width = 89
      Height = 33
      Caption = 'CANCELAR'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 11
      OnClick = btncancelarClick
    end
    object Txt_NDocto: TEdit
      Left = 359
      Top = 82
      Width = 121
      Height = 21
      Enabled = False
      TabOrder = 13
    end
    object Txt_TipoDocto: TEdit
      Left = 531
      Top = 82
      Width = 121
      Height = 21
      Enabled = False
      TabOrder = 14
    end
    object Txt_EsDoctoElectronico: TEdit
      Left = 584
      Top = 168
      Width = 65
      Height = 21
      TabOrder = 15
      Visible = False
    end
    object Txt_IdTipoDocto: TEdit
      Left = 584
      Top = 192
      Width = 65
      Height = 21
      TabOrder = 16
      Visible = False
    end
    object Txt_NMesa: TEdit
      Left = 584
      Top = 216
      Width = 65
      Height = 21
      TabOrder = 17
      Visible = False
    end
    object Txt_NombreOperador: TEdit
      Left = 359
      Top = 47
      Width = 293
      Height = 21
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 18
    end
    object Txt_IdOperador: TEdit
      Left = 584
      Top = 240
      Width = 65
      Height = 21
      TabOrder = 19
      Visible = False
    end
    object Txt_TotalDocto: TEdit
      Left = 584
      Top = 264
      Width = 65
      Height = 21
      TabOrder = 20
      Visible = False
    end
    object Txt_Creador: TEdit
      Left = 512
      Top = 168
      Width = 65
      Height = 21
      TabOrder = 21
      Visible = False
    end
    object Txt_IdCentroIngreso: TEdit
      Left = 512
      Top = 192
      Width = 65
      Height = 21
      TabOrder = 22
      Visible = False
    end
    object Txt_Abierta: TEdit
      Left = 512
      Top = 216
      Width = 65
      Height = 21
      TabOrder = 23
      Visible = False
    end
    object Txt_Invitados: TEdit
      Left = 512
      Top = 240
      Width = 65
      Height = 21
      TabOrder = 24
      Visible = False
    end
    object Txt_IdCliente: TEdit
      Left = 512
      Top = 264
      Width = 65
      Height = 21
      TabOrder = 25
      Visible = False
    end
    object Txt_FolioNC: TEdit
      Left = 512
      Top = 296
      Width = 65
      Height = 21
      TabOrder = 26
      Visible = False
    end
    object Txt_IdTipoPago: TEdit
      Left = 584
      Top = 296
      Width = 65
      Height = 21
      TabOrder = 27
      Visible = False
    end
    object Txt_NumVuelta: TEdit
      Left = 448
      Top = 168
      Width = 57
      Height = 21
      TabOrder = 28
      Visible = False
    end
    object Txt_EsDely: TEdit
      Left = 552
      Top = 368
      Width = 121
      Height = 21
      TabOrder = 29
      Text = 'Txt_EsDely'
      Visible = False
    end
    object Txt_CIngresoPos: TEdit
      Left = 440
      Top = 192
      Width = 65
      Height = 21
      TabOrder = 30
      Visible = False
    end
  end
  object qAnulaDoctoElectronico: TQuery
    DatabaseName = 'bdpos'
    Left = 24
    Top = 392
  end
  object qAnulaDoctoElectronico2: TQuery
    DatabaseName = 'bdpos'
    Left = 56
    Top = 392
  end
  object Q1_CLUB_NAVAL: TQuery
    DatabaseName = 'bdpos'
    Left = 680
    Top = 48
  end
end
