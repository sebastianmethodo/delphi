unit UDescargasOC;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, EncdDecd, Vcl.Dialogs, IPPeerClient, REST.Client,
  json, REST.Types, shellapi, strutils,
  Data.Bind.Components, Data.Bind.ObjectScope, Vcl.StdCtrls, Vcl.ExtCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.Grids, Vcl.DBGrids;

type
  TFrmDescargasOC = class(TForm)
    RESTClient: TRESTClient;
    RESTRequest: TRESTRequest;
    RESTResponse: TRESTResponse;
    Panel1: TPanel;
    btnlistararchivo: TButton;
    btnverarchivo: TButton;
    MemFiles: TFDMemTable;
    MemFilesarchivo: TStringField;
    MemFilesuri: TStringField;
    DBGrid1: TDBGrid;
    DataSource1: TDataSource;
    Edit1: TEdit;
    Label1: TLabel;
    MemFilescreated: TStringField;
    tbusqueda: TRadioGroup;
    procedure btnlistararchivoClick(Sender: TObject);
    procedure btnverarchivoClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    fJSONArray: TJSONArray;
  public
    { Public declarations }
  end;

var
  FrmDescargasOC: TFrmDescargasOC;

implementation

{$R *.dfm}

uses DmBD;

function EncodeFile(const FileName: string): AnsiString;
var
  stream: TMemoryStream;
begin
  stream := TMemoryStream.Create;
  try
    stream.LoadFromFile(FileName);
    result := EncodeBase64(stream.Memory, stream.Size);
  finally
    stream.Free;
  end;
end;

procedure DecodeFile(const base64: AnsiString; const FileName: string);
var
  stream: TBytesStream;
begin
  stream := TBytesStream.Create(DecodeBase64(base64));
  try
    stream.SaveToFile(FileName);
  finally
    stream.Free;
  end;
end;

function GetTempDir: string;
var
  Buffer: Array [0 .. Max_path] of char;
begin
  FillChar(Buffer, Max_path + 1, 0);
  GetTempPath(Max_path, Buffer);
  result := String(Buffer);
  if result[Length(result)] <> '\' then
    result := result + '\';
end;

procedure TFrmDescargasOC.btnlistararchivoClick(Sender: TObject);
var
  i: integer;
  O: TJSONObject;
  s, xfilename: string;
begin
  RESTRequest.ResetToDefaults;
  RESTResponse.ResetToDefaults;
  RESTClient.ResetToDefaults;

  s := 'select URL_UPLOAD_FILE from conf_sistema';
  moduloBd.qSS_Query1.close;
  moduloBd.qSS_Query1.sql.Clear;
  moduloBd.qSS_Query1.sql.Add(s);
  moduloBd.qSS_Query1.open;

  RESTClient.BaseURL := moduloBd.qSS_Query1.fieldbyname
    ('URL_UPLOAD_FILE').AsString;

  RESTRequest.Resource := 'listAllFiles';
  RESTRequest.Method := TRESTRequestMethod.rmGet;
  RESTRequest.Response := RESTResponse;

  RESTRequest.Execute;
  MemFiles.close;
  MemFiles.open;
  MemFiles.EmptyDataSet;

  fJSONArray := TJSONObject.ParseJSONValue(RESTResponse.Content) as TJSONArray;
  try
    if fJSONArray.Count > 0 then
    begin
      for i := 0 to fJSONArray.Count - 1 do
      begin
        O := fJSONArray.Items[i] as TJSONObject;
        MemFiles.Append;
        MemFilescreated.AsString := O.GetValue('created').Value;
        MemFilesarchivo.AsString := O.GetValue('name').Value;
        MemFilesuri.AsString := O.GetValue('file').Value;
        MemFiles.Post;

      end;
    end;
  finally
    fJSONArray.DisposeOf;
  end;

end;

procedure TFrmDescargasOC.btnverarchivoClick(Sender: TObject);
var
  FileStream: TFileStream;
  Info: TShellExecuteInfo;
  i: integer;
  O: TJSONObject;
  xfilename: string;
  s, FileName, xxelarchivo: string;
  stream: TBytesStream;
begin
  if MemFiles.RecordCount = 0 then
  begin
    showmessage('Debe presionar el boton "Listar Archivos" para continuar.!');
    exit;
  end;

  { if ListBox1.ItemIndex = -1 then
    begin
    showmessage('Debe seleccionar un archivo para continuar.!');
    exit;
    end; }

  RESTRequest.ResetToDefaults;
  RESTResponse.ResetToDefaults;
  RESTClient.ResetToDefaults;
  xfilename := AnsiReplaceStr(MemFilesuri.AsString, '/', '\');
  xfilename := ExtractFileName(xfilename);

  s := 'select URL_UPLOAD_FILE from conf_sistema';
  moduloBd.qSS_Query1.close;
  moduloBd.qSS_Query1.sql.Clear;
  moduloBd.qSS_Query1.sql.Add(s);
  moduloBd.qSS_Query1.open;

  RESTClient.BaseURL := moduloBd.qSS_Query1.fieldbyname('URL_UPLOAD_FILE')
    .AsString + '/download/' + xfilename;

  // RESTClient.BaseURL :=
  // 'http://localhost:8081/methodo-producer-files-1.0.4/b64/download/' +
  // xfilename;

  RESTRequest.Resource := '';
  RESTRequest.Method := TRESTRequestMethod.rmGet;
  RESTRequest.Response := RESTResponse;

  RESTRequest.Execute;

  FileName := GetTempDir + xfilename;
  stream := TBytesStream.Create(DecodeBase64(RESTResponse.Content));
  try
    stream.SaveToFile(FileName);
    FillChar(Info, SizeOf(Info), #0);
    Info.cbSize := SizeOf(Info);
    Info.fMask := SEE_MASK_DEFAULT;
    Info.lpFile := PWideChar(trim(FileName));
    Info.nShow := SW_NORMAL;
    Win32Check(ShellExecuteEx(@Info));

    // ShowMessage('se obtuvo el archivo :' + FileName);
  finally
    stream.Free;
    xfilename := '';

  end;
end;

procedure TFrmDescargasOC.DBGrid1DblClick(Sender: TObject);
begin
  btnlistararchivo.OnClick(self);
end;

procedure TFrmDescargasOC.Edit1Change(Sender: TObject);
begin
  case tbusqueda.ItemIndex of
    0:
      begin
        if Edit1.Text = '' then
        begin

          MemFiles.Filter := '';
          MemFiles.Filtered := false;

        end
        else
        begin
          MemFiles.Filter := 'created like ' +
            QuotedStr('%' + trim(Edit1.Text) + '%');
          MemFiles.Filtered := true;

        end;
      end;
    1:
      begin
        if Edit1.Text = '' then
        begin

          MemFiles.Filter := '';
          MemFiles.Filtered := false;

        end
        else
        begin
          MemFiles.Filter := 'archivo like ' +
            QuotedStr('%' + trim(Edit1.Text) + '%');
          MemFiles.Filtered := true;

        end;
      end;
  end;

end;

procedure TFrmDescargasOC.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  release;
end;

procedure TFrmDescargasOC.FormShow(Sender: TObject);
begin
  tbusqueda.ItemIndex := 1;

end;

end.
