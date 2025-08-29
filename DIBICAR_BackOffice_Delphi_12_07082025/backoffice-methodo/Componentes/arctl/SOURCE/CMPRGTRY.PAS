unit CmpRgtry;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  stdctrls, Registry, Consts;

type
  TDataType = (dtBoolean, dtDateTime, dtInteger, dtFloat, dtString);
  TComponentRegistry = class(TComponent)
  private
    { Private declarations }
    FRegistry: TRegistry;
    FKey: string;
    FCanCreateKey,
      FCanCreateValue: Boolean;
    FDefaultValue: Variant;
    FDataType: TDataType;
    procedure SetValue(const Name: string; Value: Variant);
    function GetValue(const Name: string): Variant;
    procedure SetRootKey(AHKey: HKey);
    function GetRootKey: HKey;
    procedure InternalSetValue(const Name: string; Value: Variant);
  protected
    { Protected declarations }
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property DefaultValue: Variant read FDefaultValue write FDefaultValue;
    property Value[const Name: string]: Variant read GetValue write SetValue;
    default;
  published
    { Published declarations }
    property Key: string read FKey write FKey;
    property CanCreateKey: Boolean read FCanCreateKey write FCanCreateKey;
    property CanCreateValue: Boolean read FCanCreateValue write FCanCreateValue;
    property RootKey: HKey read GetRootKey write SetRootKey
      default HKEY_CURRENT_USER;
    property DataType: TDataType read FDataType write FDataType;
  end;

implementation

constructor TComponentRegistry.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FRegistry := TRegistry.Create;
  FCanCreateKey := True;
  FCanCreateValue := True;
  FDataType := dtString;
end;

destructor TComponentRegistry.Destroy;
begin
  FRegistry.Free;
  inherited;
end;

procedure TComponentRegistry.InternalSetValue(const Name: string; Value: Variant);
begin
  with FRegistry do
  begin
    case FDataType of
      dtFloat: WriteFloat(Name, Value);
      dtInteger: WriteInteger(Name, Value);
      dtString: WriteString(Name, Value);
      dtBoolean: WriteBool(Name, Value);
      dtDateTime: WriteDateTime(Name, Value);
    else
      //raise Exception.Create(SInvalidPropertyValue);
    end;
  end;
end;

procedure TComponentRegistry.SetValue(const Name: string; Value: Variant);
begin
  with FRegistry do
  begin
    OpenKey(Key, CanCreateKey);
    try
      InternalSetValue(Name, Value);
    finally
      CloseKey;
    end;
  end;
end;

function TComponentRegistry.GetValue(const Name: string): Variant;
begin
  with FRegistry do
  begin
    OpenKey(Key, CanCreateKey);
    try
      if not ValueExists(Name) and CanCreateValue then
      begin
        InternalSetValue(Name, DefaultValue);
        Result := DefaultValue;
      end
      else
      begin
        case FDataType of
          dtString: Result := ReadString(Name);
          dtInteger: Result := ReadInteger(Name);
          dtBoolean: Result := ReadBool(Name);
          dtFloat: Result := ReadFloat(Name);
          dtDateTime: Result := ReadDateTime(Name);
        //else
          //raise Exception.Create(SInvalidPropertyValue);
        end;
      end;
    finally
      CloseKey;
    end;
  end;
end;

procedure TComponentRegistry.SetRootKey(AHKey: HKey);
begin
  FRegistry.RootKey := AHKey;
end;

function TComponentRegistry.GetRootKey: HKey;
begin
  Result := FRegistry.RootKey;
end;

end.

