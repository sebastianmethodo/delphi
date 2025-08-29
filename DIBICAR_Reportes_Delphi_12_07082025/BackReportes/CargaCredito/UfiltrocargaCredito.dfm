object frmFiltroCargaCredito: TfrmFiltroCargaCredito
  Left = 362
  Top = 170
  BorderIcons = [biSystemMenu]
  BorderStyle = bsDialog
  Caption = 'Reporte Carga de Cr'#233'dito'
  ClientHeight = 433
  ClientWidth = 410
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object btnProcesar: TButton
    Left = 176
    Top = 384
    Width = 113
    Height = 41
    Caption = 'Procesar'
    TabOrder = 0
    OnClick = btnProcesarClick
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 8
    Width = 393
    Height = 81
    Caption = 'Fecha'
    TabOrder = 1
    object Label1: TLabel
      Left = 112
      Top = 24
      Width = 37
      Height = 13
      Caption = 'Desde'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 256
      Top = 24
      Width = 34
      Height = 13
      Caption = 'Hasta'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object fechaini: TDateTimePicker
      Left = 112
      Top = 40
      Width = 121
      Height = 25
      Date = 39239.758456666700000000
      Time = 39239.758456666700000000
      TabOrder = 0
    end
    object fechafin: TDateTimePicker
      Left = 256
      Top = 40
      Width = 121
      Height = 25
      Date = 39239.758602604200000000
      Time = 39239.758602604200000000
      TabOrder = 1
    end
  end
  object GroupBox2: TGroupBox
    Left = 8
    Top = 89
    Width = 393
    Height = 73
    TabOrder = 2
    object chk_cliente: TCheckBox
      Left = 16
      Top = 32
      Width = 73
      Height = 17
      Caption = 'Cliente'
      TabOrder = 0
      OnClick = chk_clienteClick
    end
    object cbx_cliente: TDBLookupComboBox
      Left = 112
      Top = 24
      Width = 265
      Height = 21
      KeyField = 'id_cliente'
      ListField = 'nombre'
      ListSource = DataSource1
      TabOrder = 1
    end
  end
  object GroupBox3: TGroupBox
    Left = 8
    Top = 162
    Width = 393
    Height = 73
    TabOrder = 3
    object chk_centro: TCheckBox
      Left = 16
      Top = 32
      Width = 89
      Height = 17
      Caption = 'Centro Ingreso'
      TabOrder = 0
      OnClick = chk_centroClick
    end
    object cbx_centro: TDBLookupComboBox
      Left = 112
      Top = 24
      Width = 265
      Height = 21
      KeyField = 'id_centroingreso'
      ListField = 'nombre'
      ListSource = DataSource2
      TabOrder = 1
    end
  end
  object GroupBox4: TGroupBox
    Left = 8
    Top = 235
    Width = 393
    Height = 73
    TabOrder = 4
    object chk_operador: TCheckBox
      Left = 16
      Top = 32
      Width = 129
      Height = 17
      Caption = 'Operador'
      TabOrder = 0
      OnClick = chk_operadorClick
    end
    object cbx_operador: TDBLookupComboBox
      Left = 112
      Top = 24
      Width = 265
      Height = 21
      KeyField = 'id_operador'
      ListField = 'nombre'
      ListSource = DataSource3
      TabOrder = 1
    end
  end
  object RadioGroup1: TRadioGroup
    Left = 8
    Top = 308
    Width = 393
    Height = 65
    Caption = 'Tipo de Carga'
    TabOrder = 5
  end
  object rb_todas: TRadioButton
    Left = 32
    Top = 336
    Width = 97
    Height = 17
    Caption = 'Todas'
    Checked = True
    TabOrder = 6
    TabStop = True
  end
  object rb_rest: TRadioButton
    Left = 128
    Top = 336
    Width = 105
    Height = 17
    Caption = 'Restringida'
    TabOrder = 7
  end
  object rb_libre: TRadioButton
    Left = 248
    Top = 336
    Width = 97
    Height = 17
    Caption = 'Libre'
    TabOrder = 8
  end
  object Button1: TButton
    Left = 296
    Top = 384
    Width = 105
    Height = 41
    Caption = 'Salir'
    TabOrder = 9
    OnClick = Button1Click
  end
  object Qcli: TQuery
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'select upper(nombre) as nombre, id_cliente from clientes where a' +
        'ctivo=1 order by nombre')
    Left = 312
    Top = 121
  end
  object DataSource1: TDataSource
    DataSet = Qcli
    Left = 280
    Top = 121
  end
  object DataSource2: TDataSource
    DataSet = Qcentro
    Left = 304
    Top = 201
  end
  object Qcentro: TQuery
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'select upper(nombre) as nombre, id_centroingreso from centro_ing' +
        'reso order by nombre')
    Left = 336
    Top = 201
  end
  object Qoperador: TQuery
    DatabaseName = 'bdpos'
    SQL.Strings = (
      
        'select upper(nombre) as nombre, id_operador from operador where ' +
        'activo=1 order by nombre')
    Left = 312
    Top = 281
  end
  object DataSource3: TDataSource
    DataSet = Qoperador
    Left = 280
    Top = 281
  end
end
