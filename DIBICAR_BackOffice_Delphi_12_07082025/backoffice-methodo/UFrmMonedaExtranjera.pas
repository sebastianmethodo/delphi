unit UFrmMonedaExtranjera;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Shared, Data.DB;

type
  TFrmMonedaExtranjera = class(TForm)
    GroupBox1: TGroupBox;
    Button1: TButton;
    Button2: TButton;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Txt_Codigo: TEdit;
    Txt_Nombre: TEdit;
    Txt_TipoCambio: TEdit;
    Txt_Estado: TEdit;
    procedure Button2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Txt_TipoCambioKeyPress(Sender: TObject; var Key: Char);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmMonedaExtranjera: TFrmMonedaExtranjera;

implementation

{$R *.dfm}

uses UFrmMMonedaExtranjera, DmBD;

procedure TFrmMonedaExtranjera.Button1Click(Sender: TObject);
var
  s:string;
  NextId:integer;
begin
    if Txt_Nombre.Text = '' then begin
        ShowMessage('Debe especificar el Nombre');
        Exit;
    end;

    if Txt_TipoCambio.Text = '' then begin
        ShowMessage('Debe especificar el Tipo de Cambio');
        Exit;
    end;

    s:='select nombre from monedas_extranjeras where id_monedaextranjera='+Txt_Codigo.Text;
    PQueryADO(ModuloBD.qSS_Q1,s,'o','');
    if ModuloBD.qSS_Q1.FieldByName('nombre').AsString = '' then begin
        s:='insert into monedas_extranjeras (id_monedaextranjera,nombre,tipo_cambio) values ('
              +Txt_Codigo.Text+','
              +''''+Txt_Nombre.Text+''','
              +Txt_TipoCambio.Text+')';
        PQueryADO(ModuloBD.qSS_Q1,s,'e','');

        s:='select max(id_tipopago) as maximo from tipo_pago where id_tipopago>=11000 and id_tipopago<=11999';
        PQueryADO(ModuloBD.qSS_Q1,s,'o','');
        if ModuloBD.qSS_Q1.FieldByName('maximo').AsString = '' then
            NextId:=11000
        else
            NextId:=ModuloBD.qSS_Q1.FieldByName('maximo').AsInteger + 1;

        s:='insert into tipo_pago (id_tipopago,nombre,descripcion,valor,prioridad,factor,id_propina,id_fiscal,valor1) '
            +'values ('
            +IntToStr(NextId)+','
            +''''+UpperCase(Txt_Nombre.Text)+''','
            +''''+UpperCase(Txt_Nombre.Text)+''','
            +'0,3,1,0,0,'
            +Txt_Codigo.Text+')';
        PQueryADO(ModuloBD.qSS_Q1,s,'e','');
    end
    else begin
           s:='update monedas_extranjeras set nombre='''+Txt_Nombre.Text+''','
                +'tipo_cambio='+Txt_TipoCambio.Text
                +' where id_monedaextranjera='+Txt_Codigo.Text;
           PQueryADO(ModuloBD.qSS_Q1,s,'e','');

           s:='update tipo_pago set nombre='''+UpperCase(Txt_Nombre.Text)+''','
                  +'descripcion='''+UpperCase(Txt_Nombre.Text)+''''
                  +' where valor1='+Txt_Codigo.Text;
           PQueryADO(ModuloBD.qSS_Q1,s,'e','');
    end;

    FrmMMonedaExtranjera.qSS_qMoneda.Close;
    FrmMMonedaExtranjera.qSS_qMoneda.Open;
    FrmMMonedaExtranjera.DB_Monedas.Refresh;

    Close;
end;

procedure TFrmMonedaExtranjera.Button2Click(Sender: TObject);
begin
    Close;
end;

procedure TFrmMonedaExtranjera.FormShow(Sender: TObject);
var
  s:string;
begin
  if Txt_Estado.Text = 'Nuevo' then begin
      s:='select max(id_monedaextranjera) + 1 as nuevo_codigo from monedas_extranjeras';
      PQueryADO(ModuloBD.qSS_Q1,s,'o','');
      if ModuloBD.qSS_Q1.FieldByName('nuevo_codigo').AsString='' then
         Txt_Codigo.Text:='1'
      else
         Txt_Codigo.Text:=ModuloBD.qSS_Q1.FieldByName('nuevo_codigo').AsString;
      end
  else begin
        s:='select nombre, tipo_cambio from monedas_extranjeras'
              +' where id_monedaextranjera='+Txt_Codigo.Text;
        PQueryADO(ModuloBD.qSS_Q1,s,'o','');

        Txt_Nombre.Text:=ModuloBD.qSS_Q1.FieldByName('nombre').AsString;
        Txt_TipoCambio.Text:=ModuloBD.qSS_Q1.FieldByName('tipo_cambio').AsString;
  end;

  Txt_Nombre.SetFocus;
end;

procedure TFrmMonedaExtranjera.Txt_TipoCambioKeyPress(Sender: TObject;
  var Key: Char);
begin
    If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
end;

end.
