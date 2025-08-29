unit StNumber;
{
  StrNumber component
  Use this component to write any number in words.
  At this moment, only has been programmed for spanish numbers.

  How to use:
  Set the property Value and look at the property Text.


  componente StrNumber
  Use este componente para escribir un número en palabras.

  Modo de uso:
  Cambie la propiedad Value y mire la propiedad Text...

}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  stdctrls;

type
  TStrNumberCharCase = (scNormal, scLowerCase, scUpperCase);
  TStrNumberGender = (sgMale, sgFemale);
  TStrNumber = class(TComponent)
  private
    { Private declarations }
    FValue: Extended;
    FCharCase: TStrNumberCharCase;
    FStrNumber, FEndString: string;
    FStrNumberGender: TStrNumberGender;
    FNeedUpdate: Boolean;
    function Num(a: integer; aux: boolean): string;
    function Num1(a: integer): string;
    function Num10(a: integer): string;
    function UnDeCe(a: integer): string;
    function Miles(a: Extended): string;
    function Millones(a: Extended): string;
    function Milmillones(a: Extended): string;
    function CantToStr(a: Extended): string;
    function GetText: string;
    function GetStrNumber: string;
    procedure SetValue(Value: Extended);
    procedure SetEndString(NewString: string);
    procedure SetStrNumber(Value: string);
    procedure SetCharCase(Value: TStrNumberCharCase);
    procedure SetStrNumberGender(Value: TStrNumberGender);
    procedure SetText(Value: string);
    procedure DoUpdate;
    property StrNumber: string read GetStrNumber write SetStrNumber;
  protected
    { Protected declarations }
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); override;
    procedure Update;
  published
    { Published declarations }
    property Value: Extended read FValue write SetValue;
    property EndString: string read FEndString write SetEndString;
    property CharCase: TStrNumberCharCase read FCharCase write SetCharCase;
    property Gender: TStrNumberGender read FStrNumberGender write SetStrNumberGender default sgMale;
    property Text: string read GetText write SetText stored False;
  end;

implementation

uses Consts;

function TStrNumber.Num(a: integer; aux: boolean): string;
const
  NumStr: array[0..9] of string = (
    '', 'Uno ', 'Dos ', 'Tres ', 'Cuatro ', 'Cinco ', 'Seis ', 'Siete ', 'Ocho ',
    'Nueve '
    );
begin
  if aux and (a = 1) then Result := 'Un '
  else ;
  Result := NumStr[a];
end;

function TStrNumber.Num1(a: integer): string;
var
  aux: string;
  temp: boolean;
const
  NumStr: array[11..15] of string = (
    'Once ', 'Doce ', 'Trece ', 'Catorce ', 'Quince ');
  NumStr1: array[0..9] of string = (
    '', 'Diez ', 'Veinte ', 'Treinta ', 'Cuarenta ', 'Cincuenta ', 'Sesenta ',
    'Setenta ', 'Ochenta ', 'Noventa ');
begin
  Str(a, aux);
  if (length(aux) = 1) then
  begin
    if (a <> 1) then
    begin
      Result := Num(a, True); {cambie}
      exit;
    end
    else
    begin
      Result := 'Un ';
      exit;
    end;
  end
  else temp := ((a mod 10) = 1);
  if (11 <= a) and (a <= 15) then
  begin
    Result := NumStr[a];
    exit;
  end;
  if (a > 15) and (a < 20) then
  begin
    Result := 'Dieci' + LowerCase(Num((a mod 10), temp));
    exit;
  end;
  Result := NumStr1[a div 10];
  if ((a mod 10) <> 0) and (a > 20) and (a < 100) then
    Result := Result + 'y ' + Num((a mod 10), temp);
end;

function TStrNumber.Num10(a: integer): string;
const
  Ends: array[TStrNumberGender] of string =
    ('tos ', 'tas ');
var
  Cuant: string;
begin
  Cuant := 'Cien' + Ends[FStrNumberGender];
  if (a = 100) then Num10 := 'Cien ';
  if (a > 100) and (a < 200) then
    Num10 := 'Ciento ' + Num1(a mod 100);
  if (a >= 200) and (a < 500) then
    Num10 := Num(a div 100, false) + Cuant + Num1(a mod 100);
  if (a >= 800) and (a < 900) then
    Num10 := Num(a div 100, false) + Cuant + Num1(a mod 100);
  if (a >= 600) and (a < 700) then
    Num10 := Num(a div 100, false) + Cuant + Num1(a mod 100);
  if (a >= 500) and (a < 600) then
    Num10 := 'Quinien' + Ends[FStrNumberGender] + Num1(a mod 100);
  if (a >= 700) and (a < 800) then
    Num10 := 'Setecien' + Ends[FStrNumberGender] + Num1(a mod 100);
  if (a >= 900) and (a < 1000) then
    Num10 := 'Novecien' + Ends[FStrNumberGender] + Num1(a mod 100);
end;

function TStrNumber.UnDeCe(a: integer): string;
var
  tam: integer;
  s: string;
begin
  Str(a, s);
  tam := Length(s);
  if (tam = 1) then UnDeCe := Num(a, False);
  if (tam = 2) then UnDeCe := Num1(a);
  if (tam = 1) then UnDeCe := Num(a, false);
  if (tam = 3) then UnDeCe := Num10(a);
end;

function TStrNumber.Miles(a: Extended): string;
var
  tam, num1, num2, i, j: longint;
  snum, snum1, snum2: string;
