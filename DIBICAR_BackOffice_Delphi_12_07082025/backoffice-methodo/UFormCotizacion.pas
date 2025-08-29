unit UFormCotizacion;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db,  StdCtrls, Grids, ComCtrls, Data.Win.ADODB, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TFormCotizacion = class(TForm)
    LTotal: TLabel;
    SgIngredientes: TStringGrid;
    Aceptar: TcxButton;
    Cancelar: TcxButton;
    GroupBox1: TGroupBox;
    label2: TLabel;
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Cotizacion: TEdit;
    Prov: TEdit;
    Nombre: TEdit;
    Borrar: TcxButton;
    TotalCompra: TEdit;
    Label6: TLabel;
    ERut: TEdit;
    Label7: TLabel;
    Dv: TEdit;
    Label5: TLabel;
    Duracion: TDateTimePicker;
    Button1: TcxButton;
    qSS_Qprov: TADOQuery;
    qSS_Qinserta: TADOQuery;
    qSS_Qartprov: TADOQuery;
    qSS_Qartprov1: TADOQuery;
    qSS_Qart: TADOQuery;
    qSS_Qlee: TADOQuery;
    tSSArticulo: TADOTable;
    qSS_QinsertaID_COTIZACION: TIntegerField;
    qSS_QinsertaPRO_ID_PROVEEDOR: TIntegerField;
    qSS_QinsertaNCOTIZACION: TIntegerField;
    qSS_QinsertaID_PROVEEDOR: TIntegerField;
    qSS_QinsertaFECHA: TDateField;
    qSS_QinsertaTOTAL: TFloatField;
    qSS_QinsertaDURACION: TDateField;
    qSS_QartID_ARTICULO: TAutoIncField;
    qSS_QartNOMBRE: TWideStringField;
    qSS_Qartprecio: TBCDField;
    qSS_QartSINICIAL: TFloatField;
    qSS_QartSMIN: TFloatField;
    qSS_QartSMAX: TFloatField;
    qSS_QartID_BODEGA: TIntegerField;
    qSS_QartID_GRUPO: TIntegerField;
    qSS_QartDESCRIPCION: TWideStringField;
    qSS_QartSFINAL: TFloatField;
    qSS_QartPERIODO: TIntegerField;
    qSS_QartMARCA: TIntegerField;
    qSS_QartIMPUESTO1: TFloatField;
    qSS_QartIMPUESTO2: TFloatField;
    qSS_Qartactivo: TIntegerField;
    qSS_QartULTPRECIO: TFloatField;
    qSS_QartID_RECETA: TIntegerField;
    qSS_Qartcostoini: TBCDField;
    qSS_Qartcostoini_anterior: TBCDField;
    qSS_Qartid_artpadre: TIntegerField;
    qSS_QartCODIGO_BARRA_UCOMPRA: TWideStringField;
    qSS_QartCODIGO_BARRA_UINVENTARIO: TWideStringField;
    qSS_QartDIAS_REFRIGERADO: TIntegerField;
    qSS_QartDIAS_DESCONGELACION: TIntegerField;
    qSS_QartDIAS_CONGELACION: TIntegerField;
    qSS_QartDIAS_SECO: TIntegerField;
    qSS_Qartcodigo_softland: TWideStringField;
    qSS_Qartflete: TBCDField;
    qSS_QartTRANSFORMADO: TIntegerField;
    qSS_Qartreduce_imp: TIntegerField;
    qSS_QartSUBIDA_CLOUD: TIntegerField;
    qSS_QartELIMINADO: TIntegerField;
    qSS_QartDIAS_VENCIMIENTO: TIntegerField;
    qSS_QartFECHA_CREACION: TDateField;
    qSS_QartCENTRALIZADO: TIntegerField;
    qSS_QartID_COMISION: TStringField;
    qSS_Qartid_proveedor: TAutoIncField;
    qSS_QartRUT: TIntegerField;
    qSS_QartDV: TWideStringField;
    qSS_QartNOMBRE_1: TWideStringField;
    qSS_QartGIRO: TWideStringField;
    qSS_QartDIRECCION: TWideStringField;
    qSS_QartCOMUNA: TWideStringField;
    qSS_QartCIUDAD: TWideStringField;
    qSS_QartTELEFONO_OP1: TWideStringField;
    qSS_QartTELEFONO_OP2: TWideStringField;
    qSS_QartFECHA_INGRESO: TWideStringField;
    qSS_QartFECHA_MOD: TDateField;
    qSS_Qartid_local: TIntegerField;
    qSS_QartSUBIDA_CLOUD_1: TIntegerField;
    qSS_QartID_COMISION_1: TStringField;
    qSS_QartCENTRALIZADO_1: TIntegerField;
    qSS_QartACTIVO_1: TIntegerField;
    qSS_QartID_tabla: TAutoIncField;
    qSS_QartID_PROVEEDOR_1: TIntegerField;
    qSS_QartID_ARTICULO_1: TIntegerField;
    qSS_QartPRECIO_1: TFloatField;
    qSS_QartCANTIDAD: TWideStringField;
    qSS_QartUnidad_compra: TWideStringField;
    qSS_QartSUBIDA_CLOUD_2: TIntegerField;
    qSS_QartACTIVO_2: TIntegerField;
    qSS_QleeID_CONVERSION: TIntegerField;
    qSS_QleeID_ARTICULO: TIntegerField;
    qSS_QleeID_UNID_COMPRA: TIntegerField;
    qSS_QleeID_UNID_INVENTARIO: TIntegerField;
    qSS_QleeID_UNID_RECETA: TIntegerField;
    qSS_QleeINVXCOMPRA: TFloatField;
    qSS_QleeRECETAXINV: TFloatField;
    qSS_Qleeprecio: TBCDField;
    qSS_QleeSUBIDA_CLOUD: TIntegerField;
    qSS_QleeINVXUTILIZABLE: TFloatField;
    qSS_QleeACTIVO: TIntegerField;
    qSS_QleeID_UNIDAD: TIntegerField;
    qSS_QleeNOMBRE: TWideStringField;
    qSS_QleeABREV: TWideStringField;
    qSS_QleeSUBIDA_CLOUD_1: TIntegerField;
    qSS_QleeELIMINADO: TIntegerField;
    qSS_QleeACTIVO_1: TIntegerField;
    tSSArticuloID_ARTICULO: TAutoIncField;
    tSSArticuloNOMBRE: TWideStringField;
    tSSArticuloprecio: TBCDField;
    tSSArticuloSINICIAL: TFloatField;
    tSSArticuloSMIN: TFloatField;
    tSSArticuloSMAX: TFloatField;
    tSSArticuloID_BODEGA: TIntegerField;
    tSSArticuloID_GRUPO: TIntegerField;
    tSSArticuloDESCRIPCION: TWideStringField;
    tSSArticuloSFINAL: TFloatField;
    tSSArticuloPERIODO: TIntegerField;
    tSSArticuloMARCA: TIntegerField;
    tSSArticuloIMPUESTO1: TFloatField;
    tSSArticuloIMPUESTO2: TFloatField;
    tSSArticuloactivo: TIntegerField;
    tSSArticuloULTPRECIO: TFloatField;
    tSSArticuloID_RECETA: TIntegerField;
    tSSArticulocostoini: TBCDField;
    tSSArticulocostoini_anterior: TBCDField;
    tSSArticuloid_artpadre: TIntegerField;
    tSSArticuloCODIGO_BARRA_UCOMPRA: TWideStringField;
    tSSArticuloCODIGO_BARRA_UINVENTARIO: TWideStringField;
    tSSArticuloDIAS_REFRIGERADO: TIntegerField;
    tSSArticuloDIAS_DESCONGELACION: TIntegerField;
    tSSArticuloDIAS_CONGELACION: TIntegerField;
    tSSArticuloDIAS_SECO: TIntegerField;
    tSSArticulocodigo_softland: TWideStringField;
    tSSArticuloflete: TBCDField;
    tSSArticuloTRANSFORMADO: TIntegerField;
    tSSArticuloreduce_imp: TIntegerField;
    tSSArticuloSUBIDA_CLOUD: TIntegerField;
    tSSArticuloELIMINADO: TIntegerField;
    tSSArticuloDIAS_VENCIMIENTO: TIntegerField;
    tSSArticuloFECHA_CREACION: TDateField;
    tSSArticuloCENTRALIZADO: TIntegerField;
    tSSArticuloID_COMISION: TStringField;
    qSS_Qprovid_proveedor: TAutoIncField;
    qSS_QprovRUT: TIntegerField;
    qSS_QprovDV: TWideStringField;
    qSS_QprovNOMBRE: TWideStringField;
    qSS_QprovGIRO: TWideStringField;
    qSS_QprovDIRECCION: TWideStringField;
    qSS_QprovCOMUNA: TWideStringField;
    qSS_QprovCIUDAD: TWideStringField;
    qSS_QprovTELEFONO_OP1: TWideStringField;
    qSS_QprovTELEFONO_OP2: TWideStringField;
    qSS_QprovFECHA_INGRESO: TWideStringField;
    qSS_QprovFECHA_MOD: TDateField;
    qSS_Qprovid_local: TIntegerField;
    qSS_QprovSUBIDA_CLOUD: TIntegerField;
    qSS_QprovID_COMISION: TStringField;
    qSS_QprovCENTRALIZADO: TIntegerField;
    qSS_QprovACTIVO: TIntegerField;
    procedure FormActivate(Sender: TObject);
    procedure SgIngredientesKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure NombreExit(Sender: TObject);
    procedure ProvExit(Sender: TObject);
    procedure SgIngredientesSelectCell(Sender: TObject; Col, Row: Integer;
      var CanSelect: Boolean);
    procedure AceptarClick(Sender: TObject);
    procedure CancelarClick(Sender: TObject);
    procedure BorrarClick(Sender: TObject);
    procedure DuracionExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    SwP:Boolean;
    Sw:Boolean;
  end;

