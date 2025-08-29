unit CrBatMov;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB,
  DBTables;

type
  TAggregateFunction = (afNone, afAvg, afCount, afMin, afMax, afStDev, afStDefP, afSum,
    afVar, afVarP);
  TCrossBatchMove = class(TComponent)
  private
    FSelectedFields,
      FTransformField,
      FPivotFieldKey,
   //FPivotFieldName,
    FPivotField: string;
    FSource, FDestination, FPivotDataset: TDataset;
    FAggregateFunction: TAggregateFunction;
    procedure ResetDestination;
  { Private declarations }
  protected
  { Protected declarations }
  public
  { Public declarations }
  published
  { Published declarations }
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Execute;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;

    property TransformField: string read FTransformField write FTransformField;
    property SelectedFields: string read FSelectedFields write FSelectedFields;
    property PivotField: string read FPivotField write FPivotField;
    property PivotFieldKey: string read FPivotField write FPivotField;
  //property PivotFieldName: string read FPivotFieldName write FPivotFieldName;
    property AggregateFunction: TAggregateFunction read FAggregateFunction
      write FAggregateFunction default afNone;
    property Source: TDataset read FSource write FSource;
    property Destination: TDataset read FSource write FDestination;
    property PivotDataset: TDataset read FPivotDataset write FPivotDataset;
  end;

procedure Register;

implementation
{uses
  RxMemDS;}

procedure Register;
begin
  RegisterComponents('ArdaSoft', [TCrossBatchMove]);
end;

{ TCrossBatchMove }

constructor TCrossBatchMove.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FAggregateFunction := afSum;
end;

destructor TCrossBatchMove.Destroy;
begin
  FSource := nil;
  FDestination := nil;
  FPivotDataset := nil;
  inherited Destroy;
end;

procedure TCrossBatchMove.ResetDestination;
begin
  if FDestination is TTable then
    (FDestination as TTable).CreateTable;
end;

procedure TCrossBatchMove.Execute;
var
  Pos: Integer;
  n, i: Integer;
  VFieldDef: TFieldDef;
  PivotDatasetActive: Boolean;
  PivotFieldDataType: TFieldType;
  PivotFieldSize: Word;
  SourceActive,
    eq: Boolean;
  SourceFields: array of TField;
begin
  SourceActive := FSource.Active;
  try
    FDestination.FieldDefs.Clear;
    n := 0;
  // SelectedFields:
    Pos := 1;
    while Pos <= Length(SelectedFields) do
    begin
      FDestination.FieldDefs.AddFieldDef.Assign(FSource.FieldDefs.Find(ExtractFieldName(SelectedFields, Pos)));
      Inc(n);
    end;
    SetLength(SourceFields, n);
    for i := 0 to n - 1 do
    begin
      SourceFields[i] := FSource.FieldByName(FDestination.FieldDefs[i].Name);
    end;
  // PivotField:
    PivotDatasetActive := FPivotDataset.Active;
    try
      FPivotDataset.Active := True;
      PivotFieldSize := 0;
      case AggregateFunction of
        afCount:
          PivotFieldDataType := ftInteger;
        afAvg, afStDev, afStDefP, afVar, afVarP:
          PivotFieldDataType := ftFloat;
      else
   //afNone, afMin, afMax, afSum
        PivotFieldDataType := FSource.FieldDefs.Find(FPivotField).DataType;
        PivotFieldSize := FSource.FieldDefs.Find(FPivotField).Size;
      end;
      with FPivotDataset do
      begin
        First;
        while not Eof do
        begin
          VFieldDef := FDestination.FieldDefs.AddFieldDef;
          VFieldDef.Name := FieldByName(FPivotFieldKey).AsString;
          VFieldDef.DataType := PivotFieldDataType;
          VFieldDef.Size := PivotFieldSize;
          VFieldDef.Required := False;
          Next;
        end;
        First;
      end;
    finally
      FPivotDataset.Active := PivotDatasetActive;
    end;
  // Hasta aquí, recién hemos creado la estructura.
    ResetDestination;
    FDestination.Open;
    FSource.First;
    while not FSource.Eof do
    begin
      FDestination.Append;
      for i := 0 to n - 1 do
        FDestination.Fields[i].Value := SourceFields[i].Value;
      eq := True;
      while True do
      begin
        FDestination.FieldByName(FSource.FieldByName(FPivotField).AsString).Value :=
          FSource.FieldByName(FTransformField).Value;
        FSource.Next;
        if FSource.Eof then
          Break;
        i := n;
        while (i < FDestination.Fields.Count) and eq do
        begin
          eq := eq and (FDestination.Fields[i].Value = SourceFields[i].Value);
          if not eq then Break;
          Inc(i);
        end;
      end;
    end;
  finally
    FSource.Active := SourceActive;
  end;
end;

procedure TCrossBatchMove.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  if Operation = opRemove then
  begin
    if AComponent = FSource then
      FSource := nil
    else if AComponent = FDestination then
      FDestination := nil
    else if AComponent = FPivotDataset then
      FPivotDataset := nil
  end;
end;

end.

