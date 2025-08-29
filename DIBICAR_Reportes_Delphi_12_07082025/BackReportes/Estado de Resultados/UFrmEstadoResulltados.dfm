object FrmEstadoResultados: TFrmEstadoResultados
  Left = 390
  Top = 217
  Caption = 'Reporte Estado de Resultados'
  ClientHeight = 560
  ClientWidth = 980
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 319
    Top = 223
    Width = 295
    Height = 257
    Caption = 'Gastos Personal y Afines'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 5
    object Label1: TLabel
      Left = 10
      Top = 36
      Width = 87
      Height = 13
      Caption = 'Sueldos y salarios:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 10
      Top = 60
      Width = 93
      Height = 13
      Caption = 'Bonos e incentivos:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 10
      Top = 88
      Width = 129
      Height = 13
      Caption = 'Total salarios y bonos:'
    end
    object Lbl_TotalSalarios: TLabel
      Left = 192
      Top = 88
      Width = 78
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = '999,999,999'
    end
    object Label6: TLabel
      Left = 10
      Top = 124
      Width = 62
      Height = 13
      Caption = 'Horas extras:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label7: TLabel
      Left = 10
      Top = 148
      Width = 115
      Height = 13
      Caption = 'Beneficios a empleados:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label8: TLabel
      Left = 10
      Top = 180
      Width = 166
      Height = 13
      Caption = 'Total impuestos y beneficios:'
      WordWrap = True
    end
    object Lbl_TotalImpuestos: TLabel
      Left = 192
      Top = 180
      Width = 78
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = '999,999,999'
    end
    object Label10: TLabel
      Left = 10
      Top = 222
      Width = 137
      Height = 29
      AutoSize = False
      Caption = 'TOTALES GASTOS PERSONAL Y AFINES'
      WordWrap = True
    end
    object Lbl_TotalGastos: TLabel
      Left = 192
      Top = 228
      Width = 78
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = '999,999,999'
    end
    object Label4: TLabel
      Left = 184
      Top = 180
      Width = 8
      Height = 13
      Caption = '$'
    end
    object Label9: TLabel
      Left = 184
      Top = 228
      Width = 8
      Height = 13
      Caption = '$'
    end
    object Label11: TLabel
      Left = 184
      Top = 88
      Width = 8
      Height = 13
      Caption = '$'
    end
    object Txt_Sueldo: TEdit
      Left = 145
      Top = 32
      Width = 125
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 0
      OnEnter = Txt_SueldoEnter
      OnExit = Txt_SueldoExit
      OnKeyPress = Txt_SueldoKeyPress
    end
    object Txt_Bonos: TEdit
      Left = 145
      Top = 56
      Width = 125
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 1
      OnEnter = Txt_BonosEnter
      OnExit = Txt_BonosExit
      OnKeyPress = Txt_BonosKeyPress
    end
    object Txt_HorasExtras: TEdit
      Left = 145
      Top = 120
      Width = 125
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 2
      OnEnter = Txt_HorasExtrasEnter
      OnExit = Txt_HorasExtrasExit
      OnKeyPress = Txt_HorasExtrasKeyPress
    end
    object Txt_Beneficios: TEdit
      Left = 145
      Top = 144
      Width = 125
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 3
      OnEnter = Txt_BeneficiosEnter
      OnExit = Txt_BeneficiosExit
      OnKeyPress = Txt_BeneficiosKeyPress
    end
  end
  object GroupBox2: TGroupBox
    Left = 625
    Top = 8
    Width = 321
    Height = 473
    Caption = 'Otros Gastos'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 6
    object Label12: TLabel
      Left = 10
      Top = 28
      Width = 30
      Height = 13
      Caption = 'Vajilla:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label13: TLabel
      Left = 10
      Top = 52
      Width = 77
      Height = 13
      Caption = 'Productos aseo:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label14: TLabel
      Left = 10
      Top = 76
      Width = 127
      Height = 13
      Caption = 'Regalos clientes sin cobro:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label15: TLabel
      Left = 10
      Top = 100
      Width = 69
      Height = 13
      Caption = 'Decoraciones:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label16: TLabel
      Left = 10
      Top = 124
      Width = 118
      Height = 13
      Caption = 'Cubiertos mesa y cocina:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label17: TLabel
      Left = 10
      Top = 148
      Width = 48
      Height = 13
      Caption = 'Cristaleria:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label18: TLabel
      Left = 10
      Top = 172
      Width = 102
      Height = 13
      Caption = 'Gas / Carb'#243'n / Le'#241'a:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label19: TLabel
      Left = 10
      Top = 196
      Width = 95
      Height = 13
      Caption = 'Licencias, patentes:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label20: TLabel
      Left = 10
      Top = 220
      Width = 153
      Height = 13
      Caption = 'Entretenci'#243'n (karaoke, recitales)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label21: TLabel
      Left = 10
      Top = 244
      Width = 85
      Height = 13
      Caption = 'Papeleria y libreria'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label22: TLabel
      Left = 10
      Top = 268
      Width = 78
      Height = 13
      Caption = 'Comunicaciones'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label23: TLabel
      Left = 10
      Top = 292
      Width = 47
      Height = 13
      Caption = 'Uniformes'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label24: TLabel
      Left = 10
      Top = 316
      Width = 45
      Height = 13
      Caption = 'Utensilios'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label25: TLabel
      Left = 10
      Top = 444
      Width = 158
      Height = 13
      Caption = 'TOTALES OTROS GASTOS'
      WordWrap = True
    end
    object Lbl_TotalOtrosGastos: TLabel
      Left = 224
      Top = 444
      Width = 78
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = '999,999,999'
    end
    object Label26: TLabel
      Left = 216
      Top = 444
      Width = 8
      Height = 13
      Caption = '$'
    end
    object Label38: TLabel
      Left = 10
      Top = 340
      Width = 64
      Height = 13
      Caption = 'Arriendo local'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label39: TLabel
      Left = 10
      Top = 360
      Width = 143
      Height = 29
      AutoSize = False
      Caption = 'Reparaciones y mantenciones de equipos'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object Txt_Vajilla: TEdit
      Left = 176
      Top = 24
      Width = 125
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 0
      OnEnter = Txt_VajillaEnter
      OnExit = Txt_VajillaExit
      OnKeyPress = Txt_VajillaKeyPress
    end
    object Txt_Aseo: TEdit
      Left = 176
      Top = 48
      Width = 125
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 1
      OnEnter = Txt_AseoEnter
      OnExit = Txt_AseoExit
      OnKeyPress = Txt_AseoKeyPress
    end
    object Txt_SinCobro: TEdit
      Left = 176
      Top = 72
      Width = 125
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 2
      OnEnter = Txt_SinCobroEnter
      OnExit = Txt_SinCobroExit
      OnKeyPress = Txt_SinCobroKeyPress
    end
    object Txt_Decoraciones: TEdit
      Left = 176
      Top = 96
      Width = 125
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 3
      OnEnter = Txt_DecoracionesEnter
      OnExit = Txt_DecoracionesExit
      OnKeyPress = Txt_DecoracionesKeyPress
    end
    object Txt_Cubiertos: TEdit
      Left = 176
      Top = 120
      Width = 125
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 4
      OnEnter = Txt_CubiertosEnter
      OnExit = Txt_CubiertosExit
      OnKeyPress = Txt_CubiertosKeyPress
    end
    object Txt_Cristaleria: TEdit
      Left = 176
      Top = 144
      Width = 125
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 5
      OnEnter = Txt_CristaleriaEnter
      OnExit = Txt_CristaleriaExit
      OnKeyPress = Txt_CristaleriaKeyPress
    end
    object Txt_Gas: TEdit
      Left = 176
      Top = 168
      Width = 125
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 6
      OnEnter = Txt_GasEnter
      OnExit = Txt_GasExit
      OnKeyPress = Txt_GasKeyPress
    end
    object Txt_Patentes: TEdit
      Left = 175
      Top = 192
      Width = 125
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 7
      OnEnter = Txt_PatentesEnter
      OnExit = Txt_PatentesExit
      OnKeyPress = Txt_PatentesKeyPress
    end
    object Txt_Karaoke: TEdit
      Left = 175
      Top = 216
      Width = 125
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 8
      OnEnter = Txt_KaraokeEnter
      OnExit = Txt_KaraokeExit
      OnKeyPress = Txt_KaraokeKeyPress
    end
    object Txt_Papeleria: TEdit
      Left = 175
      Top = 240
      Width = 125
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 9
      OnEnter = Txt_PapeleriaEnter
      OnExit = Txt_PapeleriaExit
      OnKeyPress = Txt_PapeleriaKeyPress
    end
    object Txt_Comunicaciones: TEdit
      Left = 175
      Top = 264
      Width = 125
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 10
      OnEnter = Txt_ComunicacionesEnter
      OnExit = Txt_ComunicacionesExit
      OnKeyPress = Txt_ComunicacionesKeyPress
    end
    object Txt_Uniformes: TEdit
      Left = 175
      Top = 288
      Width = 125
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 11
      OnEnter = Txt_UniformesEnter
      OnExit = Txt_UniformesExit
      OnKeyPress = Txt_UniformesKeyPress
    end
    object Txt_Utensilios: TEdit
      Left = 175
      Top = 312
      Width = 125
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 12
      OnEnter = Txt_UtensiliosEnter
      OnExit = Txt_UtensiliosExit
      OnKeyPress = Txt_UtensiliosKeyPress
    end
    object Txt_Arriendo: TEdit
      Left = 175
      Top = 336
      Width = 125
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 13
      OnEnter = Txt_ArriendoEnter
      OnExit = Txt_ArriendoExit
      OnKeyPress = Txt_ArriendoKeyPress
    end
    object Txt_Reparaciones: TEdit
      Left = 175
      Top = 360
      Width = 125
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 9
      ParentFont = False
      TabOrder = 14
      OnEnter = Txt_ReparacionesEnter
      OnExit = Txt_ReparacionesExit
      OnKeyPress = Txt_ReparacionesKeyPress
    end
  end
  object Button1: TButton
    Left = 280
    Top = 496
    Width = 113
    Height = 33
    Caption = 'Procesar'
    TabOrder = 7
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 512
    Top = 496
    Width = 113
    Height = 33
    Caption = 'Cerrar'
    TabOrder = 8
    OnClick = Button2Click
  end
  object GroupBox3: TGroupBox
    Left = 8
    Top = 8
    Width = 299
    Height = 97
    Caption = 'Cierres de Periodos'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    object Label27: TLabel
      Left = 10
      Top = 65
      Width = 31
      Height = 13
      Caption = 'Desde'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label28: TLabel
      Left = 156
      Top = 65
      Width = 28
      Height = 13
      Caption = 'Hasta'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label35: TLabel
      Left = 10
      Top = 28
      Width = 36
      Height = 13
      Caption = 'Periodo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object desde: TDateTimePicker
      Left = 48
      Top = 60
      Width = 90
      Height = 25
      Date = 41974.716517465270000000
      Time = 41974.716517465270000000
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object hasta: TDateTimePicker
      Left = 189
      Top = 60
      Width = 90
      Height = 25
      Date = 41974.716615972230000000
      Time = 41974.716615972230000000
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
    object DbCbx_Periodo: TDBLookupComboBox
      Left = 48
      Top = 24
      Width = 233
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      KeyField = 'id_periodo'
      ListField = 'texto'
      ListSource = DataSource1
      ParentFont = False
      TabOrder = 2
      OnClick = DbCbx_PeriodoClick
    end
  end
  object GroupBox4: TGroupBox
    Left = 8
    Top = 112
    Width = 299
    Height = 137
    Caption = 'Periodos de Almuerzo y Cena'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
    object Label29: TLabel
      Left = 10
      Top = 49
      Width = 43
      Height = 13
      Caption = 'Almuerzo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label30: TLabel
      Left = 10
      Top = 24
      Width = 217
      Height = 13
      Caption = 'Establesca la horas en que dura cada periodo'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label31: TLabel
      Left = 10
      Top = 79
      Width = 25
      Height = 13
      Caption = 'Cena'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label44: TLabel
      Left = 10
      Top = 109
      Width = 51
      Height = 13
      Caption = 'Trasnoche'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object AlmuerzoDesde: TMaskEdit
      Left = 73
      Top = 45
      Width = 41
      Height = 21
      EditMask = '!90:00;1;_'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 5
      ParentFont = False
      TabOrder = 0
      Text = '  :  '
    end
    object AlmuerzoHasta: TMaskEdit
      Left = 120
      Top = 45
      Width = 41
      Height = 21
      EditMask = '!90:00;1;_'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 5
      ParentFont = False
      TabOrder = 1
      Text = '  :  '
    end
    object CenaDesde: TMaskEdit
      Left = 73
      Top = 75
      Width = 41
      Height = 21
      EditMask = '!90:00;1;_'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 5
      ParentFont = False
      TabOrder = 2
      Text = '  :  '
    end
    object CenaHasta: TMaskEdit
      Left = 120
      Top = 75
      Width = 41
      Height = 21
      EditMask = '!90:00;1;_'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 5
      ParentFont = False
      TabOrder = 3
      Text = '  :  '
    end
    object TrasnocheDesde: TMaskEdit
      Left = 73
      Top = 105
      Width = 41
      Height = 21
      EditMask = '!90:00;1;_'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 5
      ParentFont = False
      TabOrder = 4
      Text = '  :  '
    end
    object TrasnocheHasta: TMaskEdit
      Left = 120
      Top = 105
      Width = 41
      Height = 21
      EditMask = '!90:00;1;_'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      MaxLength = 5
      ParentFont = False
      TabOrder = 5
      Text = '  :  '
    end
  end
  object GroupBox5: TGroupBox
    Left = 318
    Top = 8
    Width = 299
    Height = 97
    Caption = 'Ajustes de Caja (se suma a los ingresos)'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
    object Label32: TLabel
      Left = 16
      Top = 36
      Width = 107
      Height = 13
      Caption = 'Diferencias por ajustes'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label33: TLabel
      Left = 16
      Top = 72
      Width = 96
      Height = 13
      Caption = 'Total por ajustes'
    end
    object Label34: TLabel
      Left = 184
      Top = 72
      Width = 8
      Height = 13
      Caption = '$'
    end
    object Lbl_TotalAjustes: TLabel
      Left = 192
      Top = 72
      Width = 78
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = '999,999,999'
    end
    object Txt_Ajustes: TEdit
      Left = 144
      Top = 32
      Width = 125
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnEnter = Txt_AjustesEnter
      OnExit = Txt_AjustesExit
      OnKeyPress = Txt_AjustesKeyPress
    end
  end
  object Txt_IdPeriodo: TEdit
    Left = 80
    Top = 504
    Width = 49
    Height = 21
    TabOrder = 9
    Visible = False
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 541
    Width = 980
    Height = 19
    Panels = <>
    ParentShowHint = False
    ShowHint = False
    SimplePanel = True
  end
  object GroupBox6: TGroupBox
    Left = 319
    Top = 112
    Width = 299
    Height = 105
    Caption = 'Otros Ingresos'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 4
    object Label5: TLabel
      Left = 16
      Top = 28
      Width = 111
      Height = 33
      AutoSize = False
      Caption = 'Otros ingresos (no incluidos en la gesti'#243'n)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object Label36: TLabel
      Left = 16
      Top = 72
      Width = 116
      Height = 13
      Caption = 'Total Otros Ingresos'
    end
    object Label37: TLabel
      Left = 184
      Top = 72
      Width = 8
      Height = 13
      Caption = '$'
    end
    object Lbl_OtrosIngresos: TLabel
      Left = 192
      Top = 72
      Width = 78
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = '999,999,999'
    end
    object Txt_OtrosIngresos: TEdit
      Left = 144
      Top = 32
      Width = 125
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnEnter = Txt_OtrosIngresosEnter
      OnExit = Txt_OtrosIngresosExit
    end
  end
  object GroupBox7: TGroupBox
    Left = 8
    Top = 255
    Width = 299
    Height = 225
    Caption = 'Cubiertos del Periodo'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
    object Label40: TLabel
      Left = 10
      Top = 20
      Width = 156
      Height = 13
      Caption = 'Cant. cubiertos almuerzo semana'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label41: TLabel
      Left = 10
      Top = 48
      Width = 140
      Height = 13
      Caption = 'Cant. cubiertos almuerzo FDS'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label42: TLabel
      Left = 10
      Top = 74
      Width = 138
      Height = 13
      Caption = 'Cant. cubiertos cena semana'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label43: TLabel
      Left = 10
      Top = 101
      Width = 122
      Height = 13
      Caption = 'Cant. cubiertos cena FDS'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object Label45: TLabel
      Left = 10
      Top = 128
      Width = 161
      Height = 13
      Caption = 'Cant. cubiertos trasnoche semana'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label46: TLabel
      Left = 10
      Top = 155
      Width = 145
      Height = 13
      Caption = 'Cant. cubiertos trasnoche FDS'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Txt_CubAlmSemana: TEdit
      Left = 191
      Top = 16
      Width = 90
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnEnter = Txt_CubAlmSemanaEnter
      OnExit = Txt_CubAlmSemanaExit
      OnKeyPress = Txt_CubAlmSemanaKeyPress
    end
    object Txt_CubAlmFDS: TEdit
      Left = 191
      Top = 43
      Width = 90
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnEnter = Txt_CubAlmFDSEnter
      OnExit = Txt_CubAlmFDSExit
      OnKeyPress = Txt_CubAlmFDSKeyPress
    end
    object Txt_CubCenaSemana: TEdit
      Left = 192
      Top = 70
      Width = 90
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnEnter = Txt_CubCenaSemanaEnter
      OnExit = Txt_CubCenaSemanaExit
      OnKeyPress = Txt_CubCenaSemanaKeyPress
    end
    object Txt_CubCenaFDS: TEdit
      Left = 191
      Top = 97
      Width = 90
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      OnEnter = Txt_CubCenaFDSEnter
      OnExit = Txt_CubCenaFDSExit
      OnKeyPress = Txt_CubCenaFDSKeyPress
    end
    object Button3: TButton
      Left = 80
      Top = 192
      Width = 137
      Height = 25
      Caption = 'Calcular los Cubiertos'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = Button3Click
    end
    object Txt_CubNocheSem: TEdit
      Left = 191
      Top = 124
      Width = 89
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
    object Txt_CubNocheFDS: TEdit
      Left = 193
      Top = 151
      Width = 89
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 6
    end
  end
  object Q1: TQuery
    DatabaseName = 'bdpos'
    Left = 16
    Top = 496
  end
  object Query1: TQuery
    Active = True
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'select id_periodo, CAST(CONCAT("PERIODO ",id_periodo, " ",finici' +
        'o, " - ",ftermino) as CHAR) AS  texto  from periodo')
    Left = 248
    Top = 8
  end
  object DataSource1: TDataSource
    DataSet = Query1
    Left = 280
    Top = 8
  end
  object Q2: TQuery
    DatabaseName = 'bdpos'
    Left = 48
    Top = 496
  end
  object Composite: TQRCompositeReport
    OnAddReports = CompositeAddReports
    Options = []
    PrinterSettings.Copies = 1
    PrinterSettings.OutputBin = Auto
    PrinterSettings.Duplex = False
    PrinterSettings.FirstPage = 0
    PrinterSettings.LastPage = 0
    PrinterSettings.UseStandardprinter = False
    PrinterSettings.UseCustomBinCode = False
    PrinterSettings.CustomBinCode = 0
    PrinterSettings.ExtendedDuplex = 0
    PrinterSettings.UseCustomPaperCode = False
    PrinterSettings.CustomPaperCode = 0
    PrinterSettings.PrintMetaFile = False
    PrinterSettings.MemoryLimit = 1000000
    PrinterSettings.PrintQuality = 0
    PrinterSettings.Collate = 0
    PrinterSettings.ColorOption = 0
    PrinterSettings.Orientation = poPortrait
    PrinterSettings.PaperSize = Letter
    PageCount = 0
    Left = 664
    Top = 488
  end
end