var
  FormCotizacion: TFormCotizacion;

implementation

uses UFormArticulo1, UFrmMProv, DmBD;

{$R *.DFM}


procedure TFormCotizacion.FormActivate(Sender: TObject);
var sg:TStringList;coma:string;i,code:integer;
begin

     Sw:=False;
     SwP:=False;
     Duracion.Date:=date;
     ERut.Clear;
     Dv.Clear;
     //Duracion.Clear;

     for i:=1 to sgingredientes.RowCount do
     begin
         sgingredientes.Rows[1].clear;
     end;

     coma:=char(39);
     qSS_qinserta.sql.Clear;
     qSS_qinserta.sql.Add('delete from cotizacion where id_proveedor is null');
     qSS_qinserta.ExecSQL;
     qSS_qinserta.sql.Clear;
     qSS_qinserta.sql.Add('select * from cotizacion');
     qSS_qinserta.open;
     qSS_qinserta.Last;
     val(qSS_qinsertaid_cotizacion.AsString,i,code);
     if code <> 0 then
     begin
          i:=1;
     end
     else
     begin
            i:=i+1;
     end;
     qSS_qinserta.sql.clear;
     qSS_qinserta.sql.Add('Insert into cotizacion(id_cotizacion,Ncotizacion) values('
     + inttostr(i) + ','
     + inttostr(i) + ')');
     qSS_qinserta.ExecSQL;
     Cotizacion.Text:=inttostr(i);
     Cotizacion.Enabled:=false;
     Sg := TStringList.Create;
     with sg do begin
        Add('Código');
        Add('Nombre');
        Add('Cantidad');
        Add('Unidad');
        Add('Precio');
        Add('Total');
     end;
  sgingredientes.Rows[0]:=sg;
  sg.free;
  prov.SetFocus;
  qSS_qprov.Filter:='';
  sgingredientes.col:=0;
  TotalCompra.Text:='0';
  qSS_Qprov.close;
  qSS_Qprov.open;

