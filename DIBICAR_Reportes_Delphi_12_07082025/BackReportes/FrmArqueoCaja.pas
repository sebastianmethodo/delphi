unit FrmArqueoCaja;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Grids,shared,decgral;

type
  TFrmArqueo = class(TForm)
    sgFpago: TStringGrid;
    BtnAceptar: TBitBtn;
    BtnCancelar: TBitBtn;
    procedure FormActivate(Sender: TObject);
    procedure BtnCancelarClick(Sender: TObject);
    procedure BtnAceptarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmArqueo: TFrmArqueo;

implementation

uses DmBD;

{$R *.DFM}

procedure TFrmArqueo.FormActivate(Sender: TObject);
var s:string;
    StringList:TStringList;
begin
  StringList := TStringList.Create;
  with StringList do begin
    Add('ID');
    Add('TIPO INGRESO');
    Add('MONTO');
  end;
  FrmArqueo.sgFPago.Rows[0]:=StringList;
  Stringlist.free;
  s:='select * from tipo_pago where factor=1 '
  +' or factor=2 or factor=3 or factor=7';
  PQueryADO(ModuloBD.qSS1,s,'o','FrmArqueoCaja:seleccionando formas de pago');
  while not ModuloBD.qSS1.eof do Begin
    StringList := TStringList.Create;
    with StringList do begin
      Add(ModuloBD.qSS1.fieldbyname('id_tipoPago').asString);
      Add(ModuloBD.qSS1.fieldbyname('descripcion').asString);
      Add('');
    end;
    FrmArqueo.sgFPago.Rows[FrmArqueo.sgFPago.Rowcount-1]:=StringList;
    FrmArqueo.sgFPago.Rowcount:=FrmArqueo.sgFPago.Rowcount+1;
    Stringlist.free;
    ModuloBD.qSS1.next;
  end;

end;

procedure TFrmArqueo.BtnCancelarClick(Sender: TObject);
begin
modalresult:=1;
end;

procedure TFrmArqueo.BtnAceptarClick(Sender: TObject);
var
    i,id_turno:integer;
    squery:string;
