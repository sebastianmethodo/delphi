object frmAdminClientes_v2: TfrmAdminClientes_v2
  Left = 213
  Top = 109
  Caption = 'Administrador de Empresas y Personas'
  ClientHeight = 492
  ClientWidth = 753
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnActivate = FormActivate
  OnCreate = FormCreate
  TextHeight = 13
  object lbl_tachado: TLabel
    Left = 8
    Top = 0
    Width = 55
    Height = 13
    Caption = 'lbl_tachado'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clGray
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsStrikeOut]
    ParentFont = False
    Visible = False
  end
  object lbl_normal: TLabel
    Left = 80
    Top = 0
    Width = 47
    Height = 13
    Caption = 'lbl_normal'
    Visible = False
  end
  object Page1: TPageControl
    Left = 3
    Top = 34
    Width = 738
    Height = 433
    ActivePage = TabSheet1
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    OnChange = Page1Change
    object TabSheet1: TTabSheet
      Caption = 'Empresas'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      object Label1: TLabel
        Left = 4
        Top = 12
        Width = 96
        Height = 13
        Caption = 'Nombre Empresa'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label2: TLabel
        Left = 266
        Top = 12
        Width = 92
        Height = 13
        Caption = 'Centro de Costo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label3: TLabel
        Left = 463
        Top = 12
        Width = 103
        Height = 13
        Caption = 'Nombre Empleado'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object sg2: TStringGrid
        Left = 266
        Top = 29
        Width = 196
        Height = 327
        Color = clWhite
        ColCount = 2
        DefaultRowHeight = 18
        FixedCols = 0
        FixedRows = 0
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
        ParentFont = False
        PopupMenu = PopupCC
        ScrollBars = ssVertical
        TabOrder = 0
        OnClick = sg2Click
        OnDblClick = sg2DblClick
        OnMouseDown = sg2MouseDown
      end
      object sg3: TStringGrid
        Left = 464
        Top = 29
        Width = 262
        Height = 327
        Color = clWhite
        ColCount = 2
        DefaultRowHeight = 18
        FixedCols = 0
        FixedRows = 0
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
        ParentFont = False
        PopupMenu = PopupEmpleado1
        ScrollBars = ssVertical
        TabOrder = 1
        OnClick = sg3Click
        OnDblClick = sg3DblClick
        OnMouseDown = sg3MouseDown
      end
      object txt_busca_empresa: TEdit
        Left = 2
        Top = 363
        Width = 125
        Height = 24
        TabOrder = 2
        Text = 'txt_busca_empresa'
        OnChange = txt_busca_empresaChange
      end
      object txt_busca_cc: TEdit
        Left = 266
        Top = 363
        Width = 124
        Height = 24
        TabOrder = 3
        Text = 'txt_busca_cc'
        OnChange = txt_busca_ccChange
      end
      object txt_busca_empleado: TEdit
        Left = 464
        Top = 363
        Width = 124
        Height = 24
        TabOrder = 4
        Text = 'txt_busca_empleado'
        OnChange = txt_busca_empleadoChange
      end
      object sg1: TStringGrid
        Left = 0
        Top = 30
        Width = 257
        Height = 327
        Color = clWhite
        ColCount = 2
        DefaultRowHeight = 18
        FixedCols = 0
        FixedRows = 0
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
        ParentFont = False
        PopupMenu = PopupEmpresa
        ScrollBars = ssVertical
        TabOrder = 5
        OnClick = sg1Click
        OnDblClick = sg1DblClick
        OnMouseDown = sg2MouseDown
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Personas Naturales'
      ImageIndex = 1
      object Label4: TLabel
        Left = 4
        Top = 12
        Width = 94
        Height = 13
        Caption = 'Nombre Persona'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object sg4: TStringGrid
        Left = 3
        Top = 30
        Width = 367
        Height = 328
        Color = clWhite
        ColCount = 2
        DefaultRowHeight = 18
        FixedCols = 0
        FixedRows = 0
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
        ParentFont = False
        PopupMenu = PopupPersona
        ScrollBars = ssVertical
        TabOrder = 0
        OnDblClick = sg4DblClick
        OnMouseDown = sg4MouseDown
      end
      object txt_busca_persona: TEdit
        Left = 2
        Top = 364
        Width = 145
        Height = 24
        TabOrder = 1
        Text = 'txt_busca_persona'
        OnChange = txt_busca_personaChange
      end
    end
  end
  object pnl_Convenio: TPanel
    Left = 145
    Top = 96
    Width = 469
    Height = 305
    BevelInner = bvLowered
    BorderWidth = 3
    TabOrder = 6
    object lbl_convenio: TLabel
      Left = 16
      Top = 16
      Width = 60
      Height = 13
      Caption = 'Convenios'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label20: TLabel
      Left = 288
      Top = 218
      Width = 49
      Height = 25
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Tope de Cr'#233'dito'
      WordWrap = True
    end
    object Label19: TLabel
      Left = 16
      Top = 37
      Width = 148
      Height = 16
      Caption = 'Seleccione Convenio'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label21: TLabel
      Left = 288
      Top = 56
      Width = 132
      Height = 13
      Caption = 'Seleccione Tope de Cr'#233'dito'
    end
    object sg_convenio: TStringGrid
      Left = 16
      Top = 56
      Width = 257
      Height = 233
      ColCount = 2
      DefaultRowHeight = 16
      FixedCols = 0
      RowCount = 4
      FixedRows = 0
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
      ParentFont = False
      ScrollBars = ssVertical
      TabOrder = 0
    end
    object sg_consumos: TStringGrid
      Left = 288
      Top = 72
      Width = 161
      Height = 137
      ColCount = 2
      DefaultRowHeight = 16
      FixedCols = 0
      RowCount = 4
      FixedRows = 0
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
      ParentFont = False
      ScrollBars = ssVertical
      TabOrder = 1
      OnClick = sg_consumosClick
    end
    object txt_consumo_convenio: TEdit
      Left = 344
      Top = 220
      Width = 105
      Height = 21
      TabOrder = 2
      Text = 'txt_consumo_convenio'
      OnKeyPress = txt_consumo_convenioKeyPress
    end
    object Button4: TcxButton
      Left = 280
      Top = 256
      Width = 84
      Height = 33
      Caption = 'Grabar'
      TabOrder = 3
      OnClick = Button4Click
    end
    object Button5: TcxButton
      Left = 368
      Top = 256
      Width = 81
      Height = 33
      Caption = 'Cancelar'
      TabOrder = 4
      OnClick = Button5Click
    end
  end
  object pnl_CentroCosto: TPanel
    Left = 182
    Top = 114
    Width = 401
    Height = 209
    BevelInner = bvLowered
    BorderWidth = 3
    TabOrder = 2
    object Label17: TLabel
      Left = 16
      Top = 16
      Width = 112
      Height = 16
      Caption = 'Centro de Costo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label18: TLabel
      Left = 24
      Top = 56
      Width = 49
      Height = 16
      Caption = 'Nombre'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label22: TLabel
      Left = 24
      Top = 112
      Width = 44
      Height = 16
      Caption = 'C'#243'digo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object txt_cc_ID: TEdit
      Left = 272
      Top = 16
      Width = 105
      Height = 21
      TabOrder = 0
      Text = 'txt_cc_ID'
      Visible = False
    end
    object txt_cc_nombre: TEdit
      Left = 24
      Top = 74
      Width = 353
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 50
      ParentFont = False
      TabOrder = 1
      Text = 'txt_cc_nombre'
    end
    object Button1: TcxButton
      Left = 203
      Top = 160
      Width = 89
      Height = 33
      Caption = 'Guardar'
      Default = True
      TabOrder = 3
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      OnClick = Button1Click
    end
    object Button2: TcxButton
      Left = 296
      Top = 160
      Width = 89
      Height = 33
      Caption = 'Cancelar'
      TabOrder = 4
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      OnClick = Button2Click
    end
    object txt_cc_IDClie: TEdit
      Left = 272
      Top = 40
      Width = 105
      Height = 21
      TabOrder = 5
      Text = 'txt_cc_IDClie'
      Visible = False
    end
    object chk_cc_nuevo: TCheckBox
      Left = 24
      Top = 32
      Width = 113
      Height = 17
      Caption = 'chk_cc_nuevo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 6
      Visible = False
    end
    object txt_cc_codigo: TEdit
      Left = 24
      Top = 128
      Width = 265
      Height = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
    end
  end
  object panel_cambio_empresa: TPanel
    Left = 142
    Top = 70
    Width = 497
    Height = 337
    TabOrder = 9
    Visible = False
    object Label24: TLabel
      Left = 32
      Top = 52
      Width = 90
      Height = 13
      Caption = 'Nombre Empleado:'
    end
    object Label25: TLabel
      Left = 32
      Top = 84
      Width = 77
      Height = 13
      Caption = 'Empresa Actual:'
    end
    object Label26: TLabel
      Left = 32
      Top = 116
      Width = 64
      Height = 13
      Caption = 'Centro Costo:'
    end
    object Label27: TLabel
      Left = 32
      Top = 148
      Width = 48
      Height = 13
      Caption = 'Convenio:'
    end
    object Label28: TLabel
      Left = 32
      Top = 188
      Width = 100
      Height = 13
      Caption = 'Empresa a Transferir:'
    end
    object Label29: TLabel
      Left = 32
      Top = 220
      Width = 64
      Height = 13
      Caption = 'Centro Costo:'
    end
    object Label30: TLabel
      Left = 32
      Top = 252
      Width = 48
      Height = 13
      Caption = 'Convenio:'
    end
    object Label31: TLabel
      Left = 192
      Top = 16
      Width = 124
      Height = 24
      Caption = 'Datos Cliente'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Txt_NombreCliente: TEdit
      Left = 128
      Top = 48
      Width = 329
      Height = 21
      ReadOnly = True
      TabOrder = 0
    end
    object Txt_EmpresaActual: TEdit
      Left = 128
      Top = 80
      Width = 329
      Height = 21
      ReadOnly = True
      TabOrder = 1
    end
    object Txt_CentroCosto: TEdit
      Left = 128
      Top = 112
      Width = 329
      Height = 21
      ReadOnly = True
      TabOrder = 2
    end
    object Txt_Convenio: TEdit
      Left = 128
      Top = 144
      Width = 329
      Height = 21
      ReadOnly = True
      TabOrder = 3
    end
    object cbx_empresa: TDBLookupComboBox
      Left = 136
      Top = 184
      Width = 321
      Height = 21
      KeyField = 'id_cliente'
      ListField = 'nombre'
      ListSource = DataSource3
      TabOrder = 4
      OnClick = cbx_empresaClick
    end
    object cbx_centrocosto: TDBLookupComboBox
      Left = 136
      Top = 216
      Width = 321
      Height = 21
      Enabled = False
      KeyField = 'id_centrocosto'
      ListField = 'nombre'
      ListSource = DataSource4
      TabOrder = 5
    end
    object cbx_convenio: TDBLookupComboBox
      Left = 136
      Top = 248
      Width = 321
      Height = 21
      Enabled = False
      KeyField = 'id_convenio'
      ListField = 'nombre'
      ListSource = DataSource5
      TabOrder = 6
    end
    object Button8: TcxButton
      Left = 104
      Top = 288
      Width = 97
      Height = 33
      Caption = 'Grabar'
      TabOrder = 7
      OnClick = Button8Click
    end
    object Button9: TcxButton
      Left = 304
      Top = 288
      Width = 97
      Height = 33
      Caption = 'Cancelar'
      TabOrder = 8
      OnClick = Button9Click
    end
    object Txt_IdCliente: TEdit
      Left = 16
      Top = 16
      Width = 121
      Height = 21
      TabOrder = 9
      Visible = False
    end
    object Txt_Tipo: TEdit
      Left = 344
      Top = 16
      Width = 121
      Height = 21
      TabOrder = 10
      Visible = False
    end
  end
  object pnl_busqueda: TPanel
    Left = 80
    Top = 35
    Width = 569
    Height = 433
    BevelInner = bvLowered
    BorderWidth = 3
    TabOrder = 7
    object Label23: TLabel
      Left = 8
      Top = 8
      Width = 144
      Height = 16
      Caption = 'B'#250'squeda Avanzada'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Bevel1: TBevel
      Left = 161
      Top = 32
      Width = 224
      Height = 27
    end
    object Bevel2: TBevel
      Left = 17
      Top = 32
      Width = 144
      Height = 65
    end
    object Bevel3: TBevel
      Left = 161
      Top = 59
      Width = 224
      Height = 38
    end
    object lbl_busca: TLabel
      Left = 100
      Top = 106
      Width = 55
      Height = 13
      Alignment = taRightJustify
      Caption = 'lbl_busca'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object chk_busca1: TRadioButton
      Left = 168
      Top = 38
      Width = 89
      Height = 17
      Caption = 'Empresa'
      TabOrder = 0
      OnClick = chk_busca1Click
    end
    object chk_busca2: TRadioButton
      Left = 32
      Top = 40
      Width = 121
      Height = 17
      Caption = 'Persona'
      Checked = True
      TabOrder = 1
      TabStop = True
      OnClick = chk_busca2Click
    end
    object chk_busca5: TRadioButton
      Left = 168
      Top = 62
      Width = 129
      Height = 17
      Caption = 'Nombre Centro Costo'
      TabOrder = 2
      OnClick = chk_busca5Click
    end
    object chk_busca6: TRadioButton
      Left = 168
      Top = 78
      Width = 129
      Height = 16
      Caption = 'C'#243'digo Centro Costo'
      TabOrder = 3
      OnClick = chk_busca6Click
    end
    object chk_busca3: TRadioButton
      Left = 32
      Top = 56
      Width = 113
      Height = 17
      Caption = 'Rut'
      TabOrder = 4
      OnClick = chk_busca3Click
    end
    object chk_busca4: TRadioButton
      Left = 32
      Top = 72
      Width = 121
      Height = 17
      Caption = 'N'#186' Tarjeta'
      TabOrder = 5
      OnClick = chk_busca4Click
    end
    object txt_busca: TEdit
      Left = 160
      Top = 102
      Width = 225
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
      Text = 'txt_busca'
    end
    object Button6: TcxButton
      Left = 392
      Top = 88
      Width = 161
      Height = 33
      Caption = 'Buscar'
      Default = True
      TabOrder = 7
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = Button6Click
    end
    object Button7: TcxButton
      Left = 480
      Top = 8
      Width = 81
      Height = 33
      Caption = 'Salir'
      TabOrder = 10
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = Button7Click
    end
    object sg_busca: TStringGrid
      Left = 16
      Top = 131
      Width = 537
      Height = 291
      ColCount = 2
      DefaultRowHeight = 18
      FixedCols = 0
      RowCount = 2
      ScrollBars = ssVertical
      TabOrder = 8
      OnDblClick = sg_buscaDblClick
      ColWidths = (
        55
        291)
    end
    object chk_busca7: TRadioButton
      Left = 256
      Top = 38
      Width = 121
      Height = 17
      Caption = 'Rut Empresa'
      TabOrder = 9
      OnClick = chk_busca7Click
    end
  end
  object txt_ID_memory: TEdit
    Left = 440
    Top = 8
    Width = 97
    Height = 21
    TabOrder = 3
    Text = 'txt_ID_memory'
    Visible = False
  end
  object txt_ID_Padre_memory: TEdit
    Left = 544
    Top = 8
    Width = 113
    Height = 21
    TabOrder = 4
    Text = 'txt_ID_Padre_memory'
    Visible = False
  end
  object btn_busca: TcxButton
    Left = 264
    Top = 8
    Width = 153
    Height = 25
    Caption = ' B'#250'squeda Avanzada'
    OptionsImage.Glyph.SourceDPI = 96
    OptionsImage.Glyph.Data = {
      424D260600000000000036000000280000001400000013000000010020000000
      000000000000C40E0000C40E00000000000000000000FFFFFF00868685FF6264
      63FFF8F8F8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00787978FF000000FF343534FFE8E9E8FFFFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008281
      81FF000000FF0F100FFFCBCBCBFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00838383FF000000FF000000FFA1A2
      A1FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF008A8A8AFF010100FF000000FF747372FFFFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF008E9090FF0A09
      08FF000000FF474544FFEEEFEEFFF9F5F5FFC3A7A7FF8E5F61FF8C4C53FFA864
      6CFFD2A1A4FFECDBDAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00929494FF111212FF020201FF532E2CFF7536
      34FF633334FF987275FFBA9093FFC48E93FFC4747EFFCF696EFFD6A6A5FFFFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF009BA2A6FF48292AFF671D19FF816565FFD7CACCFFECE1E4FFF1E4E5FFF6DA
      D9FFEDC0C4FFE5A1A8FFE07678FFDAACAAFFFFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FAF6F6FF883C3AFF745959FFE2D7
      DAFFEADBDDFFE6D9DAFFEADBDCFFEFD6D5FFF7C5BFFFF6D0CEFFEFB4B5FFD168
      68FFDAB9B8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00EED3D1FF692925FFBBB8BAFFEADEDFFFE6D6D7FFE8D6D7FFE8D9DAFFEBDC
      DDFFF0DDDEFFF5E1E2FFF5E2E4FFE58181FFD2A09EFFFFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D8A4A1FF704746FFDBD9DBFFE4DB
      DCFFE5D8D9FFE7D8D8FFE9D7D8FFEAD9DAFFEEDDDFFFF5E2E4FFF9EBEEFFEA9C
      9BFFA5716FFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00D89D9AFF7D5A5AFFDEDEDFFFE3DCDDFFE4D9DBFFE6D8DAFFE7D8D9FFEAD7
      D8FFEBD9DAFFEEDEDFFFF6EAEBFFE3A2A0FF9D4E4BFFFFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E6B2AFFF7E4E4EFFD9DFE3FFE7E1
      E2FFE6DDDEFFE6DADBFFE6D8DAFFE8D8D9FFE9D8D9FFEBD9D9FFF0E5E5FFCD89
      87FF9D4E4BFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00F7DAD9FF944643FFC5C9CFFFF3F3F4FFF2EFEEFFE6DFE0FFE4D9DAFFE5D8
      D9FFE6D8D9FFEBDBDCFFE7D2D3FFA44C4AFFB28A88FFFFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CD7C79FF835F5EFFD2E4
      F0FFEEF6FDFFE8E4E5FFE1DADBFFE3D8DAFFE7DBDDFFE9DFE1FFB48281FF6E1C
      18FFECDBDAFFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FBE9E8FFAD4F4DFF745A62FFA7BFD4FFDBE1E9FFE6E3E6FFE2DC
      DFFFD1CACBFF9F7776FF671815FFB5A4A3FFFFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F6DEDEFFB860
      65FF843D3FFF896061FF927474FF896363FF6F3431FF551512FFA99A99FFFFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00F8F0F1FFDBBABCFF9D6264FF743536FF6F3D
      3CFF9C8887FFDAD8D8FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00}
    TabOrder = 8
    OnClick = BitBtn1Click
  end
  object Button3: TcxButton
    Left = 667
    Top = 8
    Width = 73
    Height = 25
    Caption = 'SALIR'
    TabOrder = 5
    OnClick = Button3Click
  end
  object Txt_RespTarjeta: TEdit
    Left = 376
    Top = 480
    Width = 161
    Height = 21
    TabOrder = 10
    Visible = False
  end
  object pnl_Empresa: TPanel
    Left = 53
    Top = 19
    Width = 641
    Height = 409
    BevelInner = bvLowered
    BorderWidth = 3
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    TabStop = True
    object label_tipo: TLabel
      Left = 18
      Top = 15
      Width = 63
      Height = 16
      Caption = 'Empresa'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 18
      Top = 45
      Width = 37
      Height = 13
      Caption = 'Nombre'
    end
    object Label6: TLabel
      Left = 243
      Top = 44
      Width = 17
      Height = 13
      Caption = 'Rut'
    end
    object Label7: TLabel
      Left = 318
      Top = 60
      Width = 7
      Height = 20
      Caption = '-'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label8: TLabel
      Left = 353
      Top = 44
      Width = 45
      Height = 13
      Caption = 'Direcci'#243'n'
    end
    object Label9: TLabel
      Left = 347
      Top = 84
      Width = 33
      Height = 13
      Caption = 'Ciudad'
      Visible = False
    end
    object Label10: TLabel
      Left = 483
      Top = 84
      Width = 39
      Height = 13
      Caption = 'Comuna'
      Visible = False
    end
    object Label11: TLabel
      Left = 298
      Top = 114
      Width = 19
      Height = 13
      Caption = 'Giro'
      Visible = False
    end
    object Label12: TLabel
      Left = 18
      Top = 129
      Width = 57
      Height = 13
      Caption = 'Tel'#233'fono (1)'
      Visible = False
    end
    object Label13: TLabel
      Left = 152
      Top = 128
      Width = 57
      Height = 13
      Caption = 'Tel'#233'fono (2)'
      Visible = False
    end
    object Label14: TLabel
      Left = 18
      Top = 171
      Width = 76
      Height = 13
      Caption = 'Tope de Cr'#233'dito'
    end
    object Label16: TLabel
      Left = 18
      Top = 256
      Width = 60
      Height = 13
      Caption = 'Observaci'#243'n'
    end
    object label_tarjeta: TLabel
      Left = 18
      Top = 214
      Width = 48
      Height = 13
      Caption = 'N'#186' Tarjeta'
    end
    object label_consumos: TLabel
      Left = 115
      Top = 171
      Width = 99
      Height = 13
      Caption = 'N'#186' Consumos Diarios'
    end
    object label_sobregiro: TLabel
      Left = 229
      Top = 171
      Width = 45
      Height = 13
      Caption = 'Sobregiro'
    end
    object txt_nombre: TEdit
      Left = 18
      Top = 60
      Width = 215
      Height = 21
      CharCase = ecUpperCase
      MaxLength = 40
      TabOrder = 6
      Text = 'TXT_NOMBRE'
    end
    object txt_rut: TEdit
      Left = 243
      Top = 59
      Width = 73
      Height = 21
      Color = clWhite
      MaxLength = 8
      TabOrder = 7
      Text = 'XXXXXXXX'
      OnExit = txt_rutExit
      OnKeyPress = txt_rutKeyPress
    end
    object txt_dv: TEdit
      Left = 326
      Top = 59
      Width = 21
      Height = 21
      Color = clWhite
      MaxLength = 1
      TabOrder = 8
      Text = 'txt_dv'
      OnExit = txt_dvExit
    end
    object txt_dire: TEdit
      Left = 352
      Top = 59
      Width = 279
      Height = 21
      CharCase = ecUpperCase
      MaxLength = 30
      TabOrder = 10
      Text = 'TXT_DIRE'
    end
    object txt_ciudad: TEdit
      Left = 490
      Top = 116
      Width = 127
      Height = 21
      CharCase = ecUpperCase
      MaxLength = 15
      TabOrder = 21
      Text = 'TXT_CIUDAD'
      Visible = False
    end
    object txt_comuna: TEdit
      Left = 354
      Top = 116
      Width = 127
      Height = 21
      CharCase = ecUpperCase
      MaxLength = 15
      TabOrder = 20
      Text = 'TXT_COMUNA'
      Visible = False
    end
    object txt_giro: TEdit
      Left = 298
      Top = 129
      Width = 263
      Height = 21
      CharCase = ecUpperCase
      MaxLength = 100
      TabOrder = 9
      Text = 'TXT_GIRO'
      Visible = False
    end
    object txt_fono1: TEdit
      Left = 18
      Top = 145
      Width = 113
      Height = 21
      MaxLength = 20
      TabOrder = 13
      Text = 'txt_fono1'
      Visible = False
      OnKeyPress = txt_fono1KeyPress
    end
    object txt_topeCredito: TEdit
      Left = 18
      Top = 187
      Width = 79
      Height = 21
      MaxLength = 10
      TabOrder = 15
      Text = 'txt_topeCredito'
      OnKeyPress = txt_topeCreditoKeyPress
    end
    object GroupBox1: TGroupBox
      Left = 311
      Top = 137
      Width = 309
      Height = 129
      Caption = 'Bloqueo'
      TabOrder = 0
      TabStop = True
      object Label15: TLabel
        Left = 16
        Top = 107
        Width = 73
        Height = 13
        Caption = 'Raz'#243'n Bloqueo'
      end
      object chk_indef: TCheckBox
        Left = 16
        Top = 22
        Width = 97
        Height = 14
        Caption = 'Indefinido'
        TabOrder = 0
        OnClick = chk_indefClick
      end
      object chk_periodo: TCheckBox
        Left = 16
        Top = 43
        Width = 97
        Height = 17
        Caption = 'Por un Per'#237'odo'
        TabOrder = 1
        OnClick = chk_periodoClick
      end
      object cal_desde: TDateTimePicker
        Left = 112
        Top = 37
        Width = 89
        Height = 21
        Date = 38098.000000000000000000
        Format = 'yyyy-MM-dd'
        Time = 0.547297534700192000
        TabOrder = 2
        OnExit = cal_desdeExit
      end
      object cal_hasta: TDateTimePicker
        Left = 208
        Top = 37
        Width = 89
        Height = 21
        Date = 38098.000000000000000000
        Format = 'yyyy-MM-dd'
        Time = 0.547520995402010200
        TabOrder = 3
        OnClick = cal_hastaExit
        OnExit = cal_hastaExit
      end
      object txt_razonbloqueo: TEdit
        Left = 96
        Top = 102
        Width = 201
        Height = 21
        CharCase = ecUpperCase
        MaxLength = 20
        TabOrder = 4
        Text = 'TXT_RAZONBLOQUEO'
      end
      object chk_horario: TCheckBox
        Left = 16
        Top = 71
        Width = 73
        Height = 17
        Caption = 'Por horario'
        TabOrder = 5
        OnClick = chk_horarioClick
      end
      object hinicio: TDateTimePicker
        Left = 104
        Top = 65
        Width = 81
        Height = 24
        Date = 36452.000000000000000000
        Time = 0.864847569398989400
        Kind = dtkTime
        TabOrder = 6
        OnExit = hinicioExit
      end
      object hfin: TDateTimePicker
        Left = 192
        Top = 65
        Width = 81
        Height = 24
        Date = 36452.000000000000000000
        Time = 0.865045254598953800
        Kind = dtkTime
        TabOrder = 7
        OnClick = hfinExit
        OnExit = hfinExit
      end
    end
    object txt_obs: TEdit
      Left = 18
      Top = 272
      Width = 287
      Height = 21
      CharCase = ecUpperCase
      MaxLength = 100
      TabOrder = 19
      Text = 'TXT_OBS'
    end
    object btn_Guardar: TcxButton
      Left = 464
      Top = 348
      Width = 81
      Height = 37
      Caption = 'Guardar'
      TabOrder = 24
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btn_GuardarClick
    end
    object btn_Cancelar: TcxButton
      Left = 551
      Top = 348
      Width = 81
      Height = 37
      Caption = 'Cancelar'
      TabOrder = 25
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btn_CancelarClick
    end
    object txt_fono2: TEdit
      Left = 152
      Top = 145
      Width = 113
      Height = 21
      MaxLength = 20
      TabOrder = 14
      Text = 'txt_fono2'
      Visible = False
      OnKeyPress = txt_fono2KeyPress
    end
    object txt_ID: TEdit
      Left = 96
      Top = 16
      Width = 73
      Height = 21
      TabOrder = 5
      Text = 'txt_ID'
      Visible = False
    end
    object chk_nuevo: TCheckBox
      Left = 192
      Top = 16
      Width = 89
      Height = 17
      TabStop = False
      Caption = 'chk_nuevo'
      TabOrder = 1
      Visible = False
    end
    object chk_Empresa: TCheckBox
      Left = 280
      Top = 16
      Width = 89
      Height = 17
      Caption = 'chk_Empresa'
      TabOrder = 2
      Visible = False
    end
    object txt_tarjeta: TEdit
      Left = 18
      Top = 230
      Width = 137
      Height = 21
      TabOrder = 18
      Text = 'txt_tarjeta'
      OnExit = txt_tarjetaExit
    end
    object btn_generar: TcxButton
      Left = 160
      Top = 230
      Width = 64
      Height = 21
      Caption = '<< Generar'
      TabOrder = 22
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      OnClick = btn_generarClick
    end
    object txt_consumos: TEdit
      Left = 113
      Top = 187
      Width = 79
      Height = 21
      TabOrder = 16
      Text = 'txt_consumos'
      OnKeyPress = txt_consumosKeyPress
    end
    object txt_id_padre: TEdit
      Left = 416
      Top = 14
      Width = 65
      Height = 21
      TabOrder = 3
      Visible = False
    end
    object txt_id_cc: TEdit
      Left = 488
      Top = 14
      Width = 57
      Height = 21
      TabOrder = 4
      Visible = False
    end
    object txt_sobregiro: TEdit
      Left = 226
      Top = 187
      Width = 79
      Height = 21
      TabOrder = 17
      Text = 'txt_sobregiro'
      OnKeyPress = txt_consumosKeyPress
    end
    object grpPuntajes: TGroupBox
      Left = 16
      Top = 296
      Width = 289
      Height = 105
      TabOrder = 23
      TabStop = True
      Visible = False
      object lblTipoPuntaje: TLabel
        Left = 192
        Top = 12
        Width = 75
        Height = 13
        Caption = 'Tipo de Puntaje'
        Visible = False
      end
      object lblPuntaje: TLabel
        Left = 216
        Top = 52
        Width = 36
        Height = 13
        Caption = 'Puntaje'
        Visible = False
      end
      object lblFecha: TLabel
        Left = 8
        Top = 12
        Width = 84
        Height = 13
        Caption = 'Fecha nacimiento'
        Visible = False
      end
      object lblEMAIL: TLabel
        Left = 8
        Top = 60
        Width = 29
        Height = 13
        Caption = 'E-Mail'
        Visible = False
      end
      object lblArroba: TLabel
        Left = 88
        Top = 78
        Width = 16
        Height = 16
        Caption = '@'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        Visible = False
      end
      object cboTipoPuntaje: TDBLookupComboBox
        Left = 176
        Top = 28
        Width = 145
        Height = 21
        KeyField = 'id_tipo'
        ListField = 'nombre'
        ListSource = DTipoPuntaje
        TabOrder = 0
        Visible = False
      end
      object txtPuntaje: TEdit
        Left = 216
        Top = 68
        Width = 97
        Height = 21
        MaxLength = 9
        TabOrder = 1
        Visible = False
        OnKeyPress = txtPuntajeKeyPress
      end
      object FechaNacimiento: TDateTimePicker
        Left = 8
        Top = 28
        Width = 121
        Height = 21
        Date = 45814.000000000000000000
        Format = 'yyyy-MM-dd'
        Time = 0.547297534700192000
        TabOrder = 2
        Visible = False
      end
      object txtE1: TEdit
        Left = 8
        Top = 76
        Width = 81
        Height = 21
        MaxLength = 50
        TabOrder = 3
        Visible = False
        OnKeyPress = txtE1KeyPress
      end
      object txtE2: TEdit
        Left = 104
        Top = 76
        Width = 81
        Height = 21
        MaxLength = 50
        TabOrder = 4
        Visible = False
        OnKeyPress = txtE2KeyPress
      end
    end
    object chk_socio: TCheckBox
      Left = 336
      Top = 272
      Width = 73
      Height = 17
      Caption = 'Es Socio'
      TabOrder = 26
      Visible = False
    end
    object cbx_ciudad: TDBLookupComboBox
      Left = 344
      Top = 102
      Width = 129
      Height = 21
      KeyField = 'ciu_prin_codigo'
      ListField = 'ciu_prin_nombre'
      ListSource = DataSource1
      TabOrder = 11
      Visible = False
      OnClick = cbx_ciudadClick
    end
    object cbx_comuna: TDBLookupComboBox
      Left = 480
      Top = 102
      Width = 137
      Height = 21
      KeyField = 'ciu_sec_codigo'
      ListField = 'ciu_sec_nombre'
      ListSource = DataSource2
      TabOrder = 12
      Visible = False
      OnClick = cbx_comunaClick
    end
  end
  object Q1: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 410
    Top = 3
  end
  object PopupCC: TPopupMenu
    OnPopup = PopupCCPopup
    Left = 418
    Top = 362
    object Nuevo2: TMenuItem
      Caption = 'Nuevo'
      OnClick = Nuevo2Click
    end
    object Eliminar2: TMenuItem
      Caption = 'Eliminar'
      OnClick = Eliminar2Click
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object Cancelar1: TMenuItem
      Caption = 'Cancelar'
    end
  end
  object PopupEmpleado1: TPopupMenu
    OnPopup = PopupPersonaPopup
    Left = 488
    Top = 338
    object Nuevo3: TMenuItem
      Caption = 'Nuevo'
      OnClick = Nuevo3Click
    end
    object transferir1: TMenuItem
      Caption = 'Transferir'
      OnClick = transferir1Click
    end
    object Eliminar3: TMenuItem
      Caption = 'Eliminar'
      OnClick = Eliminar3Click
    end
    object N3: TMenuItem
      Caption = '-'
    end
    object Cancelar2: TMenuItem
      Caption = 'Cancelar'
    end
  end
  object PopupEmpresa: TPopupMenu
    OnPopup = PopupEmpresaPopup
    Left = 395
    Top = 392
    object Nuevo1: TMenuItem
      Caption = 'Nueva'
      OnClick = Nuevo1Click
    end
    object Eliminar1: TMenuItem
      Caption = 'Eliminar'
      OnClick = Eliminar1Click
    end
    object Activar: TMenuItem
      Caption = 'Activar'
      Visible = False
      OnClick = ActivarClick
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object Cancelar: TMenuItem
      Caption = 'Cancelar'
    end
  end
  object PopupPersona: TPopupMenu
    OnPopup = PopupPersonaPopup
    Left = 447
    Top = 387
    object Nueva1: TMenuItem
      Caption = 'Nueva'
      OnClick = Nueva1Click
    end
    object transferir2: TMenuItem
      Caption = 'Transferir'
      OnClick = transferir2Click
    end
    object Eliminar4: TMenuItem
      Caption = 'Eliminar'
      OnClick = Eliminar4Click
    end
    object N4: TMenuItem
      Caption = '-'
    end
    object Cancelar3: TMenuItem
      Caption = 'Cancelar'
    end
  end
  object Q2: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 440
    Top = 8
  end
  object DTipoPuntaje: TDataSource
    DataSet = QTipoPuntaje
    Left = 48
    Top = 472
  end
  object QTipoPuntaje: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    SQL.Strings = (
      'select id_tipo,nombre from tipo_puntaje order by id_tipo')
    Left = 80
    Top = 472
  end
  object QParametro: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 112
    Top = 472
  end
  object QCiu: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    SQL.Strings = (
      
        'select distinct(ciu_prin_nombre), ciu_prin_codigo from ciudad gr' +
        'oup by ciu_prin_codigo order by ciu_prin_nombre')
    Left = 545
    Top = 104
  end
  object DataSource1: TDataSource
    DataSet = QCiu
    Left = 601
    Top = 80
  end
  object QCom: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    SQL.Strings = (
      
        'SELECT ciu_sec_codigo,ciu_sec_nombre FROM ciudad WHERE ciu_prin_' +
        'codigo='#39'SCL'#39' ORDER BY ciu_sec_nombre')
    Left = 673
    Top = 56
  end
  object DataSource2: TDataSource
    DataSet = QCom
    Left = 633
    Top = 136
  end
  object QBusca: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 632
    Top = 376
  end
  object qBusca1: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 352
    Top = 304
  end
  object qEmpresa: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    SQL.Strings = (
      
        'select id_cliente, nombre from clientes where id_padre = 0 and t' +
        'ipo="EMPRESA"')
    Left = 576
    Top = 232
  end
  object DataSource3: TDataSource
    DataSet = qEmpresa
    Left = 616
    Top = 264
  end
  object qCentroCosto: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    SQL.Strings = (
      
        'select id_centrocosto, nombre from centro_costo where id_cliente' +
        '=42')
    Left = 528
    Top = 280
  end
  object DataSource4: TDataSource
    DataSet = qCentroCosto
    Left = 616
    Top = 296
  end
  object qConvenio: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    SQL.Strings = (
      'select id_convenio, nombre from convenio where id_cliente=42')
    Left = 576
    Top = 336
  end
  object DataSource5: TDataSource
    DataSet = qConvenio
    Left = 616
    Top = 328
  end
  object QvalidaDeuda: TADOQuery
    Connection = ModuloBD.bd_sqlserver
    Parameters = <>
    Left = 421
    Top = 55
  end
end