end;

procedure TFormCotizacion.SgIngredientesKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
var
i,j,code,total:integer;
unidad,coma,NomArt:string;
A,aux:Real;
begin
   if prov.Text <= '' then
   begin
      showmessage('Elija un proveedor');
      sgingredientes.rows[sgingredientes.row].clear;
      sgingredientes.col:=0;
      prov.SetFocus;
      exit;
   end;
   coma:=char(39);
   if (Key in [VK_TAB]) and (SgIngredientes.Col=0) then
   begin
      val(SgIngredientes.rows[SgIngredientes.Row].strings[0],i,code);
      if (code=0) then
      begin
        qSS_Qart.Filter:='id_articulo=' +
        SgIngredientes.rows[SgIngredientes.Row].strings[0];
        SgIngredientes.rows[SgIngredientes.Row].strings[1]:=qSS_Qartnombre.AsString;
        qSS_qlee.close;
        qSS_qlee.Parameters[0].Value:=strtoint(sgingredientes.rows[SgIngredientes.Row].strings[0]);
        qSS_qlee.open;
        sgingredientes.rows[SgIngredientes.Row].strings[3]:=qSS_qleenombre.AsString;
        if qSS_qart.RecordCount <= 0 then
        begin
          qSS_qart.Filter:='';
          FormArticulo1.marca.text:='1';
          FormArticulo1.DPro.dataset:=qSS_Qart;
          formarticulo1.ShowModal;
          if SwP then
            begin
              Sw:=True;
              SwP:=False;
            end;
          if (Key in [VK_TAB]) then
             sgingredientes.col:=1
          else
            sgingredientes.col:=2;
        end
        else
          if qSS_qart.RecordCount > 0 then
           begin
             Sw:=True;
             SgIngredientes.Col:=2;
           end;
      end
      else
       if  ((Code<>0) or (i<0) and (SgIngredientes.Col=0))
        and (sgingredientes.rows[SgIngredientes.Row].strings[0]<>'') then
        begin
          ShowMessage('Ingrese sólo Números, mayores que Cero');
          sgingredientes.rows[SgIngredientes.Row].strings[0]:='';
          SgIngredientes.Col:=0;
        end
   end;
     if ((Key in [VK_TAB]) and (SgIngredientes.Col=1)) and (SgIngredientes.rows[SgIngredientes.Row].strings[1] <>'') then
        begin
          NomArt:=SgIngredientes.rows[SgIngredientes.Row].strings[1];
          SwP:=True;
          Sw:=False;
          tSSArticulo.Open;
          tSSArticulo.First;
          While (not tSSArticulo.Eof) and (SwP=True) do
           begin
              if UpperCase(sgingredientes.rows[sgingredientes.row].strings[1]) = UpperCase(tSSArticuloNombre.Value) then
               begin
                 sgingredientes.rows[sgingredientes.row].strings[0]:=tSSArticuloId_articulo.AsString;
                 SwP:=False;
                 Sw:=True;
                 SgIngredientes.Col:=1;
                 qSS_qlee.close;
                 qSS_qlee.Parameters[0].Value:=strtoint(sgingredientes.rows[SgIngredientes.Row].strings[0]);
                 qSS_qlee.open;
                 sgingredientes.rows[SgIngredientes.Row].strings[3]:=qSS_qleenombre.AsString;
               end
              else
                tSSArticulo.Next;
           end;
          if Sw=False then
           begin
               qSS_qart.Filter:='';
               FormArticulo1.marca.text:='1';
               FormArticulo1.DPro.dataset:=qSS_Qart;
               sgingredientes.Rows[sgingredientes.row].clear;
               formarticulo1.ShowModal;
               if SwP then
                begin
                  Sw:=True;
                  SwP:=False;
                  SgIngredientes.Col:=2;
                  qSS_qlee.close;
                  qSS_qlee.Parameters[0].Value:=strtoint(sgingredientes.rows[SgIngredientes.Row].strings[0]);
                  qSS_qlee.open;
                  sgingredientes.rows[SgIngredientes.Row].strings[3]:=qSS_qleenombre.AsString;
                end
               else
                SgIngredientes.Col:=0;
           end;
        end;
   if ((Key in [VK_TAB]) and (SgIngredientes.Col=1))
    and (sgingredientes.rows[SgIngredientes.Row].strings[1]='')  then
    SgIngredientes.Col:=0;
   if ((Key in [VK_TAB]) and (SgIngredientes.Col=2))
    and (sgingredientes.rows[SgIngredientes.Row].strings[2]='')  then
      SgIngredientes.Col:=1;
   if (Key in [VK_TAB]) and (SgIngredientes.Col=4)
    and (sgingredientes.rows[SgIngredientes.Row].strings[4]='')  then
     SgIngredientes.Col:=3;
 if (Key in [VK_TAB]) and
 (sgingredientes.rows[SgIngredientes.Row].strings[2]<>'') and Sw then
   begin
     Val(sgingredientes.rows[SgIngredientes.Row].strings[2],A,Code);
     if ((Code<>0) and (sgingredientes.rows[SgIngredientes.Row].strings[2]<>'')) or (A<0) then
       begin
        ShowMessage('Ingrese sólo Números, mayores que Cero');
        sgingredientes.rows[SgIngredientes.Row].strings[2]:='';
        SgIngredientes.Col:=1;
       end
     else
      SgIngredientes.Col:=3;
   end;
   if (Key in [VK_TAB]) and
 (sgingredientes.rows[SgIngredientes.Row].strings[4]<>'') and Sw  then
   begin
        qSS_qlee.Parameters[0].Value:=strtoint(sgingredientes.rows[SgIngredientes.Row].strings[0]);
        sgingredientes.rows[SgIngredientes.Row].strings[3]:=qSS_qleenombre.AsString;
        Val(sgingredientes.rows[SgIngredientes.Row].strings[2],A,Code);
        if (Code=0) and (A>0)then
         begin
            qSS_qlee.Parameters[0].Value:=strtoint(sgingredientes.rows[SgIngredientes.Row].strings[0]);
            sgingredientes.rows[SgIngredientes.Row].strings[3]:=qSS_qleenombre.AsString;
            Aux:=A;
            total:=strtoint(sgingredientes.rows[SgIngredientes.Row].strings[4]);
            sgingredientes.rows[SgIngredientes.Row].strings[5]:=FloatToStr(total*aux);
            TotalCompra.Enabled:=true;
            TotalCompra.Text:=FloatToStr(strtoint(TotalCompra.text)+ total*aux);
            TotalCompra.Enabled:=false;
         end
        else
          if ((Code<>0) or (A<0)) and (sgingredientes.rows[SgIngredientes.Row].strings[4]<>'')then
            begin
              ShowMessage('Ingrese sólo Números, mayores que Cero');
              sgingredientes.rows[SgIngredientes.Row].strings[4]:='';
              SgIngredientes.Col:=3;
            end;
   end;
  if (Key in [VK_TAB]) and
 (sgingredientes.rows[SgIngredientes.Row].strings[4]<>'') and (Sw=False) then
   begin
     sgingredientes.rows[SgIngredientes.Row].strings[4]:='';
     SgIngredientes.Col:=3;
   end;
   if (Key in [VK_TAB]) and
  (sgingredientes.rows[SgIngredientes.Row].strings[5]<>'') and Sw then
   begin
        if SgIngredientes.Row + 1 = SgIngredientes.RowCount then
           i:=SgIngredientes.RowCount
        else
            i:=SgIngredientes.RowCount -1;
      if (Key in [VK_TAB]) then
      begin
             sgingredientes.col:=5;
             SgIngredientes.RowCount:=i+1;
      end
      else
      begin
             SgIngredientes.RowCount:=i+1;
             sgingredientes.col:=0;
      end;
     aux:=0;
     for i:=1 to sgingredientes.RowCount-2 do
     begin
          aux:=aux + strtoint(sgingredientes.rows[i].strings[5]);
     end;
     TotalCompra.Text:=Floattostr(aux);
   end;
