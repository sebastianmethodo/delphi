unit UFrmMConvenio;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, StdCtrls, Grids, DBGrids, Menus, Buttons, ExtCtrls;

type
  TFrmMConvenio = class(TForm)
    Panel1: TPanel;
    Editar: TBitBtn;
    Nuevo: TBitBtn;
    BtnSalir: TBitBtn;
    MainMenu1: TMainMenu;
    Menu1: TMenuItem;
    Nuevo1: TMenuItem;
    Editar1: TMenuItem;
    Borrar1: TMenuItem;
    Ayuda1: TMenuItem;
    N1: TMenuItem;
    Salir1: TMenuItem;
    Sgrid: TDBGrid;
    QConvenio: TQuery;
    DataSource1: TDataSource;
    QWork: TQuery;
    GroupBox1: TGroupBox;
    EPatron: TEdit;
    GroupBox2: TGroupBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    QConvenio2: TQuery;
    NuevoE: TBitBtn;
    QConvenio3: TQuery;
    TClientes: TTable;
    TConvenios: TTable;
    QWork1: TQuery;
    TCredito: TTable;
    procedure BtnSalirClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure NuevoClick(Sender: TObject);
    procedure EditarClick(Sender: TObject);
    procedure Ayuda1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure EPatronExit(Sender: TObject);
    procedure EPatronKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure EPatronChange(Sender: TObject);
    procedure NuevoEClick(Sender: TObject);
    //procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    SwP:String;
    Codigo:String;
  end;

Const
  EditaPersonas='Edición de Convenios de Personas';
  EditaEmpresas='Edición de Convenios de Empresas';
  IngresaPersonas='Ingreso de Convenios de Personas';
  IngresaEmpresas='Ingreso de Convenios de Empresas';

var
  FrmMConvenio: TFrmMConvenio;

implementation

uses UFrmIngresarConvenio, UFrmIngConvenioEmpresa;

{$R *.DFM}

procedure TFrmMConvenio.BtnSalirClick(Sender: TObject);
begin
  Close;
end;

procedure TFrmMConvenio.FormShow(Sender: TObject);
begin
  QConvenio.Close;
  QConvenio.Open;
  SwP:='';
  Codigo:='';
end;

procedure TFrmMConvenio.NuevoClick(Sender: TObject);
begin
   SwP:='Persona';
   FrmIngresarConvenio.caption:=IngresaPersonas;
   FrmIngresarConvenio.ShowModal;

   QConvenio.Close;
   QConvenio.Open;
   DataSource1.DataSet:=QConvenio;
   Sgrid.Refresh;
end;

procedure TFrmMConvenio.EditarClick(Sender: TObject);
var
 SwBus:Boolean;
begin
    if QConvenio.RecordCount > 0 then
    begin
       Codigo:=Sgrid.Fields[3].AsString;
       TClientes.Open;
       TClientes.First;
       SwBus:=True;
       while (Not TClientes.Eof) and (SwBus) do
        begin
          if TClientes.fieldbyname('Nombre').AsString = Codigo then
           begin
             SwBus:=False;
             if TClientes.fieldbyname('Tipo').AsString='Empresa' then
               SwP:='Empresa'
             else
               if TClientes.fieldbyname('Tipo').AsString='Persona' then
                 SwP:='Persona';
           end
          else
            TClientes.Next;
        end;
       if SwP='Persona' then
         FrmIngresarConvenio.Caption:=EditaPersonas
       else
          if SwP='Empresa' then
            FrmIngresarConvenio.Caption:=EditaEmpresas;

       FrmIngresarConvenio.CodConvenio.Text:=Sgrid.Fields[4].AsString; //ID_CONVENIO
       if Sgrid.Fields[4].AsString <> '' then
          SwBus:=False
       else
          SwBus:=True;
          
       FrmIngresarConvenio.ShowModal;
       QConvenio.Close;
       QConvenio.Open;
       DataSource1.DataSet:=QConvenio;
       Sgrid.Refresh;
    end
   else
     ShowMessage('No existen Convenios para ser Consultados');
end;

procedure TFrmMConvenio.Ayuda1Click(Sender: TObject);
begin
 Application.HelpJump('ejemplo');
end;

procedure TFrmMConvenio.RadioButton2Click(Sender: TObject);
begin
//    QConvenio3.Close;
 //   QConvenio3.Open;
  //  DataSource1.DataSet:=QConvenio3;
   // DataSource1.DataSet.Refresh;
   //

    QConvenio3.Close;
    QConvenio3.Open;
    DataSource1.DataSet:=QConvenio3;
    QConvenio3.close;
    QConvenio3.open;
    Sgrid.Refresh;
end;

procedure TFrmMConvenio.RadioButton1Click(Sender: TObject);
begin
    QConvenio2.Close;
    QConvenio2.Open;
    DataSource1.DataSet:=QConvenio2;
    QConvenio2.close;
    QConvenio2.open;
    Sgrid.Refresh;

    //DataSource1.DataSet.Refresh;
    //Sgrid.Refresh;
end;

procedure TFrmMConvenio.EPatronExit(Sender: TObject);
begin
   DataSource1.DataSet:=QConvenio;
   if EPatron.Text <> '' then
    begin
      QConvenio.Filtered:=True;
      QConvenio.Filter:='Nombre='+#39+EPatron.Text+'*'+#39;
    end
    else
      QConvenio.Filtered:=False;
end;

procedure TFrmMConvenio.EPatronKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
     sgrid.SetFocus;
end;

procedure TFrmMConvenio.EPatronChange(Sender: TObject);
begin
   DataSource1.DataSet:=QConvenio;
   QConvenio.Filtered:=True;
   QConvenio.Filter:='Nombre='+#39+EPatron.Text+'*'+#39;
end;

procedure TFrmMConvenio.NuevoEClick(Sender: TObject);
begin
   SwP:='Empresa';
   FrmIngresarConvenio.Caption:=IngresaEmpresas;
   FrmIngresarConvenio.ShowModal;

   QConvenio.Close;
   QConvenio.Open;

   Sgrid.Refresh;
end;



end.
