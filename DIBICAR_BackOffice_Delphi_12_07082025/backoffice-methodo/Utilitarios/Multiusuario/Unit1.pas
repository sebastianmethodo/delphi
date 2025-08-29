unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, StdCtrls, DBTables;

type
  TForm1 = class(TForm)
    Table1: TTable;
    Button1: TButton;
    Table1Id_Mesa: TIntegerField;
    Table1Creador: TIntegerField;
    Table1Abierta: TTimeField;
    Table1Cerrada: TTimeField;
    Table1Numero: TIntegerField;
    Table1Invitados: TIntegerField;
    Table1Consumo: TIntegerField;
    Table1Descuento: TFloatField;
    Table1Propina: TIntegerField;
    Table1Tipo_Docto: TStringField;
    Table1NDoc: TStringField;
    Table1estado: TStringField;
    Table1id_cliente: TIntegerField;
    Table1id_Tipoventa: TIntegerField;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.DFM}

procedure TForm1.Button1Click(Sender: TObject);
begin
table1.edit;
table1id_mesa=234234;
table1.Post;

end;

end.