end;

procedure TFormCotizacion.NombreExit(Sender: TObject);
var
coma:string;
Code,I:Integer;
begin
     coma:=char(39);
     if nombre.Text >'' then
     begin
         qSS_qprov.Filter:='nombre=' + coma + nombre.Text + coma;
         prov.Text:=qSS_Qprovid_proveedor.AsString;
         if qSS_qprov.RecordCount > 0 then
         begin
              qSS_qart.close;
              qSS_qart.Parameters[0].Value:=qSS_Qprovid_proveedor.AsInteger;
              qSS_qart.open;
              SwP:=True;
         end
         else
         begin
             FormMProv.Ebus.Text:=Nombre.Text;
             FormMProv.marca.Text:='2';
             FormMProv.ShowModal;
             FormMProv.Destroy;
             Application.CreateForm(TFormMProv, FormMProv);
             qSS_qart.close;
             Val(prov.text,I,Code);
             if Code=0 then
              begin
               qSS_qart.Parameters[0].Value:=strtoint(prov.text);
               qSS_qart.open;
              end;
         end;
     end
    else
      begin
        FormMProv.marca.Text:='2';
        FormMProv.ShowModal;
        FormMProv.Destroy;
        Application.CreateForm(TFormMProv, FormMProv);
      end;
     if (SwP=True) and (Nombre.Text<>'') then
      begin
         SwP:=False;
         Duracion.SetFocus;
      end
     else
      if (SwP=False) and (Nombre.Text<>'') then
      begin
        ShowMessage('Reingrese Otra vez');
        Nombre.Clear;
        Prov.Clear;
        Prov.SetFocus;
      end;
