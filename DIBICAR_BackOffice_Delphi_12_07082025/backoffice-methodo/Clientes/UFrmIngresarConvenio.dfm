object FrmIngresarConvenio: TFrmIngresarConvenio
  Left = 315
  Top = 116
  AutoSize = True
  BorderIcons = []
  BorderStyle = bsSingle
  ClientHeight = 514
  ClientWidth = 497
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
  object Graba: TButton
    Left = 312
    Top = 452
    Width = 89
    Height = 25
    Hint = 'Haga click aqu'#237' solo para Grabar Convenio y Cerrar la Ventana'
    Caption = '&Grabar Datos'
    Default = True
    ParentShowHint = False
    ShowHint = True
    TabOrder = 2
    OnClick = GrabaClick
  end
  object Cancela: TButton
    Left = 408
    Top = 452
    Width = 89
    Height = 25
    Hint = 'Haga click aqu'#237' para Cerrar la Ventana sin Guardar los Datos'
    Caption = '&Cancelar'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 3
    OnClick = CancelaClick
  end
  object GroupBox2: TGroupBox
    Left = 0
    Top = 240
    Width = 497
    Height = 201
    Caption = 'Datos de la Composici'#243'n de Servicios'
    TabOrder = 0
    object Label8: TLabel
      Left = 8
      Top = 68
      Width = 37
      Height = 13
      Caption = 'Nombre'
    end
    object Label2: TLabel
      Left = 8
      Top = 20
      Width = 33
      Height = 13
      Caption = 'C'#243'digo'
    end
    object LTotal: TLabel
      Left = 8
      Top = 152
      Width = 93
      Height = 13
      Caption = 'Total Convenio     : '
      Visible = False
    end
    object CodTip: TEdit
      Left = 8
      Top = 36
      Width = 73
      Height = 21
      TabOrder = 0
      OnExit = CodTipExit
    end
    object NomTip: TEdit
      Left = 8
      Top = 84
      Width = 137
      Height = 21
      BevelEdges = [beTop, beRight, beBottom]
      MaxLength = 30
      TabOrder = 1
      OnExit = NomTipExit
    end
    object GroupBox4: TGroupBox
      Left = 176
      Top = 16
      Width = 313
      Height = 177
      Caption = 'Productos de la Composici'#243'n de Servicios'
      TabOrder = 2
      object Label14: TLabel
        Left = 147
        Top = 19
        Width = 54
        Height = 26
        Hint = 'Precio de Producto ya ReAjustado'
        Caption = 'Precio Reajustado'
        ParentShowHint = False
        ShowHint = True
        WordWrap = True
      end
      object Label15: TLabel
        Left = 229
        Top = 32
        Width = 20
        Height = 13
        Hint = 'Porcentaje de Aumento'
        Caption = 'M'#225's'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -8
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
      end
      object Label16: TLabel
        Left = 220
        Top = 16
        Width = 77
        Height = 13
        Caption = '( % )  Porcentaje'
      end
      object Label17: TLabel
        Left = 265
        Top = 32
        Width = 32
        Height = 13
        Hint = 'Porcentaje de Descuento'
        Caption = 'Menos'
        ParentShowHint = False
        ShowHint = True
      end
      object SgProd: TStringGrid
        Left = 8
        Top = 48
        Width = 302
        Height = 121
        DefaultColWidth = 90
        FixedCols = 0
        RowCount = 2
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goTabs, goRowSelect]
        ScrollBars = ssVertical
        TabOrder = 0
        ColWidths = (
          48
          84
          68
          46
          45)
      end
    end
    object Total: TEdit
      Left = 104
      Top = 149
      Width = 65
      Height = 21
      ReadOnly = True
      TabOrder = 3
      Visible = False
    end
    object Libre: TCheckBox
      Left = 8
      Top = 120
      Width = 89
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Libre Elecci'#243'n'
      TabOrder = 4
      Visible = False
    end
  end
  object GroupBox3: TGroupBox
    Left = 0
    Top = 0
    Width = 497
    Height = 233
    TabOrder = 1
    object Label3: TLabel
      Left = 257
      Top = 56
      Width = 73
      Height = 13
      Caption = 'Fecha de Inicio'
    end
    object Label4: TLabel
      Left = 361
      Top = 56
      Width = 71
      Height = 13
      Caption = 'Fecha T'#233'rmino'
    end
    object Label5: TLabel
      Left = 17
      Top = 15
      Width = 85
      Height = 13
      Caption = 'Nombre Convenio'
    end
    object Label6: TLabel
      Left = 177
      Top = 15
      Width = 119
      Height = 13
      Caption = 'Descripci'#243'n de Convenio'
    end
    object Label11: TLabel
      Left = 16
      Top = 104
      Width = 86
      Height = 13
      Caption = 'Dia de Pago        :'
    end
    object Label1: TLabel
      Left = 16
      Top = 56
      Width = 46
      Height = 13
      Caption = 'ID Cliente'
    end
    object Label7: TLabel
      Left = 80
      Top = 56
      Width = 72
      Height = 13
      Caption = 'Nombre Cliente'
    end
    object Label13: TLabel
      Left = 248
      Top = 109
      Width = 90
      Height = 13
      Caption = 'C'#243'digo Convenio  :'
      Visible = False
    end
    object Fecha1: TDateTimePicker
      Left = 256
      Top = 72
      Width = 89
      Height = 25
      Date = 37054.535074074100000000
      Time = 37054.535074074100000000
      TabOrder = 4
      OnExit = Fecha1Exit
    end
    object Fecha2: TDateTimePicker
      Left = 360
      Top = 72
      Width = 89
      Height = 25
      Date = 37054.535374768500000000
      Time = 37054.535374768500000000
      TabOrder = 5
      OnClick = Fecha2Exit
      OnExit = Fecha2Exit
    end
    object NomC: TEdit
      Left = 16
      Top = 28
      Width = 137
      Height = 21
      MaxLength = 30
      TabOrder = 0
      OnExit = NomCExit
    end
    object DesC: TEdit
      Left = 176
      Top = 28
      Width = 273
      Height = 21
      MaxLength = 70
      TabOrder = 1
      OnExit = DesCExit
    end
    object FPago: TEdit
      Left = 120
      Top = 102
      Width = 25
      Height = 21
      MaxLength = 2
      TabOrder = 6
      OnExit = FPagoExit
    end
    object GroupBox5: TGroupBox
      Left = 8
      Top = 128
      Width = 481
      Height = 97
      Caption = 'Bloqueo'
      TabOrder = 7
      object Label9: TLabel
        Left = 136
        Top = 16
        Width = 46
        Height = 13
        Caption = 'Desde    :'
        Enabled = False
      end
      object Label10: TLabel
        Left = 288
        Top = 16
        Width = 40
        Height = 13
        Caption = 'Hasta   :'
        Enabled = False
      end
      object Label12: TLabel
        Left = 136
        Top = 39
        Width = 88
        Height = 13
        Caption = 'Raz'#243'n de Bloqueo'
        Enabled = False
      end
      object CheckBox1: TCheckBox
        Left = 16
        Top = 40
        Width = 73
        Height = 17
        Caption = 'Indefinido'
        TabOrder = 0
        OnClick = CheckBox1Click
        OnMouseDown = CheckBox1MouseDown
      end
      object CheckBox2: TCheckBox
        Left = 16
        Top = 64
        Width = 73
        Height = 17
        Caption = 'Por Fecha'
        TabOrder = 1
        OnClick = CheckBox2Click
        OnMouseDown = CheckBox2MouseDown
      end
      object InicBloqueo: TDateTimePicker
        Left = 192
        Top = 13
        Width = 81
        Height = 21
        Date = 37065.750603819400000000
        Time = 37065.750603819400000000
        Enabled = False
        TabOrder = 2
        OnExit = InicBloqueoExit
      end
      object TermBloqueo: TDateTimePicker
        Left = 336
        Top = 12
        Width = 81
        Height = 21
        Date = 37065.750603819400000000
        Time = 37065.750603819400000000
        Enabled = False
        TabOrder = 3
        OnClick = TermBloqueoExit
        OnExit = TermBloqueoExit
      end
      object Razon: TEdit
        Left = 136
        Top = 56
        Width = 281
        Height = 21
        Enabled = False
        MaxLength = 50
        TabOrder = 4
        OnExit = RazonExit
      end
      object NoBloqueo: TCheckBox
        Left = 16
        Top = 16
        Width = 89
        Height = 17
        Caption = 'No Bloqueado'
        Checked = True
        State = cbChecked
        TabOrder = 5
        OnClick = NoBloqueoClick
        OnMouseDown = NoBloqueoMouseDown
      end
    end
    object CodConvenio: TEdit
      Left = 344
      Top = 105
      Width = 73
      Height = 21
      TabOrder = 8
      Visible = False
    end
    object CodClie: TEdit
      Left = 16
      Top = 75
      Width = 57
      Height = 21
      TabOrder = 2
      OnExit = CodClieExit
    end
    object NomClie: TEdit
      Left = 79
      Top = 75
      Width = 161
      Height = 21
      MaxLength = 50
      TabOrder = 3
      OnExit = NomClieExit
    end
  end
  object BContinua: TButton
    Left = 136
    Top = 452
    Width = 169
    Height = 25
    Hint = 
      'Haga click aqu'#237' para Grabar Convenio y Asociar Convenios/CC por ' +
      'Funcionarios'
    Caption = 'Convenios/CC por &Funcionarios'
    Enabled = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 4
    Visible = False
    OnClick = BContinuaClick
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 483
    Width = 489
    Height = 31
    TabOrder = 5
  end
  object Convenio: TTable
    DatabaseName = 'BDPos'
    TableName = 'Convenio'
    Left = 46
    Top = 429
  end
  object TClientes: TTable
    DatabaseName = 'BDPos'
    TableName = 'clientes'
    Left = 70
    Top = 436
    object TClientesid_cliente: TIntegerField
      FieldName = 'id_cliente'
    end
    object TClientesRUT: TStringField
      FieldName = 'RUT'
      Size = 9
    end
    object TClientesNOMBRE: TStringField
      FieldName = 'NOMBRE'
      Size = 40
    end
    object TClientesAPELLIDOS: TStringField
      FieldName = 'APELLIDOS'
      Size = 18
    end
    object TClientesACTIVIDAD: TStringField
      FieldName = 'ACTIVIDAD'
    end
    object TClientesDIRECCION: TStringField
      FieldName = 'DIRECCION'
      Size = 30
    end
    object TClientesCOMUNA: TStringField
      FieldName = 'COMUNA'
      Size = 15
    end
    object TClientesCIUDAD: TStringField
      FieldName = 'CIUDAD'
      Size = 15
    end
    object TClientesTELEFONO_CASA: TStringField
      FieldName = 'TELEFONO_CASA'
    end
    object TClientesTELEFONO_OF: TStringField
      FieldName = 'TELEFONO_OF'
    end
    object TClientesOBSERVACIONES: TStringField
      FieldName = 'OBSERVACIONES'
      Size = 100
    end
    object TClientesFECHA_INGRESO: TDateField
      FieldName = 'FECHA_INGRESO'
    end
    object TClientesFECHA_MODIFICACION: TDateField
      FieldName = 'FECHA_MODIFICACION'
    end
    object TClientesTOPE_CREDITO: TFloatField
      FieldName = 'TOPE_CREDITO'
    end
    object TClientesID_CONVENIO: TIntegerField
      FieldName = 'ID_CONVENIO'
    end
    object TClientesID_PADRE: TIntegerField
      FieldName = 'ID_PADRE'
    end
    object TClientesTIPO: TStringField
      FieldName = 'TIPO'
      Size = 10
    end
    object TClientesID_CENTROCOSTO: TIntegerField
      FieldName = 'ID_CENTROCOSTO'
    end
    object TClientesNROTARJETA: TStringField
      FieldName = 'NROTARJETA'
      Size = 50
    end
    object TClientesINIBLOQ: TDateField
      FieldName = 'INIBLOQ'
    end
    object TClientesFINBLOQ: TDateField
      FieldName = 'FINBLOQ'
    end
    object TClientesBLOQUEADO: TFloatField
      FieldName = 'BLOQUEADO'
    end
    object TClientesCDIARIO: TIntegerField
      FieldName = 'CDIARIO'
    end
    object TClientesRAZONBLOQ: TStringField
      FieldName = 'RAZONBLOQ'
      Size = 100
    end
    object TClientesDV: TStringField
      FieldName = 'DV'
      FixedChar = True
      Size = 1
    end
    object TClientesTOPE_CONSUMO: TFloatField
      FieldName = 'TOPE_CONSUMO'
    end
    object TClientesACTIVO: TIntegerField
      FieldName = 'ACTIVO'
    end
    object TClientesUSA_DELIVERY: TIntegerField
      FieldName = 'USA_DELIVERY'
    end
    object TClientessobregiro: TIntegerField
      FieldName = 'sobregiro'
    end
    object TClientesCUMPLE: TDateField
      FieldName = 'CUMPLE'
    end
    object TClientesTIPO_PUNTAJE: TIntegerField
      FieldName = 'TIPO_PUNTAJE'
    end
    object TClientesPUNTAJE: TIntegerField
      FieldName = 'PUNTAJE'
    end
    object TClientesEMAIL: TStringField
      FieldName = 'EMAIL'
      Size = 100
    end
    object TClientesCREDITO_RESTRINGIDO: TIntegerField
      FieldName = 'CREDITO_RESTRINGIDO'
    end
    object TClientesCREDITO_LIBRE: TIntegerField
      FieldName = 'CREDITO_LIBRE'
    end
    object TClientessocio: TIntegerField
      FieldName = 'socio'
    end
    object TClientesid_operador: TIntegerField
      FieldName = 'id_operador'
    end
    object TClientesH_INI_BLOQUEO: TTimeField
      FieldName = 'H_INI_BLOQUEO'
    end
    object TClientesH_FIN_BLOQUEO: TTimeField
      FieldName = 'H_FIN_BLOQUEO'
    end
  end
  object TTipo: TTable
    DatabaseName = 'BDPos'
    TableName = 'Tipo_Convenio'
    Left = 6
    Top = 444
    object TTipoID_TIPO_CONVENIO: TIntegerField
      FieldName = 'ID_TIPO_CONVENIO'
      Required = True
    end
    object TTipoNOMBRE: TStringField
      FieldName = 'NOMBRE'
      Size = 30
    end
    object TTipoDESCRIPCION: TStringField
      FieldName = 'DESCRIPCION'
      Size = 100
    end
  end
  object QTipo: TQuery
    DatabaseName = 'BDPos'
    SQL.Strings = (
      'Select *'
      'From Detalle_Tipo_Convenio D, Producto P'
      'Where D.Id_Tipo_Convenio=:Tip  And P.Id_Producto=D.Id_Producto'
      'Order By P.Descripcion')
    Left = 104
    Top = 360
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Tip'
        ParamType = ptUnknown
      end>
  end
  object QProd: TQuery
    DatabaseName = 'BDPos'
    SQL.Strings = (
      'Select * From Producto')
    Left = 456
    Top = 16
  end
end
