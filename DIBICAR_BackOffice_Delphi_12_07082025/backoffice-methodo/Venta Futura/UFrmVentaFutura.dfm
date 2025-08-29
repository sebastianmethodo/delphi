object FrmVentaFutura: TFrmVentaFutura
  Left = 0
  Top = 0
  AutoSize = True
  BorderIcons = []
  BorderStyle = bsToolWindow
  Caption = 'Entrega de Pedidos'
  ClientHeight = 367
  ClientWidth = 911
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  OnActivate = FormActivate
  TextHeight = 13
  object PnlDetalle: TPanel
    Left = 155
    Top = 8
    Width = 579
    Height = 358
    TabOrder = 1
    object Label1: TLabel
      Left = 13
      Top = 42
      Width = 50
      Height = 13
      Caption = 'N'#176' Cuenta'
    end
    object Label2: TLabel
      Left = 13
      Top = 66
      Width = 69
      Height = 13
      Caption = 'N'#176' Documento'
    end
    object Label3: TLabel
      Left = 13
      Top = 92
      Width = 77
      Height = 13
      Caption = 'Tipo Documento'
    end
    object Label4: TLabel
      Left = 251
      Top = 92
      Width = 57
      Height = 13
      Caption = 'Forma Pago'
    end
    object Label5: TLabel
      Left = 299
      Top = 44
      Width = 69
      Height = 13
      Caption = 'Fecha Ingreso'
    end
    object Label6: TLabel
      Left = 212
      Top = 44
      Width = 61
      Height = 13
      Caption = 'Fecha Retiro'
    end
    object Label7: TLabel
      Left = 386
      Top = 44
      Width = 70
      Height = 13
      Caption = 'Fecha Entrega'
    end
    object Label8: TLabel
      Left = 13
      Top = 116
      Width = 73
      Height = 13
      Caption = 'Nombre Cliente'
    end
    object Label9: TLabel
      Left = 184
      Top = 6
      Width = 136
      Height = 21
      Caption = 'DETALLE VENTA'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -17
      Font.Name = 'Tahoma'
      Font.Style = [fsBold, fsUnderline]
      ParentFont = False
    end
    object txt_idmesa: TEdit
      Left = 93
      Top = 39
      Width = 73
      Height = 21
      Alignment = taRightJustify
      Color = clBtnFace
      Enabled = False
      TabOrder = 0
    end
    object txt_ndocto: TEdit
      Left = 93
      Top = 63
      Width = 73
      Height = 21
      Alignment = taRightJustify
      Color = clBtnFace
      Enabled = False
      TabOrder = 1
    end
    object txt_tipodocto: TEdit
      Left = 93
      Top = 89
      Width = 147
      Height = 21
      Color = clBtnFace
      Enabled = False
      TabOrder = 2
    end
    object Edit5: TEdit
      Left = 1544
      Top = 390
      Width = 93
      Height = 21
      Enabled = False
      TabOrder = 3
    end
    object DateIngreso: TDateTimePicker
      Left = 487
      Top = 63
      Width = 76
      Height = 21
      Date = 43623.000000000000000000
      Format = 'yyyy-MM-dd'
      Time = 0.649287673608341700
      Color = clBtnFace
      Enabled = False
      TabOrder = 4
      Visible = False
    end
    object DateEntrega: TDateTimePicker
      Left = 487
      Top = 91
      Width = 76
      Height = 21
      Date = 43623.000000000000000000
      Format = 'yyyy-MM-dd'
      Time = 0.649287673608341700
      Color = clBtnFace
      Enabled = False
      TabOrder = 5
      Visible = False
    end
    object DateRetiro: TDateTimePicker
      Left = 487
      Top = 36
      Width = 76
      Height = 21
      Date = 43623.000000000000000000
      Format = 'yyyy-MM-dd'
      Time = 0.649287673608341700
      Color = clBtnFace
      Enabled = False
      TabOrder = 6
      Visible = False
    end
    object txt_cliente: TEdit
      Left = 93
      Top = 113
      Width = 256
      Height = 21
      Color = clBtnFace
      Enabled = False
      TabOrder = 7
    end
    object GroupBox2: TGroupBox
      Left = 0
      Top = 134
      Width = 574
      Height = 221
      Caption = 'Detalle Venta'
      TabOrder = 8
      object Label12: TLabel
        Left = 463
        Top = 56
        Width = 5
        Height = 19
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label13: TLabel
        Left = 463
        Top = 37
        Width = 33
        Height = 13
        Caption = 'Estado'
      end
      object Label14: TLabel
        Left = 12
        Top = 22
        Width = 38
        Height = 13
        Caption = 'C'#243'digo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label15: TLabel
        Left = 64
        Top = 22
        Width = 51
        Height = 13
        Caption = 'Producto'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label16: TLabel
        Left = 248
        Top = 22
        Width = 50
        Height = 13
        Caption = 'Cantidad'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label17: TLabel
        Left = 308
        Top = 22
        Width = 35
        Height = 13
        Caption = 'Precio'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label18: TLabel
        Left = 368
        Top = 22
        Width = 29
        Height = 13
        Caption = 'Total'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object VentaPedido: TStringGrid
        Left = 3
        Top = 37
        Width = 454
        Height = 180
        DefaultRowHeight = 17
        FixedCols = 0
        RowCount = 1
        FixedRows = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = 'Tahoma'
        Font.Style = []
        Options = [goFixedVertLine, goVertLine]
        ParentFont = False
        TabOrder = 0
      end
      object Button1: TcxButton
        Left = 463
        Top = 136
        Width = 85
        Height = 29
        Caption = '&Liberar'
        TabOrder = 1
        OnClick = Button1Click
      end
      object Button2: TcxButton
        Left = 463
        Top = 101
        Width = 86
        Height = 29
        Caption = '&Cancelar'
        TabOrder = 2
        OnClick = Button2Click
      end
      object Button5: TcxButton
        Left = 463
        Top = 171
        Width = 85
        Height = 29
        Caption = '&Imprimir'
        TabOrder = 3
        OnClick = Button5Click
      end
    end
    object txt_tipopago: TEdit
      Left = 315
      Top = 89
      Width = 107
      Height = 21
      Color = clBtnFace
      Enabled = False
      TabOrder = 9
    end
    object FRetiro: TEdit
      Left = 210
      Top = 60
      Width = 64
      Height = 21
      Enabled = False
      TabOrder = 10
    end
    object FIngreso: TEdit
      Left = 299
      Top = 60
      Width = 64
      Height = 21
      Enabled = False
      TabOrder = 11
    end
    object FEntrega: TEdit
      Left = 386
      Top = 60
      Width = 64
      Height = 21
      Enabled = False
      TabOrder = 12
    end
  end
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 911
    Height = 367
    TabOrder = 0
    object GroupBox3: TGroupBox
      Left = 6
      Top = 2
      Width = 902
      Height = 118
      Caption = 'Buscar pedido'
      TabOrder = 1
      object Label10: TLabel
        Left = 159
        Top = 48
        Width = 30
        Height = 13
        Caption = 'Desde'
        Enabled = False
      end
      object Label11: TLabel
        Left = 325
        Top = 48
        Width = 28
        Height = 13
        Caption = 'Hasta'
        Enabled = False
      end
      object Button3: TcxButton
        Left = 223
        Top = 88
        Width = 75
        Height = 25
        Caption = '&Buscar'
        TabOrder = 0
        OnClick = Button3Click
      end
      object BCuenta: TEdit
        Left = 16
        Top = 91
        Width = 169
        Height = 21
        TabOrder = 1
        OnKeyPress = BCuentaKeyPress
      end
      object Chk_cuenta: TRadioButton
        Left = 16
        Top = 25
        Width = 82
        Height = 17
        Caption = 'N'#176' Cuenta'
        Checked = True
        TabOrder = 2
        TabStop = True
        OnClick = Chk_cuentaClick
      end
      object chk_cliente: TRadioButton
        Left = 16
        Top = 68
        Width = 90
        Height = 17
        Caption = 'Nombre Cliente'
        TabOrder = 3
        OnClick = chk_clienteClick
      end
      object chk_fecha: TRadioButton
        Left = 16
        Top = 48
        Width = 90
        Height = 17
        Caption = 'Fecha'
        TabOrder = 4
        OnClick = chk_fechaClick
      end
      object Button4: TcxButton
        Left = 345
        Top = 86
        Width = 75
        Height = 25
        Caption = '&Cerrar'
        TabOrder = 5
        OnClick = Button4Click
      end
      object Fdesde: TDateTimePicker
        Left = 211
        Top = 42
        Width = 87
        Height = 21
        Date = 43623.000000000000000000
        Time = 0.720529629630618700
        Enabled = False
        TabOrder = 6
      end
      object FHasta: TDateTimePicker
        Left = 368
        Top = 42
        Width = 87
        Height = 21
        Date = 43623.000000000000000000
        Time = 0.720529629630618700
        Enabled = False
        TabOrder = 7
      end
      object GroupBox4: TGroupBox
        Left = 473
        Top = 20
        Width = 312
        Height = 91
        Caption = 'Filtro estado'
        TabOrder = 8
        object chk_todos: TRadioButton
          Left = 23
          Top = 26
          Width = 113
          Height = 17
          Caption = '&Todos'
          Checked = True
          TabOrder = 0
          TabStop = True
          OnClick = chk_todosClick
        end
        object chk_pendientes: TRadioButton
          Left = 23
          Top = 55
          Width = 113
          Height = 17
          Caption = '&Pendientes'
          TabOrder = 1
          OnClick = chk_pendientesClick
        end
        object chk_entregados: TRadioButton
          Left = 142
          Top = 26
          Width = 113
          Height = 17
          Caption = '&Entregados'
          TabOrder = 2
          OnClick = chk_entregadosClick
        end
        object chk_anulados: TRadioButton
          Left = 142
          Top = 54
          Width = 113
          Height = 17
          Caption = '&Anulados'
          TabOrder = 3
          OnClick = chk_anuladosClick
        end
      end
    end
    object DBGrid1: TDBGrid
      Left = 3
      Top = 121
      Width = 905
      Height = 243
      DataSource = DataVentas
      Options = [dgTitles, dgTabs, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      OnDblClick = DBGrid1DblClick
      Columns = <
        item
          Alignment = taLeftJustify
          Expanded = False
          FieldName = 'id'
          Title.Caption = 'Pedido'
          Width = 44
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ncliente'
          Title.Caption = 'Cliente'
          Width = 146
          Visible = True
        end
        item
          Alignment = taLeftJustify
          Expanded = False
          FieldName = 'ncuenta'
          Title.Caption = 'N'#176' Cuenta'
          Visible = True
        end
        item
          Alignment = taLeftJustify
          Expanded = False
          FieldName = 'ndocto'
          Title.Caption = 'N'#176' Documento'
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'tdocto'
          Title.Caption = 'Tipo Docto'
          Width = 135
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'estado'
          Title.Caption = 'Estado'
          Width = 63
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'FIngreso'
          Title.Caption = 'Fecha Ingreso'
          Width = 81
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'FEntrega'
          Title.Caption = 'Fecha Entrega'
          Width = 83
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'FRetiro'
          Title.Caption = 'Fecha Retiro'
          Width = 75
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'nombre_caja'
          Title.Caption = 'Caja'
          Width = 112
          Visible = True
        end>
    end
  end
  object DataVentas: TDataSource
    DataSet = qSS_QVentas
    Left = 712
    Top = 152
  end
  object qSS_QVentas: TADOQuery
    Active = True
    Connection = ModuloBD.bd_sqlserver
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select vf.id_ventafutura as id,cli.nombre as ncliente,vf.id_mesa' +
        ' as ncuenta,vf.ndocto as ndocto,td.DOCUMENTO as tdocto,'
      
        '(CASE WHEN vf.estado=0 THEN '#39'Pendiente'#39' WHEN vf.estado=2 THEN '#39'A' +
        'nulada'#39'  ELSE '#39'Entregado'#39' END ) as estado,'
      
        '(CASE WHEN vf.fecha_ingreso is Null then '#39'-'#39' ELSE vf.fecha_ingre' +
        'so END) as FIngreso,'
      
        '(CASE WHEN vf.fecha_entrega is Null then '#39'-'#39' ELSE vf.fecha_entre' +
        'ga END) as FEntrega,'
      
        '(CASE WHEN vf.fecha_retiro is Null then '#39'-'#39' ELSE vf.fecha_retiro' +
        ' END) as FRetiro,vf.nombre_caja'
      'from venta_futura vf, clientes cli,tipo_pago tp,tipo_docto td'
      
        'where cli.id_cliente=vf.id_cliente and vf.id_tipopago=tp.id_tipo' +
        'pago and td.ID_TIPODOCTO=vf.tipo_docto;')
    Left = 776
    Top = 160
  end
end