end;

procedure TFormCotizacion.ProvExit(Sender: TObject);
var
i,code:integer;
coma,rut:string;
RutAux:String;
vRut,dvRut:array[0..9] of Char;
begin

    coma:=char(39);
    val(prov.Text,i,code);

    if (code = 0) then
    begin
         qSS_qprov.sql.Add('Select * from proveedor where id_proveedor ='
         + inttostr(i));
         qSS_qprov.open;
         if (qSS_qprov.RecordCount >0 ) and (prov.Text<>'') then
          begin
             Nombre.Text:=qSS_Qprovnombre.AsString;
             ERut.text:=qSS_Qprovrut.AsString;
             ERut.Enabled:=false;
             Dv.Text:=qSS_Qprovdv.AsString;
             Dv.Enabled:=false;
             qSS_qart.close;
             qSS_qart.Parameters[0].Value:=i;
             qSS_qart.open;
             Duracion.SetFocus;
             SwP:=True;
          end;
    end;
    if (code<>0) and (prov.Text <>'' ) then
    begin
         showmessage('Codigo debe ser un numero');
         prov.Clear;
         prov.SetFocus;
    end;
    if (qSS_qprov.RecordCount <= 0 )and(prov.Text<>'') then
    begin

         FormMProv.marca.Text:='2';
         FormMProv.qSS_QProv.close;
         FormMProv.qSS_QProv.open;
         FormMProv.ShowModal;
         qSS_qprov.sql.Clear;
         qSS_qprov.sql.Add('Select * from proveedor where id_proveedor ='
         + prov.text);
         qSS_qprov.open;
         Nombre.Text:=qSS_Qprovnombre.AsString;
         ERut.text:=qSS_Qprovrut.AsString;
         ERut.Enabled:=false;
         Dv.Text:=qSS_Qprovdv.AsString;
         Dv.Enabled:=false;

         qSS_qart.close;
         qSS_qart.Parameters[0].Value:=strtoint(prov.text);
         qSS_qart.open;
    end;
    if (SwP=True) and (Prov.Text<>'') then
      begin
         SwP:=False;
         Duracion.SetFocus;
      end
     else
      if (SwP=False) and (prov.Text <>'') then
      begin
        ShowMessage('Reingrese Otra vez');
        Nombre.Clear;
        Prov.Clear;
        Prov.SetFocus;
      end;
