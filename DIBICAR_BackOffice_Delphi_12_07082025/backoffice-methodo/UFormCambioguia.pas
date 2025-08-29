unit UFormCambioguia;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, shared,
  Db,  StdCtrls, Data.Win.ADODB;

type
  TFormCambioguia = class(TForm)
    GroupBox1: TGroupBox;
    Articulo: TLabel;
    Prov: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Pinicial: TEdit;
    CInicial: TEdit;
    Unidad: TEdit;
    Pfinal: TEdit;
    Cfinal: TEdit;
    BAceptar: TButton;
    BCancelar: TButton;
    Button1: TButton;
    qSS_Qbusca: TADOQuery;
    qSS_Qlee: TADOQuery;
    qSS_Qleeid_proveedor: TAutoIncField;
    qSS_QleeRUT: TIntegerField;
    qSS_QleeDV: TWideStringField;
    qSS_QleeNOMBRE: TWideStringField;
    qSS_QleeGIRO: TWideStringField;
    qSS_QleeDIRECCION: TWideStringField;
    qSS_QleeCOMUNA: TWideStringField;
    qSS_QleeCIUDAD: TWideStringField;
    qSS_QleeTELEFONO_OP1: TWideStringField;
    qSS_QleeTELEFONO_OP2: TWideStringField;
    qSS_QleeFECHA_INGRESO: TWideStringField;
    qSS_QleeFECHA_MOD: TDateField;
    qSS_Qleeid_local: TIntegerField;
    qSS_QleeSUBIDA_CLOUD: TIntegerField;
    qSS_QbuscaID_MODIFICA: TIntegerField;
    qSS_QbuscaID_GUIA: TIntegerField;
    qSS_QbuscaID_PROVEEDOR: TIntegerField;
    qSS_QbuscaID_ARTICULO: TIntegerField;
    qSS_QbuscaGUI_ID_GUIA: TIntegerField;
    qSS_QbuscaNOMBRE: TWideStringField;
    qSS_QbuscaPINICIAL: TWideStringField;
    qSS_QbuscaPFINAL: TWideStringField;
    qSS_QbuscaCINICIAL: TWideStringField;
    qSS_QbuscaCFINAL: TWideStringField;
    qSS_QbuscaUCOMPRA: TWideStringField;
    qSS_QbuscaMARCA: TIntegerField;
    qSS_QbuscaFECHA: TWideStringField;
    procedure BCancelarClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure BAceptarClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure PfinalExit(Sender: TObject);
    procedure CfinalExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormCambioguia: TFormCambioguia;

implementation

uses UFormEdGuia, DmBD;

{$R *.DFM}

procedure TFormCambioguia.BCancelarClick(Sender: TObject);
begin
     Modalresult:=1;
     ModuloBD.qSS_QInserta.close;
     qSS_Qlee.close;
     qSS_Qbusca.close;
end;

procedure TFormCambioguia.FormActivate(Sender: TObject);
begin
     qSS_Qlee.SQL.Clear;
     qSS_qlee.sql.Add('Select * from proveedor where id_proveedor='
     + FormEdGuia.qSS_QguiaId_proveedor.AsString );
     qSS_qlee.open;
     articulo.Caption:= FormEdGuia.qSS_Qguianombre.AsString;
     prov.Caption:= 'Proveedor ' + qSS_QleeNombre.AsString;
     qSS_qbusca.close;
     qSS_qbusca.parameters[0].Value:=FormEdGuia.qSS_QguiaId_articulo.AsInteger;
     qSS_qbusca.parameters[1].Value:=FormEdGuia.qSS_Qguiaid_guia.AsInteger;
     qSS_qbusca.parameters[2].Value:=FormEdGuia.qSS_QguiaId_proveedor.AsInteger;
     qSS_qbusca.open;
     if qSS_qbusca.RecordCount > 0 then
     begin
          qSS_qbusca.Last;
          pinicial.Text:=qSS_Qbuscapfinal.AsString;
          Pfinal.Text:=qSS_Qbuscapfinal.AsString;
          cinicial.Text:=qSS_Qbuscacfinal.AsString;
          cfinal.Text:=qSS_Qbuscacfinal.AsString;
          pinicial.Enabled:=false;
          cinicial.Enabled:=false;
     end
     else
     begin
          Pinicial.Text:= FormEdGuia.qSS_QguiaPrecio.AsString;
          pinicial.Enabled:=false;
          cinicial.Text:=FormEdGuia.qSS_QguiaCantidad.AsString;
          cinicial.Enabled:=false;
          Pfinal.Text:=FormEdGuia.qSS_QguiaPrecio.AsString;
          cfinal.Text:=FormEdGuia.qSS_QguiaCantidad.AsString;
     end;

     unidad.Text:=FormEdGuia.qSS_QguiaUnidad.AsString;
     unidad.Enabled:=false;

end;

