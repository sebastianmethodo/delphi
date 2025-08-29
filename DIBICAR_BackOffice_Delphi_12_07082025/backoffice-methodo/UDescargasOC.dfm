object FrmDescargasOC: TFrmDescargasOC
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Descargas OC'
  ClientHeight = 514
  ClientWidth = 837
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Verdana'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 14
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 837
    Height = 185
    Align = alTop
    TabOrder = 0
    ExplicitLeft = -1
    object Label1: TLabel
      Left = 7
      Top = 132
      Width = 63
      Height = 14
      Caption = 'Busqueda'
    end
    object btnlistararchivo: TButton
      Left = 7
      Top = 6
      Width = 131
      Height = 49
      Caption = 'Listar Archivos '
      TabOrder = 0
      OnClick = btnlistararchivoClick
    end
    object btnverarchivo: TButton
      Left = 144
      Top = 6
      Width = 131
      Height = 49
      Caption = 'Ver Archivo '
      TabOrder = 1
      OnClick = btnverarchivoClick
    end
    object Edit1: TEdit
      Left = 7
      Top = 151
      Width = 268
      Height = 22
      TabOrder = 2
      OnChange = Edit1Change
    end
    object tbusqueda: TRadioGroup
      Left = 7
      Top = 61
      Width = 131
      Height = 68
      Caption = 'Tipo Busqueda'
      Items.Strings = (
        'Fecha'
        'Archivo')
      TabOrder = 3
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 185
    Width = 837
    Height = 329
    Align = alClient
    DataSource = DataSource1
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Verdana'
    TitleFont.Style = []
    OnDblClick = DBGrid1DblClick
    Columns = <
      item
        Expanded = False
        FieldName = 'created'
        ReadOnly = True
        Title.Caption = 'FECHA'
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'archivo'
        ReadOnly = True
        Title.Caption = 'ARCHIVO'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'uri'
        ReadOnly = True
        Title.Caption = 'URI'
        Visible = False
      end>
  end
  object RESTClient: TRESTClient
    Accept = 'text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8'
    BaseURL = 'http://127.0.0.1:8080'
    Params = <>
    HandleRedirects = True
    Left = 633
    Top = 16
  end
  object RESTRequest: TRESTRequest
    Client = RESTClient
    Params = <>
    Resource = 'employees'
    Response = RESTResponse
    SynchronizedEvents = False
    Left = 689
    Top = 16
  end
  object RESTResponse: TRESTResponse
    Left = 753
    Top = 16
  end
  object MemFiles: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    AutoCommitUpdates = False
    Left = 336
    Top = 64
    object MemFilesarchivo: TStringField
      FieldName = 'archivo'
      Size = 200
    end
    object MemFilesuri: TStringField
      FieldName = 'uri'
      Size = 200
    end
    object MemFilescreated: TStringField
      FieldName = 'created'
      Size = 40
    end
  end
  object DataSource1: TDataSource
    DataSet = MemFiles
    Left = 376
    Top = 72
  end
end