end;

procedure TFormCotizacion.SgIngredientesSelectCell(Sender: TObject; Col,
  Row: Integer; var CanSelect: Boolean);
begin
  case Col of
  0: sgingredientes.options:=[goEditing,goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs];
  1: sgingredientes.options:=[goEditing,goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs];
  2: sgingredientes.options:=[goEditing,goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs];
  4: sgingredientes.options:=[goEditing,goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs];
  else
     sgingredientes.options:=[goVertLine,goHorzLine,goFixedHorzLine,goFixedVertLine,goTabs];
  end;
end;

procedure TFormCotizacion.AceptarClick(Sender: TObject);
var
i,total:integer;
coma:string;
begin
     total:=0;
     coma:=char(39);
     formatsettings.ShortDateFormat:='MM/DD/YYYY';
     ModuloBD.qSS_qlee1.sql.Clear;
     ModuloBD.qSS_qlee1.sql.Add('update cotizacion set id_proveedor=' +   prov.Text
     + ',fecha = '+ coma + datetostr(date) + coma
     + ', duracion=' + #39 + DateToStr(Duracion.Date) + #39
     +' where id_cotizacion=' + Cotizacion.Text );
     if prov.Text <='' then
     begin
          Showmessage('Elija un proveedor');
          prov.SetFocus;
          exit;
     end
     else
     begin
         ModuloBD.qSS_qlee1.ExecSQL;
     end;
     for i:=1 to sgingredientes.rowcount - 2 do
     begin

          ModuloBD.qSS_qlee1.sql.Clear;
          ModuloBD.qSS_qlee1.sql.Add('Insert into Detalle_cotizacion(id_cotizacion,id_articulo,cantidad,precio,fecha)'
          + 'values('
          + Cotizacion.Text + ','
          + sgingredientes.rows[i].strings[0] + ','
          + coma + sgingredientes.rows[i].strings[2] + coma + ','
          + sgingredientes.rows[i].strings[4] + ','
          + coma + datetostr(date) + coma + ')');


          if sgingredientes.rows[i].strings[0] >'' then
          begin

               ModuloBD.qSS_qlee1.ExecSQL;
               total:=total+strtoint(sgingredientes.rows[i].strings[5]);
               ModuloBD.qSS_qlee1.sql.Clear;
               ModuloBD.qSS_qlee1.sql.Add('update artprov set precio = ' + sgingredientes.rows[i].strings[4]
               + ' where id_proveedor = ' + prov.Text
               + ' and id_articulo =' + sgingredientes.rows[i].strings[0]);
               ModuloBD.qSS_Qlee1.ExecSQL;
          end;

          sgingredientes.Rows[i].clear;
     end;
     ModuloBD.qSS_qlee1.sql.Clear;
     ModuloBD.qSS_qlee1.sql.Add('update cotizacion set total =' + inttostr(total)
     + ' where id_cotizacion = ' +  Cotizacion.Text );
     ModuloBD.qSS_qlee1.ExecSQL;
     modalresult:=1;

     sgingredientes.RowCount:=2;
     prov.Clear;
     nombre.Clear;
     Cotizacion.Clear;
     qSS_Qinserta.sql.Clear;
     qSS_qinserta.sql.Clear;
     qSS_qinserta.sql.Add('delete from cotizacion where id_proveedor is null');
     qSS_qinserta.ExecSQL;

     qSS_qprov.Filter:='';
     qSS_Qprov.close;
     qSS_Qinserta.close;
     qSS_Qartprov.close;
     qSS_Qartprov1.close;
     ModuloBD.qSS_Qlee1.close;
     qSS_Qlee.close;
     qSS_qart.close;