begin
  id_turno:=0;
  squery:='select max(id_turno) as nturno from MesaHist where fecha='''+DiaFiscalBD+'''';
  PQueryADO(ModuloBD.qSS,squery,'o','Arqueo Operador: Seleccionando Formas de pago');
  id_turno:=ModuloBD.qSS.fieldbyname('nturno').asInteger;
  id_turno:=id_turno+1;

  for i:=1 to sgFpago.rowcount-2 do begin
      if sgFpago.cells[0,i]='' then sgFpago.cells[0,i]:='0';
      if sgFpago.cells[2,i]='' then sgFpago.cells[2,i]:='0';
      //ARQUEO DE CAJERO
      squery:='insert into Arqueo_Caja (fecha,id_tipoPago,montoCaja,id_operador,id_turno) values ('''
              +  DiaFiscalBD+''','
              +sgFpago.cells[0,i]+','
              +sgFpago.cells[2,i]+','
              //+IntToStr(id_operador)+','
              +'0,'
              +intToStr(id_turno)
              +')';
      if (sgFpago.cells[2,i]<>'0') then
           PQueryADO(ModuloBD.qSS,squery,'e','Arqueo Operador: Seleccionando Formas de pago');
  end;

  squery:='select id_tipoPAgo,sum(monto) as Monto from detalle_arqueo group by id_tipoPago';
  PQueryADO(ModuloBD.qSS,squery,'o','Arqueo Operador: Seleccionando Formas de pago');
  while (not ModuloBD.qSS.eof) and (ModuloBD.qSS.fieldbyname('monto').asString<>'') do begin
         squery:='select id_tipoPago from arqueo_caja where fecha='''
                 +DiaFiscalBD+''' and '
                 +'id_turno='+IntToStr(id_turno)
                 +' and id_tipoPago='
                 +ModuloBD.qSS.fieldbyname('id_tipoPAgo').asString;
         PQueryADO(ModuloBD.qSS1,squery,'o','Arqueo Operador: Seleccionando Formas de pago');
         if not (ModuloBD.qSS1.eof) then begin
                squery:='update Arqueo_caja set montoSistema='
                          +ModuloBD.qSS.fieldbyname('monto').asString
                          +' where id_tipoPAgo='
                          +ModuloBD.qSS.fieldbyname('id_tipoPAgo').asString
                          + ' and fecha='''
                          +DiaFiscalBD+''' and '
                          +'id_turno='+IntToStr(id_turno);
                PQueryADO(ModuloBD.qSS1,squery,'e','Arqueo Operador: Seleccionando Formas de pago');
         end
         else begin
                  squery:='insert into Arqueo_Caja (fecha,id_tipoPago,montoSistema,id_operador,id_turno) values ('''
                          +  DiaFiscalBD+''','
                          +ModuloBD.qSS.fieldbyname('id_tipoPAgo').asString+','
                          +ModuloBD.qSS.fieldbyname('monto').asString+','
                          +'0,'
                          +intToStr(id_turno)
                          +')';
                  PQueryADO(ModuloBD.qSS1,squery,'e','Arqueo Operador: Seleccionando Formas de pago');
         end;

         ModuloBD.qSS.next;
  end;

///INGRESOANDO DETALLE POR OPERADOR
  squery:='select ID_operador,id_tipoPAgo,sum(monto) as Monto from detalle_arqueo group by id_operador,id_tipoPago';
  PQueryADO(ModuloBD.qSS,squery,'o','Arqueo Operador: Seleccionando Formas de pago');
  while (not ModuloBD.qSS.eof) and (ModuloBD.qSS.fieldbyname('monto').asString<>'') do begin
        squery:='insert into Arqueo_Caja (fecha,id_tipoPago,montoCaja,id_operador,id_turno) values ('''
                +  DiaFiscalBD+''','
                +ModuloBD.qSS.fieldbyname('id_tipoPago').asString+','
                +ModuloBD.qSS.fieldbyname('Monto').asString+','
                +ModuloBD.qSS.fieldbyname('id_operador').asString+','
                +intToStr(id_turno)
                +')';
        PQueryADO(ModuloBD.qSS1,squery,'e','Arqueo Operador: Seleccionando Formas de pago');

        ModuloBD.qSS.next;
  end;

  //determinano monto de pago faltante turno actual
  squery:='select creador,sum(consumo+descuento) as Monto from Mesa group by creador';
  PQueryADO(ModuloBD.qSS,squery,'o','Arqueo Operador: Seleccionando Formas de pago');
  while (not ModuloBD.qSS.eof) do begin
       if (ModuloBD.qSS.fieldbyname('monto').asString<>'') then begin
            squery:='select * from arqueo_caja '
                      +' where id_operador='
                      +ModuloBD.qSS.fieldbyname('Creador').asString
                      +' and Id_turno='+intToStr(id_turno)
                      +' and Id_tipoPago=1000'
                      +' and fecha='''
                      +DiaFiscalBD+'''';
            PQueryADO(ModuloBD.qSS1,squery,'o','Arqueo Operador: Seleccionando Formas de pago');

            if (ModuloBD.qSS1.eof) then begin
                      squery:='insert into Arqueo_Caja (fecha,id_tipoPago,montoSistema,id_operador,id_turno) values ('''
                                +   DiaFiscalBD+''',1000,'
                                +ModuloBD.qSS.fieldbyname('Monto').asString+','
                                +ModuloBD.qSS.fieldbyname('creador').asString+','
                                +intToStr(id_turno)
                                +')';
                      PQueryADO(ModuloBD.qSS1,squery,'e','Arqueo Operador: Seleccionando Formas de pago');
            end
            else begin
                    squery:='update Arqueo_caja set montoSistema='
                            +ModuloBD.qSS.fieldbyname('monto').asString
                            +' where id_operador='
                            +ModuloBD.qSS.fieldbyname('Creador').asString
                            +' and Id_turno='+intToStr(id_turno)
                            +' and Id_tipoPago=1000'
                            + ' and fecha='''
                            +DiaFiscalBD+'''';
                    PQueryADO(ModuloBD.qSS1,squery,'e','Arqueo Operador: Seleccionando Formas de pago');
            end;
       end;

       ModuloBD.qSS.next;
  end;

  //determinano SALDO TURNO ANTERIOR POR OPERADOR
  squery:='select id_operador,sum(MOntocaja-montosistema)*-1 AS SALDO from arqueo_caja '
          +' where fecha='''+DiaFiscalBD+''' and id_turno<>'+intToStr(id_turno)+' group by id_operador';
  PQueryADO(ModuloBD.qSS,squery,'o','Arqueo Operador: Seleccionando Formas de pago');
  while (not ModuloBD.qSS.eof) do begin
        if  (ModuloBD.qSS.fieldbyname('saldo').asString<>'') then begin
              squery:='update Arqueo_caja set montoSistema=Montosistema+'
                        +ModuloBD.qSS.fieldbyname('SALDO').asString
                        +' where id_operador='
                        +ModuloBD.qSS.fieldbyname('id_operador').asString
                        +' and Id_turno='+intToStr(id_turno)
                        +' and Id_tipoPago=1000';
              PQueryADO(ModuloBD.qSS1,squery,'e','Arqueo Operador: Seleccionando Formas de pago');
        end;

        ModuloBD.qSS.next;
  end;

//////////////
  squery:='select id_operador,id_tipoPago,sum(monto) as Monto from detalle_arqueo group by id_operador,id_tipoPago';
  PQueryADO(ModuloBD.qSS,squery,'o','Arqueo Operador: Seleccionando Formas de pago');
  while (not ModuloBD.qSS.eof) and (ModuloBD.qSS.fieldbyname('id_operador').asString<>'') do begin
          squery:='insert into Detalle_ArqueoHist (fecha,id_operador,id_tipoPago,monto,id_turno) values ('''
                    + DiaFiscalBD +''','
                    + ModuloBD.qSS.fieldbyname('id_operador').asString+','
                    + ModuloBD.qSS.fieldbyname('id_tipoPago').asString+','
                    +ModuloBD.qSS.fieldbyname('monto').asString+','
                    + intToStr(id_turno)+')';
          PQueryADO(ModuloBD.qSS1,squery,'e','Arqueo Operador: Seleccionando Formas de pago');

          ModuloBD.qSS.next;
  end;

  squery:='delete from Detalle_arqueo';
  PQueryADO(ModuloBD.qSS1,squery,'e','Arqueo Operador: Seleccionando Formas de pago');
  modalresult:=1;
end;

end.
