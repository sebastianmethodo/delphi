unit UFrmEPeriodoAtencion;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, Db,  ComCtrls, shared, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFrmEPeriodoAtencion = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Salir: TcxButton;
    Grabar: TcxButton;
    Label3: TLabel;
    Label4: TLabel;
    hinicio: TDateTimePicker;
    hfin: TDateTimePicker;
    ckLun: TCheckBox;
    ckMar: TCheckBox;
    ckMie: TCheckBox;
    ckJue: TCheckBox;
    ckSab: TCheckBox;
    ckVie: TCheckBox;
    ckDom: TCheckBox;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Txt_Codigo: TEdit;
    Txt_Nombre: TEdit;
    procedure SalirClick(Sender: TObject);
    procedure GrabarClick(Sender: TObject);
    procedure DataSource3DataChange(Sender: TObject; Field: TField);
    function validaRango(inicio,fin:string; id: string;lun,mar,mie,jue,vie,sab,dom:integer):boolean;
    function Text2BD(S:String):String;
  private
    { Private declarations }
  public
    { Public declarations }

  end;

var
  FrmEPeriodoAtencion: TFrmEPeriodoAtencion;

implementation
uses UFrmMPeriodoAtencion, DmBD;

{$R *.DFM}

procedure TFrmEPeriodoAtencion.SalirClick(Sender: TObject);
begin
  close;
end;

procedure TFrmEPeriodoAtencion.GrabarClick(Sender: TObject);
var

   s : string;
   lun, mar, mie, jue, vie, sab, dom : integer;
   ok : boolean;

begin

   if trim(Txt_Nombre.Text) = '' then begin

      showmessage('Debe indicar un nombre');
      exit;

   end;

   if   ckLun.Checked
   then lun:=1
   else lun:=0;

   if   ckMar.Checked
   then mar:=1
   else mar:=0;

   if   ckMie.Checked
   then mie:=1
   else mie:=0;

   if   ckJue.Checked
   then jue:=1
   else jue:=0;

   if   ckVie.Checked
   then vie:=1
   else vie:=0;

   if   ckSab.Checked
   then sab:=1
   else sab:=0;

   if   ckDom.Checked
   then dom:=1
   else dom:=0;


   if tag = 1 then begin

      if ((lun=1) or (mar=1) or (mie=1) or (jue=1) or (vie=1) or (sab=1) or (dom=1)) then begin

         ok := validaRango(TimeToStr(hinicio.Time),TimeToStr(hfin.Time),Txt_Codigo.Text,lun,mar,mie,jue,vie,sab,dom);

         if not(ok) then begin

            ShowMessage('Existe periodo de atención para el horario definido');
            Exit;

         end;

         if tag=1 then begin

            s := 'insert into periodo_atencion (nombre, horainicio, horafin, lun, mar, mie, jue,'
               + 'vie, sab, dom, subida_cloud, eliminado) values ('
               + '''' + Txt_Nombre.text + ''','
               + '''' + TimeToStr(hinicio.Time) + ''','
               + '''' + TimeToStr(hfin.Time) + ''','
               + IntToStr(lun) + ','
               + IntToStr(mar) + ','
               + IntToStr(mie) + ','
               + IntToStr(jue) + ','
               + IntToStr(vie) + ','
               + IntToStr(sab) + ','
               + IntToStr(dom) + ','
               + '0, 0)';

            PQueryADO(ModuloBD.qSS_qAdd, s, 'e', '');

         end;

      end
      else showmessage('Debe seleccionar al menos un día para el periodo '+#13#10+'de atención');

   end
   else
   if tag = 2 then begin

      s := 'update periodo_atencion set nombre = ''' + Txt_Nombre.text + ''','
         + 'horainicio = ''' + TimeToStr(hinicio.Time) + ''','
         + 'horafin = ''' + TimeToStr(hfin.Time) + ''','
         + 'lun=' + IntToStr(lun) + ','
         + 'mar=' + IntToStr(mar) + ','
         + 'mie=' + IntToStr(mie) + ','
         + 'jue=' + IntToStr(jue) + ','
         + 'vie=' + IntToStr(vie) + ','
         + 'sab=' + IntToStr(sab) + ','
         + 'dom=' + IntToStr(dom) + ','
         + 'subida_cloud = 0 '
         + ' where id_periodoatencion = ' + Txt_Codigo.Text;

      PQueryADO(ModuloBD.qSS_qAdd,s,'e','PeriodoAtencion.GrabarClick');

   end;

   FrmMPeriodoAtencion.qSS_PeriodoAtencion.Close;
   FrmMPeriodoAtencion.qSS_PeriodoAtencion.Open;

   close;

end;

{valida que el rango de tiempo seleccionado no esté configurado previamente}
function TFrmEPeriodoAtencion.validaRango(inicio,fin:string;id:string;lun,mar,mie,jue,vie,sab,dom:integer):boolean;
var
   s, where: string;
begin

   s := 'select ID_PERIODOATENCION from periodo_atencion WHERE ACTIVO = 1 AND HORAINICIO <= '''+fin+''' AND HORAFIN >= '''+inicio+''''
      + ' AND ( '
      + ' (lun = 1 AND '+IntToStr(lun)+' = 1) OR '
      + ' (mar = 1 AND '+IntToStr(mar)+' = 1) OR '
      + ' (mie = 1 AND '+IntToStr(mie)+' = 1) OR '
      + ' (jue = 1 AND '+IntToStr(jue)+' = 1) OR '
      + ' (vie = 1 AND '+IntToStr(vie)+' = 1) OR '
      + ' (sab = 1 AND '+IntToStr(sab)+' = 1) OR '
      + ' (dom = 1 AND '+IntToStr(dom)+' = 1) ) ';

   PQueryADO(ModuloBD.qSS_qAdd, s, 'o', '');

   if   ModuloBD.qSS_qAdd.RecordCount = 0
   then Result:=true
   else Result:=false;

end;

procedure TFrmEPeriodoAtencion.DataSource3DataChange(Sender: TObject;
  Field: TField);
begin
  UFrmMPeriodoAtencion.FrmMPeriodoAtencion.DBGrid1.Refresh;
end;

function TFrmEPeriodoAtencion.Text2BD(S:String):String;
var

  I,Largo:Integer;
  M:Char;
  Palabra:String;

begin

   Palabra := '';
   I       := 1;
   Largo   := Length(S);

   while (I <= Largo) do begin

      M := S[I];

      if  ((((Ord(M)>=33) and (Ord(M)<=41)
      and (Ord(M)<>37)) or ((Ord(M)>=58)
      and (Ord(M)<=64))) or (((Ord(M)>=91)
      and (Ord(M)<=96)) or ((M='¿') or (M='¡'))) or (((Ord(M)>=123)
      and (Ord(M)<=163)) or ((Ord(M)>=166)
      and (Ord(M)<=208)))) or ((((Ord(M)>=210)
      and (Ord(M)<=240)) or ((Ord(M)>=242)
      and (Ord(M)<=254)))) then begin

         Palabra := M + Palabra;

         Delete(S,I,1);

         Dec(Largo);

      end
      else Inc(I);

   end;

   Text2BD := S;

end;

end.