end;
procedure TFormCotizacion.CancelarClick(Sender: TObject);
var
coma:string;
i:integer;
begin

     coma:=char(39);

     prov.Clear;

     nombre.Clear;
     modalresult:=1;
     ModuloBD.qSS_qlee1.sql.Clear;
     ModuloBD.qSS_qlee1.sql.Add('Delete from cotizacion where id_cotizacion = '
     + Cotizacion.Text  );
     ModuloBD.qSS_qlee1.ExecSQL;
     ModuloBD.qSS_qlee1.sql.Clear;
     ModuloBD.qSS_qlee1.sql.Add('Delete from detalle_cotizacion where id_cotizacion = '
     + Cotizacion.Text  );
     ModuloBD.qSS_qlee1.ExecSQL;
     Cotizacion.Clear;
     for i:=1 to sgingredientes.rowcount -2 do
     begin
     sgingredientes.Rows[i].clear;
     end;
     sgingredientes.Rows[1].clear;
     qSS_qprov.Filter:='';
     sgingredientes.RowCount:=2;
     qSS_Qprov.close;
     qSS_Qinserta.close;
     qSS_Qartprov.close;
     qSS_Qartprov1.close;
     ModuloBD.qSS_Qlee1.close;
     qSS_Qlee.close;
     qSS_qart.close;
end;

procedure TFormCotizacion.BorrarClick(Sender: TObject);
begin
    sgingredientes.Rows[sgingredientes.Row].clear;
    sgingredientes.Col:=0;
end;

procedure TFormCotizacion.DuracionExit(Sender: TObject);
var
i,j,code:integer;
begin
        if Duracion.Date < date then
        begin
             showmessage('Fecha de duracion es menor que la fecha actual');
             Duracion.SetFocus;
             exit;
        end
        else
            SgIngredientes.SetFocus;
end;

procedure TFormCotizacion.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
     FormArticulo1.marca.Text:='0';
end;


procedure TFormCotizacion.Button1Click(Sender: TObject);
begin
Application.HelpJump('cotizacion');
end;

end.
