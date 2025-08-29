 unit DBDTPick;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, dbCtrls, db;

type
  TDBDateTimePicker = class(TDateTimePicker)
  private
    { Private declarations }
    FDataLink: TFieldDataLink;
    procedure ActiveChange(Sender: TObject);
    procedure DataChange(Sender: TObject);
    procedure UpdateData(Sender: TObject);
    function GetField: TField;
    function GetDataField: string;
    function GetReadOnly: Boolean;
    function GetDataSource: TDataSource;
    procedure SetDataField(const Value: string);
    procedure SetDataSource(Value: TDataSource);
    procedure SetReadOnly(Value: Boolean);

{$IFDEF VER100} {Borland Delphi 3.0 }
    procedure CNNotify(var message: TWMNotify); message CN_NOTIFY;
{$ENDIF}
  protected
    { Protected declarations }
{$IFDEF VER100} {Borland Delphi 3.0 }
    procedure Change; dynamic;
{$ELSE}
    procedure Change; override;
{$ENDIF}

    procedure DoExit; override;
    procedure KeyPress(var Key: Char); override;
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Field: TField read GetField;
    property OnChange;
  published
    { Published declarations }
    property DataSource: TDataSource read GetDataSource write SetDataSource;
    property ReadOnly: Boolean read GetReadOnly write SetReadOnly;
    property DataField: string read GetDataField write SetDataField;
  end;

procedure Register;

implementation

uses
  CommCtrl;

procedure Register;
begin
  RegisterComponents('ArdaSoft', [TDBDateTimePicker]);
end;

constructor TDBDateTimePicker.Create(AOwner: TComponent);
begin
  inherited;
  FDataLink := TFieldDataLink.Create;
  with FDataLink do
  begin
    Control := Self;
    OnActiveChange := ActiveChange;
    OnDataChange := DataChange;
    OnUpdateData := UpdateData;
  end;
end;

destructor TDBDateTimePicker.Destroy;
begin
  FDataLink.Free;
  FDataLink := nil;
  inherited Destroy;
end;

{$IFDEF VER100} {Borland Delphi 3.0 }

procedure TDBDateTimePicker.CNNotify(var Message: TWMNotify);
begin
  if Message.NMHdr^.code = DTN_DATETIMECHANGE then Change;
  inherited;
end;
{$ENDIF}

procedure TDBDateTimePicker.Change;
begin
{$IFNDEF VER100} {Borland Delphi 3.0 }
  inherited;
{$ENDIF}
  with FDataLink do
  begin
    Edit;
    Modified;
  end;
end;

procedure TDBDateTimePicker.SetDataSource(Value: TDataSource);
begin
  FDataLink.DataSource := Value;
end;

function TDBDateTimePicker.GetDataField: string;
begin
  Result := FDataLink.FieldName;
end;

procedure TDBDateTimePicker.SetDataField(const Value: string);
begin
  FDataLink.FieldName := Value;
end;

function TDBDateTimePicker.GetReadOnly: Boolean;
begin
  Result := FDataLink.ReadOnly;
end;

procedure TDBDateTimePicker.SetReadOnly(Value: Boolean);
begin
  FDataLink.ReadOnly := Value;
end;

function TDBDateTimePicker.GetField: TField;
begin
  Result := FDataLink.Field;
end;

function TDBDateTimePicker.GetDataSource;
begin
  Result := FDataLink.DataSource;
end;

procedure TDBDateTimePicker.DoExit;
begin
  FDataLink.UpdateRecord;
  inherited;
end;

procedure TDBDateTimePicker.DataChange;
begin
  with FDataLink, Field do
    if Field <> nil then begin
      Self.Date := Int(AsDateTime);
      Self.Time := Frac(AsDateTime);
    end
    else begin
      Self.Date := SysUtils.Date;
      Self.Time := SysUtils.Time;
    end;
end;

procedure TDBDateTimePicker.ActiveChange;
begin
  if FDataLink.Active then begin
    if FDataLink.Field <> nil then
    begin
      if FDataLink.Field.DataType = ftTime then
        Kind := dtkTime
      else if FDataLink.Field.DataType = ftDate then
        Kind := dtkDate;
    end;
  end
  else begin
    Self.Date := SysUtils.Date;
    Self.Time := SysUtils.Time;
  end;
end;

procedure TDBDateTimePicker.UpdateData;
begin
  FDataLink.Field.AsDateTime := Int(Self.Date) + Frac(Self.Time);
end;

procedure TDBDateTimePicker.KeyPress(var Key: Char);
begin
  inherited KeyPress(Key);
  case Key of
    #27:
      begin
        FDataLink.Reset;
        Key := #0;
      end;
  end;
end;

end.

