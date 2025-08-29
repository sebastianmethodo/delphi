unit Unit3;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Barcode;

type
  TForm3 = class(TForm)
    AsBarcode1: TAsBarcode;
    Image1: TImage;
    Button1: TButton;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form3: TForm3;

implementation

{$R *.dfm}


function CalculaDigito(cadena:string):integer;

var

  Arreglo:array[0..11] of integer;

  i,Suma,ParteEntera,Aproximado:integer;

  Numero,IdxCadena:integer;

begin

  Arreglo[0]:=1;

  Arreglo[1]:=3;

  Arreglo[2]:=1;

  Arreglo[3]:=3;

  Arreglo[4]:=1;

  Arreglo[5]:=3;

  Arreglo[6]:=1;

  Arreglo[7]:=3;

  Arreglo[8]:=1;

  Arreglo[9]:=3;

  Arreglo[10]:=1;

  Arreglo[11]:=3;



  Suma:=0;

  IdxCadena:=1;

  for i:=0 to 11 do begin

     Numero:=StrToInt(Copy(cadena,IdxCadena,1));

     Suma:=Suma + (Arreglo[i]*Numero);

     IdxCadena:=IdxCadena+1;

  end;



  ParteEntera:=Trunc(Suma / 10);

  Aproximado:=(ParteEntera * 10) + 10;

  CalculaDigito:=Aproximado - Suma;

end;



procedure TForm3.Button1Click(Sender: TObject);
begin
    //Generar codigo de barra

   if USA_CODIGO_BARRA_COMANDAS then  begin

       InsertCodBarra:=False;

       while NOT(InsertCodBarra) do begin

           Randomize();

           CodigoBarra:='84'+IntToStr(Random(9999999999))+'0000000000';

           CodigoBarra:=Copy(CodigoBarra,1,12);

           Digito:=CalculaDigito(CodigoBarra);

           if Digito >= 10 then

               InsertCodBarra:=False

           else begin

                 CodigoBarra:=CodigoBarra+IntToStr(Digito);

                 s:='select id_codigobarra from codigo_barra where codigo_barra="'+CodigoBarra+'"';

                 Pquery(Modulobd.qvacia3,s,'o','');

                 if Modulobd.qvacia3.FieldByName('id_codigobarra').AsString = '' then begin

                       InsertCodBarra:=True;

                       s:='INSERT INTO codigo_barra (id_mesa,codigo_barra) VALUES ('

                              +IntToStr(MesaActiva.id)+','

                              +'"'+CodigoBarra+'")';

                       Pquery(Modulobd.qvacia3,s,'e','');



                       s:='select last_insert_id() as ultimo';

                       Pquery(ModuloBD.Query1,s,'o','');

                       UltimoIdCodBarra:=ModuloBD.Query1.FieldByName('ultimo').AsInteger;

                 end;

           end;

       end;

   end;

   //--------------------------------






end;

end.
