unit UFrmReferenciaDTE;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, jpeg, ExtCtrls, StdCtrls, ComCtrls, Shared, DecGral, DBCtrls, DmBD,
  DB;

type
  TFrmReferenciaDTE = class(TForm)
    Image1: TImage;
    Label2: TLabel;
    Lbl_ModoPago: TLabel;
    Lbl_FechaVcmto: TLabel;
    Lbl_Referencia: TLabel;
    Lbl_FechaReferncia: TLabel;
    Lbl_Observacion: TLabel;
    Cbx_ModoPago: TComboBox;
    FechaVcmto: TDateTimePicker;
    Txt_NumReferencia: TEdit;
    FechaReferencia: TDateTimePicker;
    Txt_Observacion: TEdit;
    Button1: TButton;
    Button2: TButton;
    Label1: TLabel;
    cbx_TipoReferencia: TComboBox;
    ds_Referencia: TDataSource;
    cbx_TipoRef: TDBLookupComboBox;
    Txt_IdMesa: TEdit;
    procedure Button2Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Txt_NumReferenciaKeyPress(Sender: TObject; var Key: Char);
    procedure Cbx_ModoPagoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmReferenciaDTE: TFrmReferenciaDTE;

implementation

{$R *.dfm}

procedure TFrmReferenciaDTE.Button2Click(Sender: TObject);
begin
    MODO_PAGO_DOCTO_ELECTRONICO:='';
    FECHA_VCMTO_DOCTO_ELECTRONICO:='';
    TIPO_REFERENCIA_DOCTO_ELECTRONICO:='';
    NUMERO_REFERENCIA_DOCTO_ELECTRONICO:='';
    FECHA_REFERENCIA_DOCTO_ELECTRONICO:='';
    OBSERVACION_DOCTO_ELECTRONICO:='';
    
    Close;
end;

procedure TFrmReferenciaDTE.Button1Click(Sender: TObject);
var
   fecha1,fecha2:string;
   dia1,dia2:TDateTime;
   TipoRef:string;
   s:string;
begin
//  DateSeparator:='-';
//  ShortDateFormat:='yyyy-mm-dd';

  if USA_FORMA_PAGO_FACTURA_ELECTRONICA then begin
      if cbx_modopago.Text = '' then begin
          ShowMessage('Debe seleccionar el medio de pago');
          Exit;
      end;

  //    GetDiaFiscal;
  //    Fecha1:=DiaFiscal;
      Fecha2:=DateToStr(FechaVcmto.DateTime);
      dia1:=EncodeDate(strtoint(copy(Fecha1,1,4)),
                                    strtoint(copy(Fecha1,6,2)),
                                    strtoint(copy(Fecha1,9,2)));
      dia2:=EncodeDate(strtoint(copy(Fecha2,1,4)),
                                    strtoint(copy(Fecha2,6,2)),
                                    strtoint(copy(Fecha2,9,2)));

      if dia2<dia1 then begin
           Showmessage('La fecha de vencimiento no puede ser menor que la fecha actual');
           Exit;
      end;

      if Cbx_ModoPago.ItemIndex = 0 then
         MODO_PAGO_DOCTO_ELECTRONICO:='1'
      else
         MODO_PAGO_DOCTO_ELECTRONICO:='2';

      FECHA_VCMTO_DOCTO_ELECTRONICO:=DateToStr(FechaVcmto.Date);
  end;

  if USA_REFERENCIA_FACTURA_ELECTRONICA then begin
      case cbx_TipoRef.KeyValue of
          1:TipoRef:='801';
          2:TipoRef:='802';
          3:TipoRef:='803';
          4:TipoRef:='804';
          5:TipoRef:='805';
          6:TipoRef:='806';
          7:TipoRef:='52';
          else
             TipoRef:='';
      end;

      if TipoRef <> '' then
        if Trim(Txt_NumReferencia.Text) = '' then begin
            ShowMessage('Debe seleccionar el número de referencia');
            Exit;
        end;

      TIPO_REFERENCIA_DOCTO_ELECTRONICO:=TipoRef;
      NUMERO_REFERENCIA_DOCTO_ELECTRONICO:=Trim(Txt_NumReferencia.Text);
      FECHA_REFERENCIA_DOCTO_ELECTRONICO:=DateToStr(FechaReferencia.Date);
  end;

  OBSERVACION_DOCTO_ELECTRONICO:=Trim(Txt_Observacion.Text);
  s:='insert into referencias_dte (id_mesa,modo_pago,fecha_vencimiento,tipo_referencia,'
        +'folio_referencia,fecha_referencia,razon_observacion,nombre_caja) values ('
        +Txt_IdMesa.Text+','
        +''''+Cbx_ModoPago.Text+''','
        +''''+DateToStr(FechaVcmto.DateTime)+''','
        +''''+cbx_TipoRef.Text+''','
        +''''+Trim(Txt_NumReferencia.Text)+''','
        +''''+DateToStr(FechaReferencia.Date)+''','
        +''''+Trim(Txt_Observacion.Text)+''','
        +''''+PC_NAME+''')';

  PQueryADO(ModuloBD.qSS_qRefDTE,s,'e','');
  Close;
end;

procedure TFrmReferenciaDTE.Txt_NumReferenciaKeyPress(Sender: TObject;
  var Key: Char);
begin
  {
  If not (key in ['0'..'9',chr(8),chr(46)]) then key:=chr(0);
  }
end;

procedure TFrmReferenciaDTE.Cbx_ModoPagoClick(Sender: TObject);
begin
   if cbx_modopago.ItemIndex = 0 then begin
 //     FechaVcmto.DateTime:=StrToDate(DiaFiscal);
      FechaVcmto.Enabled:=False;
   end
   else
      FechaVcmto.Enabled:=True;
end;

end.
