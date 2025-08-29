object frmNewOperador: TfrmNewOperador
  Left = 239
  Top = 196
  Caption = 'Nuevo Operador'
  ClientHeight = 432
  ClientWidth = 837
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poMainFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 369
    Height = 350
    TabOrder = 0
    object Label1: TLabel
      Left = 70
      Top = 12
      Width = 33
      Height = 13
      Caption = 'C'#243'digo'
    end
    object Label2: TLabel
      Left = 66
      Top = 36
      Width = 37
      Height = 13
      Caption = 'Nombre'
    end
    object Label10: TLabel
      Left = 75
      Top = 69
      Width = 28
      Height = 13
      Caption = 'Email:'
    end
    object Label3: TLabel
      Left = 80
      Top = 129
      Width = 23
      Height = 13
      Caption = 'Perfil'
    end
    object Label4: TLabel
      Left = 61
      Top = 153
      Width = 42
      Height = 13
      Caption = 'Comisi'#243'n'
    end
    object Label6: TLabel
      Left = 19
      Top = 177
      Width = 84
      Height = 13
      Caption = 'Centro de Ingreso'
    end
    object Label7: TLabel
      Left = 76
      Top = 201
      Width = 27
      Height = 13
      Caption = 'Sal'#243'n'
    end
    object Label8: TLabel
      Left = 64
      Top = 271
      Width = 26
      Height = 13
      Caption = 'Login'
    end
    object Label9: TLabel
      Left = 208
      Top = 271
      Width = 46
      Height = 13
      Caption = 'Password'
    end
    object Label5: TLabel
      Left = 170
      Top = 153
      Width = 8
      Height = 13
      Caption = '%'
    end
    object Label11: TLabel
      Left = 178
      Top = 101
      Width = 3
      Height = 13
      Caption = '-'
    end
    object Label12: TLabel
      Left = 75
      Top = 101
      Width = 17
      Height = 13
      Caption = 'Rut'
    end
    object txt_Codigo: TEdit
      Left = 112
      Top = 8
      Width = 41
      Height = 21
      Color = cl3DLight
      Enabled = False
      TabOrder = 0
    end
    object txt_Nombre: TEdit
      Left = 112
      Top = 32
      Width = 177
      Height = 21
      TabOrder = 1
      OnExit = txt_NombreExit
    end
    object email: TEdit
      Left = 112
      Top = 67
      Width = 176
      Height = 21
      MaxLength = 70
      TabOrder = 2
    end
    object cbx_Perfil: TDBLookupComboBox
      Left = 112
      Top = 125
      Width = 177
      Height = 21
      KeyField = 'id_perfil'
      ListField = 'nombre'
      ListSource = DS_Perfiles
      TabOrder = 3
    end
    object txt_Comision: TEdit
      Left = 112
      Top = 149
      Width = 49
      Height = 21
      MaxLength = 5
      TabOrder = 4
      Text = 'txt_Comision'
      OnKeyPress = txt_ComisionKeyPress
    end
    object cbx_CentroIngreso: TDBLookupComboBox
      Left = 112
      Top = 173
      Width = 177
      Height = 21
      KeyField = 'ID_CENTROINGRESO'
      ListField = 'NOMBRE'
      ListSource = DS_CentrosIngresos
      TabOrder = 5
    end
    object cbx_Salon: TDBLookupComboBox
      Left = 112
      Top = 197
      Width = 177
      Height = 21
      KeyField = 'ID_SALON'
      ListField = 'NOMBRE'
      ListSource = DS_Salon
      TabOrder = 6
    end
    object chk_reparto: TCheckBox
      Left = 112
      Top = 237
      Width = 169
      Height = 17
      Caption = 'Realiza Repartos (Delivery)'
      TabOrder = 7
    end
    object txt_Login: TEdit
      Left = 103
      Top = 269
      Width = 89
      Height = 21
      MaxLength = 8
      TabOrder = 8
      Text = 'txt_Login'
      OnExit = txt_LoginExit
    end
    object txt_Pass: TEdit
      Left = 263
      Top = 269
      Width = 89
      Height = 21
      MaxLength = 12
      PasswordChar = '*'
      TabOrder = 9
      Text = 'txt_Pass'
    end
    object Button1: TcxButton
      Left = 96
      Top = 309
      Width = 97
      Height = 25
      Caption = 'Ingresar'
      TabOrder = 10
      OnClick = Button1Click
    end
    object Button2: TcxButton
      Left = 208
      Top = 309
      Width = 97
      Height = 25
      Cancel = True
      Caption = 'Cancelar'
      TabOrder = 11
      OnClick = Button2Click
    end
    object MRut: TEdit
      Left = 112
      Top = 98
      Width = 65
      Height = 21
      MaxLength = 8
      TabOrder = 12
      OnExit = MRutExit
      OnKeyPress = MRutKeyPress
    end
    object Edv: TEdit
      Left = 27
      Top = 98
      Width = 30
      Height = 21
      Enabled = False
      MaxLength = 1
      TabOrder = 14
      Visible = False
    end
    object Edit1: TEdit
      Left = 187
      Top = 98
      Width = 14
      Height = 21
      MaxLength = 1
      TabOrder = 13
      OnExit = Edit1Exit
      OnKeyPress = Edit1KeyPress
    end
  end
  object DS_Perfiles: TDataSource
    DataSet = qSS_qPerfiles
    Left = 304
    Top = 40
  end
  object DS_CentrosIngresos: TDataSource
    DataSet = qSS_qCentrosIngreso
    Left = 312
    Top = 80
  end
  object DS_Salon: TDataSource
    DataSet = qSS_qSalones
    Left = 312
    Top = 128
  end
  object qSS_qPerfiles: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_perfil, nombre from perfil')
    Left = 21
    Top = 40
  end
  object qSS_qCentrosIngreso: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select * from centro_ingreso')
    Left = 21
    Top = 96
  end
  object qSS_qSalones: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id_salon, nombre from salon')
    Left = 29
    Top = 153
  end
end