procedure TFormCambioguia.BAceptarClick(Sender: TObject);
var
coma,EUnidad,id_bodega,s,invxcompra:string;
i,code:integer;
Can,Prec:Real;
begin
       Coma:=char(39);
       if cfinal.Text = '0' then
       begin
            cfinal.Text:= cinicial.Text;
       end;
       if cfinal.Text='' then
       begin
          cfinal.Text:=cinicial.Text;
       end;

       if (StrToFloat(Cfinal.Text) = StrToFloat(CInicial.Text))
       and (StrTofloat(Pfinal.Text)=StrToFloat(Pinicial.Text)) then
       begin
            ModalResult:=1;
            exit;
       end;
        Val(Cfinal.Text,Can,Code);
       if (Code <> 0) or (Can<0) then
        begin
          ShowMessage('Ingrese Sólo Números en Cantidad, mayores que cero');
          Cfinal.Text:=CInicial.Text;
          Cfinal.SetFocus;
        end
       else
        begin
           Val(Pfinal.Text,Prec,Code);
           if (Code <> 0) or (Prec<0) then
            begin
              ShowMessage('Ingrese Sólo Números en Precio, mayores que cero');
              Pfinal.Text:=PInicial.Text;
              Pfinal.SetFocus;
            end
           else
             begin
                 Coma:=char(39);
                 ModuloBD.qSS_qinserta.sql.Clear;
                 ModuloBD.qSS_Qinserta.sql.Add('Insert into Modguia(id_Guia,Id_proveedor,'
                 + 'id_articulo,nombre,Pinicial,pfinal,cinicial,cfinal,ucompra,fecha) values('
                 +  FormEdGuia.qSS_Qguiaid_guia.Text  + ','
                 + FormEdGuia.qSS_QguiaId_proveedor.AsString           + ','
                 + FormEdGuia.qSS_QguiaId_articulo.AsString          + ','
                 + coma + FormEdGuia.qSS_Qguianombre.AsString + coma + ','
                 + coma + Pinicial.Text                   + coma + ','
                 + coma + Pfinal.Text                     + coma + ','
                 + coma + Cinicial.Text                   + coma + ','
                 + coma + Cfinal.Text                     + coma + ','
                 + coma + unidad.Text                     + coma + ','
                 + coma + datetostr(date)                 + coma + ')');
                 ModuloBD.qSS_qinserta.ExecSQL;
                 ModuloBD.qSS_qinserta.sql.Clear;
                 ModuloBD.qSS_Qinserta.sql.Add('update guia set estado = '+ coma + 'M' + coma
                 + ' where id_guia = ' + FormEdGuia.qSS_Qguiaid_guia.AsString);
                 ModuloBD.qSS_qinserta.ExecSQL;

                 s:='Select id_bodega from articulo where id_articulo ='+ formedguia.qSS_QguiaId_articulo.AsString;
                 PQueryADO(modulobd.qSS,s,'o','Actualizando StockBodega (Modulo Cambio Guia):');
                 id_bodega:=modulobd.qSS.fieldbyname('id_bodega').asstring;

                 s:='Select invxcompra from conversion_unid where id_articulo ='+ formedguia.qSS_QguiaId_articulo.AsString;
                 PQueryADO(modulobd.qSS,s,'o','Actualizando StockBodega (Modulo Cambio Guia):');
                 invxcompra:=modulobd.qSS.fieldbyname('invxcompra').asstring;

                 ModuloBD.qSS_qinserta.sql.Clear;
                 ModuloBD.qSS_qinserta.sql.Add('Update stock_bodega set cantidad = cantidad + (('
                 + CFinal.Text  + ' - ' + cInicial.Text + ') * '+invxcompra+')'
                 + ' where id_articulo =' + formedguia.qSS_QguiaId_articulo.AsString
                 + ' and id_bodega='+id_bodega);
                 ModuloBD.qSS_qinserta.ExecSQL;


                 formedguia.qSS_Qguia.close;
                 formedguia.qSS_Qguia.Open;
                 FormEdGuia.qSS_Qmod.close;
                 FormEdGuia.qSS_Qmod.open;
                 Pfinal.Clear;
                 Cfinal.Clear;
                 modalresult:=1;
                 ModuloBD.qSS_QInserta.close;
                 qSS_Qlee.close;
                 qSS_Qbusca.close;
             end;
        end;
end;

procedure TFormCambioguia.Button1Click(Sender: TObject);
begin
Application.HelpJump('guia_despacho');
end;

procedure TFormCambioguia.PfinalExit(Sender: TObject);
var
Code:Integer;
i:real;
begin
   if (Pfinal.Text<>'') then
    begin
       Val(Pfinal.Text,i,Code);
       if (Code = 0) and (Pfinal.Text<>'') then
        begin
           if (i < 0) then
             begin
               ShowMessage('Ingrese Números Mayores que Cero');
               Pfinal.Text:='';
               Pfinal.SetFocus;
             end;
        end
       else
        if (Code <> 0) and (Pfinal.Text<>'') then
         begin
           ShowMessage('Ingrese Sólo Números, y Sin coma');
           Pfinal.Clear;
           Pfinal.SetFocus;
         end;
    end;
end;

procedure TFormCambioguia.CfinalExit(Sender: TObject);
var
Code:Integer;
i:real;
begin
   if (Cfinal.Text<>'') then
    begin
       Val(Cfinal.Text,i,Code);
       if (Code = 0) and (Cfinal.Text<>'') then
        begin
           if (i < 0) then
             begin
               ShowMessage('Ingrese Números Mayores que Cero');
               Cfinal.Text:='';
               Cfinal.SetFocus;
             end;
        end
       else
        if (Code <> 0) and (Cfinal.Text<>'') then
         begin
           ShowMessage('Ingrese Sólo Números, y Sin coma');
           Cfinal.Clear;
           Cfinal.SetFocus;
         end;
    end;
end;


end.