begin
  Str(a: 0: 0, snum);
  tam := length(snum);
  if (tam >= 1) and (tam <= 2) then
  begin
    num1 := Round(a);
    num2 := 0;
  end
  else
  begin
    snum1 := snum[tam - 2] + snum[tam - 1] + snum[tam];
    Val(snum1, num1, j);
    snum2 := '';
    for i := 1 to tam - 3 do snum2 := snum2 + snum[i];
    Val(snum2, num2, j);
  end;
  if (num2 = 1) then Miles := 'Mil ' + UnDeCe(num1)
  else
    if (num2 = 0) then Miles := UnDeCe(num1)
    else Miles := UnDeCe(num2) + 'Mil ' + UnDeCe(num1);
end;

function TStrNumber.Millones(a: Extended): string;
var
  tam, num1, i, j, num2, num3, num4: longint;
  snum, snum1, snum2, snum3, snum4: string;
begin
  Str(a: 0: 0, snum);
  tam := length(snum);
  snum1 := snum[tam - 2] + snum[tam - 1] + snum[tam];
  Val(snum1, num1, j);
  snum2 := snum[tam - 5] + snum[tam - 4] + snum[tam - 3];
  Val(snum2, num2, j);
  snum4 := snum[tam - 5] + snum[tam - 4] + snum[tam - 3] + snum[tam - 2] + snum[tam - 1] + snum[tam];
  Val(snum4, num4, j);
  snum3 := '';
  for i := 1 to tam - 6 do snum3 := snum3 + snum[i];
  Val(snum3, num3, j);
  if (num3 = 1) then
  begin
    if (num2 = 0) then Millones := 'Un millon ' + UnDeCe(num1)
    else Millones := 'Un millon ' + Miles(num4);
  end
  else
  begin
    if (num2 = 0) then Millones := UnDeCe(num3) + 'Millones ' + UnDeCe(num1)
    else Millones := UnDeCe(num3) + 'Millones ' + Miles(num4);
  end;
end;

function TStrNumber.Milmillones(a: Extended): string;
var
  tam, i, j, num3, num2: longint;
  snum, snum2, snum3: string;
begin
  Str(a: 0: 0, snum);
  tam := length(snum);
  snum2 := snum[tam - 5] + snum[tam - 4] + snum[tam - 3] + snum[tam - 2] + snum[tam - 1] + snum[tam];
  Val(snum2, num2, j);
  snum3 := '';
  for i := 1 to tam - 6 do snum3 := snum3 + snum[i];
  Val(snum3, num3, j);
  if (length(snum2) >= 1) and (length(snum2) <= 3) then
    Milmillones := Miles(num3) + 'Millones ' + UnDeCe(num2);
  if (length(snum2) >= 4) and (length(snum2) < 7) then
    Milmillones := Miles(num3) + 'Millones ' + Miles(num2);
end;

function TStrNumber.CantToStr(a: Extended): string;
var
  tam, auxUDC, i: integer;
  stam: string;
begin
  Str(a: 0: 0, stam);
  tam := length(stam);
  if (tam >= 1) and (tam < 4) then
  begin
    Val(stam, auxUDC, i);
    CantToStr := UnDeCe(auxUDC);
  end;
  if (tam >= 4) and (tam < 7) then CantToStr := Miles(a);
  if (tam >= 7) and (tam < 10) then CantToStr := Millones(a);
  if (tam >= 10) and (tam < 13) then CantToStr := Milmillones(a);
  //Result := Result;
end;

procedure TStrNumber.Update;
begin
  FNeedUpdate := True;
end;

procedure TStrNumber.DoUpdate;
begin
  if FCharCase = scNormal then
    FStrNumber := CantToStr(FValue)
  else if FCharCase = scLowerCase then
    FStrNumber := LowerCase(CantToStr(FValue))
  else FStrNumber := UpperCase(CantToStr(FValue));
  FNeedUpdate := False;
end;

constructor TStrNumber.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FValue := 0;
  FEndString := 'oo/oo';
  FStrNumberGender := sgMale;
  Update;
end;

procedure TStrNumber.SetText(Value: string);
begin
  //raise Exception.Create(SReadOnlyProperty);
end;

function TStrNumber.GetStrNumber: string;
begin
  if FNeedUpdate then DoUpdate;
  Result := FStrNumber;
end;

procedure TStrNumber.SetStrNumber(Value: string);
begin
  //raise Exception.Create(SReadOnlyProperty);
end;

function TStrNumber.GetText: string;
begin
  Result := StrNumber + FEndString;
end;

procedure TStrNumber.SetCharCase(Value: TStrNumberCharCase);
begin
  if FCharCase <> Value then
  begin
    FCharCase := Value;
    Update;
  end;
end;

procedure TStrNumber.SetStrNumberGender(Value: TStrNumberGender);
begin
  if FStrNumberGender <> Value then
  begin
    FStrNumberGender := Value;
    Update;
  end;
end;

procedure TStrNumber.SetValue(Value: Extended);
begin
  if FValue <> Value then
  begin
    if Value < 0 then raise Exception.Create('Valor no permitido')
    else
    begin
      FValue := Value;
      Update;
    end;
  end;
end;

procedure TStrNumber.SetEndString(NewString: string);
begin
  if FEndString <> NewString then
  begin
    FEndString := NewString;
    Update;
  end;
end;

end.

