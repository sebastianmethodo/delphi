object FrmFiltroComensales: TFrmFiltroComensales
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Filtro comensales gastron'#243'mico'
  ClientHeight = 600
  ClientWidth = 381
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  TextHeight = 13
  object dxPanel1: TdxPanel
    Left = 8
    Top = 4
    Width = 365
    Height = 149
    LookAndFeel.Kind = lfStandard
    LookAndFeel.NativeStyle = False
    LookAndFeel.SkinName = 'WXI'
    TabOrder = 2
    object chk_fecha: TcxCheckBox
      Left = 16
      Top = 14
      Caption = 'Por fecha'
      ParentFont = False
      State = cbsChecked
      Style.BorderStyle = ebsNone
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.LookAndFeel.Kind = lfStandard
      Style.LookAndFeel.SkinName = 'WXI'
      Style.TransparentBorder = False
      Style.IsFontAssigned = True
      StyleDisabled.LookAndFeel.Kind = lfStandard
      StyleDisabled.LookAndFeel.SkinName = 'WXI'
      StyleFocused.LookAndFeel.Kind = lfStandard
      StyleFocused.LookAndFeel.SkinName = 'WXI'
      StyleHot.LookAndFeel.Kind = lfStandard
      StyleHot.LookAndFeel.SkinName = 'WXI'
      StyleReadOnly.LookAndFeel.Kind = lfStandard
      StyleReadOnly.LookAndFeel.SkinName = 'WXI'
      TabOrder = 0
      Transparent = True
    end
    object cxLabel1: TcxLabel
      Left = 52
      Top = 45
      AutoSize = False
      Caption = 'Desde :'
      ParentFont = False
      Style.BorderStyle = ebsOffice11
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 1
      Transparent = True
      Height = 27
      Width = 50
    end
    object cxLabel2: TcxLabel
      Left = 52
      Top = 79
      AutoSize = False
      Caption = 'Hasta :'
      ParentFont = False
      Style.BorderStyle = ebsOffice11
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 2
      Transparent = True
      Height = 27
      Width = 50
    end
    object cxLabel3: TcxLabel
      Left = 15
      Top = 119
      Caption = 'Selecciones un rango de fechas'
      ParentFont = False
      Style.BorderStyle = ebsNone
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.LookAndFeel.SkinName = 'Office2007Green'
      Style.IsFontAssigned = True
      StyleDisabled.LookAndFeel.SkinName = 'Office2007Green'
      StyleFocused.LookAndFeel.SkinName = 'Office2007Green'
      StyleHot.LookAndFeel.SkinName = 'Office2007Green'
      TabOrder = 3
      Transparent = True
    end
    object desde: TcxDateEdit
      Left = 148
      Top = 45
      EditValue = 45436d
      ParentFont = False
      Properties.DisplayFormat = 'dd-mm-yyyy'
      Properties.EditFormat = 'dd-mm-yyyy'
      Properties.ShowOnlyValidDates = True
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 4
      Width = 194
    end
    object hasta: TcxDateEdit
      Left = 148
      Top = 79
      EditValue = 45436d
      ParentFont = False
      Properties.DisplayFormat = 'dd-mm-yyyy'
      Properties.EditFormat = 'dd-mm-yyyy'
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 5
      Width = 194
    end
  end
  object cxbt_salir: TcxButton
    Left = 198
    Top = 527
    Width = 139
    Height = 41
    Caption = '&Salir'
    LookAndFeel.Kind = lfOffice11
    LookAndFeel.NativeStyle = True
    LookAndFeel.SkinName = 'Office2007Green'
    TabOrder = 0
    OnClick = cxbt_salirClick
  end
  object cxbt_procesar: TcxButton
    Left = 31
    Top = 527
    Width = 139
    Height = 41
    Caption = '&Procesar'
    LookAndFeel.Kind = lfOffice11
    LookAndFeel.NativeStyle = True
    LookAndFeel.SkinName = 'Office2007Green'
    TabOrder = 1
    OnClick = cxbt_procesarClick
  end
  object dxPanel2: TdxPanel
    Left = 8
    Top = 159
    Width = 365
    Height = 95
    LookAndFeel.Kind = lfStandard
    LookAndFeel.NativeStyle = False
    LookAndFeel.SkinName = 'WXI'
    TabOrder = 3
    object chk_funcionario: TcxCheckBox
      Left = 16
      Top = 14
      Caption = 'Por tipo funcionario'
      ParentFont = False
      Style.BorderStyle = ebsNone
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.LookAndFeel.Kind = lfStandard
      Style.LookAndFeel.SkinName = 'WXI'
      Style.TransparentBorder = False
      Style.IsFontAssigned = True
      StyleDisabled.LookAndFeel.Kind = lfStandard
      StyleDisabled.LookAndFeel.SkinName = 'WXI'
      StyleFocused.LookAndFeel.Kind = lfStandard
      StyleFocused.LookAndFeel.SkinName = 'WXI'
      StyleHot.LookAndFeel.Kind = lfStandard
      StyleHot.LookAndFeel.SkinName = 'WXI'
      StyleReadOnly.LookAndFeel.Kind = lfStandard
      StyleReadOnly.LookAndFeel.SkinName = 'WXI'
      TabOrder = 0
      Transparent = True
      OnClick = chk_funcionarioClick
    end
    object rdb_invitado: TcxRadioButton
      Left = 16
      Top = 50
      Width = 113
      Height = 17
      Caption = 'Invitado'
      Enabled = False
      TabOrder = 1
      LookAndFeel.Kind = lfStandard
      LookAndFeel.SkinName = 'WXI'
      Transparent = True
    end
    object rdb_funcionario: TcxRadioButton
      Left = 135
      Top = 50
      Width = 113
      Height = 17
      Caption = 'Funcionario'
      Enabled = False
      TabOrder = 2
      LookAndFeel.Kind = lfStandard
      LookAndFeel.SkinName = 'WXI'
      Transparent = True
    end
    object rdb_todos: TcxRadioButton
      Left = 260
      Top = 50
      Width = 90
      Height = 17
      Caption = 'Todos'
      Checked = True
      Enabled = False
      TabOrder = 3
      TabStop = True
      LookAndFeel.Kind = lfStandard
      LookAndFeel.SkinName = 'WXI'
      Transparent = True
    end
  end
  object dxPanel3: TdxPanel
    Left = 8
    Top = 258
    Width = 365
    Height = 95
    LookAndFeel.Kind = lfStandard
    LookAndFeel.NativeStyle = False
    LookAndFeel.SkinName = 'WXI'
    TabOrder = 4
    object chk_grado: TcxCheckBox
      Left = 16
      Top = 14
      Caption = 'Por grado'
      ParentFont = False
      Style.BorderStyle = ebsNone
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.LookAndFeel.Kind = lfFlat
      Style.LookAndFeel.SkinName = 'WXI'
      Style.TransparentBorder = False
      Style.IsFontAssigned = True
      StyleDisabled.LookAndFeel.Kind = lfFlat
      StyleDisabled.LookAndFeel.SkinName = 'WXI'
      StyleFocused.LookAndFeel.Kind = lfFlat
      StyleFocused.LookAndFeel.SkinName = 'WXI'
      StyleHot.LookAndFeel.Kind = lfFlat
      StyleHot.LookAndFeel.SkinName = 'WXI'
      StyleReadOnly.LookAndFeel.Kind = lfFlat
      StyleReadOnly.LookAndFeel.SkinName = 'WXI'
      TabOrder = 0
      Transparent = True
      OnClick = chk_gradoClick
    end
    object cbx_grado: TcxLookupComboBox
      Left = 120
      Top = 24
      AutoSize = False
      Enabled = False
      Properties.KeyFieldNames = 'id'
      Properties.ListColumns = <
        item
          FieldName = 'nombre'
        end>
      Properties.ListSource = ds_Grado
      Style.LookAndFeel.Kind = lfOffice11
      Style.LookAndFeel.SkinName = 'WXI'
      StyleDisabled.LookAndFeel.Kind = lfOffice11
      StyleDisabled.LookAndFeel.SkinName = 'WXI'
      StyleFocused.LookAndFeel.Kind = lfOffice11
      StyleFocused.LookAndFeel.SkinName = 'WXI'
      StyleHot.LookAndFeel.Kind = lfOffice11
      StyleHot.LookAndFeel.SkinName = 'WXI'
      StyleReadOnly.LookAndFeel.Kind = lfOffice11
      StyleReadOnly.LookAndFeel.SkinName = 'WXI'
      TabOrder = 1
      Height = 25
      Width = 222
    end
    object cxLabel4: TcxLabel
      Left = 15
      Top = 60
      Caption = 'Seleccione el grado de su interes'
      ParentFont = False
      Style.BorderStyle = ebsNone
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.LookAndFeel.SkinName = 'Office2007Green'
      Style.IsFontAssigned = True
      StyleDisabled.LookAndFeel.SkinName = 'Office2007Green'
      StyleFocused.LookAndFeel.SkinName = 'Office2007Green'
      StyleHot.LookAndFeel.SkinName = 'Office2007Green'
      TabOrder = 2
      Transparent = True
    end
  end
  object dxPanel4: TdxPanel
    Left = 8
    Top = 359
    Width = 365
    Height = 95
    LookAndFeel.Kind = lfStandard
    LookAndFeel.NativeStyle = False
    LookAndFeel.SkinName = 'WXI'
    TabOrder = 5
    object chk_nivel: TcxCheckBox
      Left = 16
      Top = 14
      Caption = 'Por nivel'
      ParentFont = False
      Style.BorderStyle = ebsNone
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.LookAndFeel.Kind = lfStandard
      Style.LookAndFeel.SkinName = 'WXI'
      Style.TransparentBorder = False
      Style.IsFontAssigned = True
      StyleDisabled.LookAndFeel.Kind = lfStandard
      StyleDisabled.LookAndFeel.SkinName = 'WXI'
      StyleFocused.LookAndFeel.Kind = lfStandard
      StyleFocused.LookAndFeel.SkinName = 'WXI'
      StyleHot.LookAndFeel.Kind = lfStandard
      StyleHot.LookAndFeel.SkinName = 'WXI'
      StyleReadOnly.LookAndFeel.Kind = lfStandard
      StyleReadOnly.LookAndFeel.SkinName = 'WXI'
      TabOrder = 0
      Transparent = True
      OnClick = chk_nivelClick
    end
    object cxLabel5: TcxLabel
      Left = 14
      Top = 60
      Caption = 'Seleccione el nivel de su interes'
      ParentFont = False
      Style.BorderStyle = ebsNone
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.LookAndFeel.SkinName = 'Office2007Green'
      Style.IsFontAssigned = True
      StyleDisabled.LookAndFeel.SkinName = 'Office2007Green'
      StyleFocused.LookAndFeel.SkinName = 'Office2007Green'
      StyleHot.LookAndFeel.SkinName = 'Office2007Green'
      TabOrder = 1
      Transparent = True
    end
    object cb_nivel: TcxComboBox
      Left = 221
      Top = 24
      Enabled = False
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        '1'
        '2'
        '3')
      Style.LookAndFeel.Kind = lfOffice11
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.Kind = lfOffice11
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.LookAndFeel.Kind = lfOffice11
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.Kind = lfOffice11
      StyleHot.LookAndFeel.NativeStyle = False
      StyleReadOnly.LookAndFeel.Kind = lfOffice11
      StyleReadOnly.LookAndFeel.NativeStyle = False
      TabOrder = 2
      Width = 121
    end
  end
  object dxPanel5: TdxPanel
    Left = 8
    Top = 460
    Width = 365
    Height = 53
    LookAndFeel.Kind = lfStandard
    LookAndFeel.NativeStyle = False
    LookAndFeel.SkinName = 'WXI'
    TabOrder = 6
    object chk_excel: TcxCheckBox
      Left = 16
      Top = 14
      Caption = 'Exportar a excel'
      ParentFont = False
      Style.BorderStyle = ebsNone
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -12
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = [fsBold]
      Style.LookAndFeel.Kind = lfStandard
      Style.LookAndFeel.SkinName = 'WXI'
      Style.TransparentBorder = False
      Style.IsFontAssigned = True
      StyleDisabled.LookAndFeel.Kind = lfStandard
      StyleDisabled.LookAndFeel.SkinName = 'WXI'
      StyleFocused.LookAndFeel.Kind = lfStandard
      StyleFocused.LookAndFeel.SkinName = 'WXI'
      StyleHot.LookAndFeel.Kind = lfStandard
      StyleHot.LookAndFeel.SkinName = 'WXI'
      StyleReadOnly.LookAndFeel.Kind = lfStandard
      StyleReadOnly.LookAndFeel.SkinName = 'WXI'
      TabOrder = 0
      Transparent = True
    end
  end
  object desde_nuevo: TdxDateTimeWheelPicker
    Left = 389
    Top = 19
    Style.LookAndFeel.SkinName = 'iMaginary'
    StyleDisabled.LookAndFeel.SkinName = 'iMaginary'
    StyleFocused.LookAndFeel.SkinName = 'iMaginary'
    StyleHot.LookAndFeel.SkinName = 'iMaginary'
    TabOrder = 7
    Visible = False
    Height = 34
    Width = 249
  end
  object hasta_nuevo: TdxDateTimeWheelPicker
    Left = 389
    Top = 59
    Style.LookAndFeel.SkinName = 'iMaginary'
    StyleDisabled.LookAndFeel.SkinName = 'iMaginary'
    StyleFocused.LookAndFeel.SkinName = 'iMaginary'
    StyleHot.LookAndFeel.SkinName = 'iMaginary'
    TabOrder = 8
    Visible = False
    Height = 34
    Width = 249
  end
  object cxp_barra: TcxProgressBar
    Left = 0
    Top = 579
    Align = alBottom
    TabOrder = 9
    Width = 381
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.xls'
    Filter = '*.xls|*.xls'
    Left = 388
    Top = 462
  end
  object ds_Grado: TDataSource
    DataSet = qGrado
    Left = 384
    Top = 288
  end
  object qGrado: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select id, nombre from categoria_grado')
    Left = 424
    Top = 288
  end
  object excel1: TExcelApplication
    AutoConnect = False
    ConnectKind = ckRunningOrNew
    AutoQuit = False
    Left = 440
    Top = 464
  end
end
