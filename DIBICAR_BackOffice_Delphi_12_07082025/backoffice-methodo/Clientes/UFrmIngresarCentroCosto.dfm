object FrmIngresarCentroCosto: TFrmIngresarCentroCosto
  Left = 364
  Top = 177
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Ingreso de Centro de Costo'
  ClientHeight = 155
  ClientWidth = 371
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 3
    Top = 2
    Width = 366
    Height = 111
    Caption = 'Centro de Costo'
    TabOrder = 0
    object Label3: TLabel
      Left = 9
      Top = 32
      Width = 105
      Height = 13
      Caption = 'ID Centro de Costo    :'
    end
    object Label4: TLabel
      Left = 10
      Top = 72
      Width = 106
      Height = 13
      Caption = 'Nombre                      :'
    end
    object Edit1: TEdit
      Left = 121
      Top = 30
      Width = 105
      Height = 21
      Color = clMenu
      ReadOnly = True
      TabOrder = 0
    end
    object Edit2: TEdit
      Left = 120
      Top = 72
      Width = 233
      Height = 21
      MaxLength = 50
      TabOrder = 1
      OnExit = Edit2Exit
    end
  end
  object Graba: TButton
    Left = 184
    Top = 124
    Width = 89
    Height = 25
    Hint = 'Haga click aquí para Grabar Centro de Costo'
    Caption = '&Grabar Datos'
    Default = True
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
    OnClick = GrabaClick
  end
  object Cancela: TButton
    Left = 280
    Top = 124
    Width = 89
    Height = 25
    Hint = 'Haga click aquí para Cerrar la Ventana sin Guardar los Datos'
    Caption = '&Cancelar'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 2
    OnClick = CancelaClick
  end
  object Centro: TTable
    DatabaseName = 'BDPos'
    TableName = 'Centro_Costo'
    Left = 32
    Top = 112
    object CentroId_CentroCosto: TAutoIncField
      FieldName = 'Id_CentroCosto'
      ReadOnly = True
    end
    object CentroId_Cliente: TIntegerField
      FieldName = 'Id_Cliente'
    end
    object CentroNombre: TStringField
      FieldName = 'Nombre'
      Size = 50
    end
  end
  object TClientes: TTable
    DatabaseName = 'BDPos'
    TableName = 'clientes.DB'
    Left = 64
    Top = 112
    object TClientesID_Cliente: TAutoIncField
      FieldName = 'ID_Cliente'
      ReadOnly = True
    end
    object TClientesRut: TStringField
      FieldName = 'Rut'
      Required = True
      Size = 9
    end
    object TClientesNombre: TStringField
      FieldName = 'Nombre'
      Size = 40
    end
    object TClientesApellidos: TStringField
      FieldName = 'Apellidos'
      Size = 18
    end
    object TClientesActividad: TStringField
      FieldName = 'Actividad'
    end
    object TClientesDireccion: TStringField
      FieldName = 'Direccion'
      Size = 30
    end
    object TClientesComuna: TStringField
      FieldName = 'Comuna'
      Size = 15
    end
    object TClientesCiudad: TStringField
      FieldName = 'Ciudad'
      Size = 15
    end
    object TClientesTelefono_Casa: TStringField
      FieldName = 'Telefono_Casa'
    end
    object TClientesTelefono_Of: TStringField
      FieldName = 'Telefono_Of'
    end
    object TClientesObservaciones: TStringField
      FieldName = 'Observaciones'
      Size = 100
    end
    object TClientesFecha_Ingreso: TStringField
      FieldName = 'Fecha_Ingreso'
      Size = 10
    end
    object TClientesFecha_Modificacion: TDateField
      FieldName = 'Fecha_Modificacion'
    end
    object TClientesTope_Credito: TCurrencyField
      FieldName = 'Tope_Credito'
    end
    object TClientesId_convenio: TIntegerField
      FieldName = 'Id_convenio'
    end
    object TClientesId_padre: TIntegerField
      FieldName = 'Id_padre'
    end
    object TClientesTipo: TStringField
      FieldName = 'Tipo'
      Size = 10
    end
    object TClientesId_centroCosto: TIntegerField
      FieldName = 'Id_centroCosto'
    end
    object TClientesNroTarjeta: TStringField
      FieldName = 'NroTarjeta'
      Size = 50
    end
  end
end
