unit UFrmFiltroProductoOrigen;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, StdCtrls, DBCtrls, ExtCtrls, ComCtrls;

type
  TFrmFiltroProductoOrigen = class(TForm)
    Button1: TButton;
    Q1: TQuery;
    DataSource1: TDataSource;
    DataSource2: TDataSource;
    Q2: TQuery;
    DataSource3: TDataSource;
    Q3: TQuery;
    RadioGroup1: TRadioGroup;
    chk_familia: TCheckBox;
    cbx_Familia: TDBLookupComboBox;
    DataSource4: TDataSource;
    Qfam: TQuery;
    RadioGroup2: TRadioGroup;
    rb_producto: TRadioButton;
    rb_Origen: TRadioButton;
    RadioGroup3: TRadioGroup;
    chk_producto: TCheckBox;
    cbx_producto: TDBLookupComboBox;
    DataSource5: TDataSource;
    Qprod: TQuery;
    Button2: TButton;
    GroupBox1: TGroupBox;
    chk_vendido: TCheckBox;
    GroupBox2: TGroupBox;
    rb_historica: TRadioButton;
    rb_online: TRadioButton;
    Bar: TProgressBar;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFiltroProductoOrigen: TFrmFiltroProductoOrigen;

implementation

uses UrptProductoOrigen;

{$R *.DFM}

procedure TFrmFiltroProductoOrigen.Button1Click(Sender: TObject);
var s,
    nombre_producto, id_producto, id_familia_del_producto, id_familia_requerida,
    Nombre_Familia_Requerida, id_grupo_mayor, id_familia_base,
    Nombre_Grupo_Mayor, Nombre_Familia_base, Registro, nombre_familia,
    filtro_fam, filtro_prod, filtro_vendido, orden:string;
begin

  if cbx_familia.Text = '' then begin
      ShowMessage('Debe seleccionar la familia');
      Exit;
  end;

  filtro_fam:='';
  If chk_familia.Checked then begin
    filtro_fam:=' AND id_familia='+IntToStr(cbx_familia.KeyValue)+' ';
  end;

  filtro_prod:='';
  If chk_producto.Checked then begin
    filtro_prod:=' AND id_producto='+IntToStr(cbx_producto.KeyValue)+' ';
  end;

  filtro_vendido:='';
  If chk_vendido.Checked then begin
    filtro_vendido:=' AND total > 0 ';
  end;                 

  orden:='';
  If rb_origen.Checked then
    orden:=' ORDER BY origen '
  else
    orden:=' ORDER BY producto ';


  Registro:= '';
  s:='delete from rptProductoOrigen';
  Q3.SQL.clear;
  Q3.sql.add(s);
  Q3.ExecSQL;

  s:= ' SELECT id_producto, descripcion, id_familia FROM producto '
     +' WHERE id_producto>=0 '+ filtro_fam + filtro_prod+' Order by id_producto';
  Q1.SQL.clear;
  Q1.sql.add(s);
  Q1.open;

  Bar.Max:=Q1.RecordCount * 2;
  Bar.Position:=0;

  While not Q1.eof do begin
    nombre_Producto:=Q1.fieldbyname('descripcion').asstring;
    id_producto:=Q1.fieldbyname('id_producto').asstring;

    id_familia_del_producto:=Q1.fieldbyname('id_familia').asstring;
    s:='SELECT descripcion, fambase, famreq FROM familia WHERE id_familia = '+ id_familia_del_producto;
    Q2.SQL.clear;
    Q2.sql.add(s);
    Q2.open;
    While not Q2.eof do begin
      id_familia_requerida:=trim(Q2.fieldbyname('famreq').asstring);

      If (trim(id_familia_requerida) <> '') and (trim(id_familia_requerida) <> '0') then begin
        s:='SELECT descripcion, fambase, famreq, id_grupomayor FROM familia WHERE id_familia = '+ id_familia_requerida;
        Q3.SQL.clear;
        Q3.sql.add(s);
        try
          Q3.open;
        except;
        end;
        Nombre_Familia_Requerida:=Q3.fieldbyname('descripcion').asstring + ' / ';
        id_grupo_mayor:=Q3.fieldbyname('id_grupomayor').asstring;
        id_familia_base:=Q3.fieldbyname('fambase').asstring;

        If trim(id_grupo_mayor)<>'' then begin
          s:='SELECT nombre FROM grupomayor WHERE id_grupomayor = '+ id_grupo_mayor;
          Q3.SQL.clear;
          Q3.sql.add(s);
          try
            Q3.open;
          except;
          end;
          Nombre_Grupo_Mayor:=Q3.fieldbyname('nombre').asstring + ' / ';
        end else
          Nombre_Grupo_Mayor:='SIN GRUPO MAYOR '+ ' / ';

        Nombre_Familia_base:='';
        If (trim(id_familia_base)<>'') and (trim(id_familia_base)<>'0') then begin
          s:='SELECT descripcion FROM familia WHERE id_familia = '+ id_familia_base;
          Q3.SQL.clear;
          Q3.sql.add(s);
          try
            Q3.open;
          except;
          end;
          Nombre_Familia_base:=Q3.fieldbyname('descripcion').asstring + ' / ';
        end;

        Registro:= Nombre_Grupo_Mayor + Nombre_Familia_Base + Nombre_Familia_Requerida + Nombre_producto;
        s:='INSERT into rptProductoOrigen (id_producto, producto, Origen) VALUES ('+id_producto+',"'+nombre_producto+'","'+Registro+'");';
        Q3.SQL.clear;
        Q3.sql.add(s);
        try
          Q3.ExecSQL;
        except;
        end;
      end
      ELSE
      begin
        nombre_familia:=trim(Q2.fieldbyname('descripcion').asstring)+ ' / ';
        id_familia_base:=Q2.fieldbyname('fambase').asstring;

        Nombre_Familia_base:='';
        id_grupo_mayor:='';
        If (trim(id_familia_base)<>'') and (trim(id_familia_base)<>'0') then begin
          s:='SELECT descripcion, fambase, famreq, id_grupomayor FROM familia WHERE id_familia = '+ id_familia_base;
          Q3.SQL.clear;
          Q3.sql.add(s);
          try
            Q3.open;
          except;
          end;
          If trim(Q3.fieldbyname('descripcion').asstring)<>'' then
            Nombre_Familia_Base:=Q3.fieldbyname('descripcion').asstring+ ' / ';

          
          id_grupo_mayor:=Q3.fieldbyname('id_grupomayor').asstring;
        end;


        If trim(id_grupo_mayor)<>'' then begin
          s:='SELECT nombre FROM grupomayor WHERE id_grupomayor = '+ id_grupo_mayor;
          Q3.SQL.clear;
          Q3.sql.add(s);
          try
            Q3.open;
          except;
          end;
          Nombre_Grupo_Mayor:=Q3.fieldbyname('nombre').asstring + ' / ';
        end else
          Nombre_Grupo_Mayor:='SIN GRUPO MAYOR '+ ' / ';

        Registro:= Nombre_Grupo_Mayor + Nombre_familia_Base + Nombre_Familia + Nombre_producto;
        s:='INSERT into rptProductoOrigen (id_producto, producto, Origen) VALUES ('+id_producto+',"'+nombre_producto+'","'+Registro+'");';
        Q3.SQL.clear;
        Q3.sql.add(s);
        try
          Q3.ExecSQL;
        except;
        end;
      end;

      Q2.next;
    end;

    Bar.StepIt;
    Q1.next;
  end;


  //------ LLENAR CANTIDADES Y TOTALES ---------------

  Q1.close;
  Q1.sql.clear;
  Q1.sql.add('SELECT id_producto FROM rptProductoOrigen');
  Q1.open;

  While not Q1.eof do begin
    If trim(Q1.fieldbyname('id_producto').asstring)<>'' then begin
      If rb_online.checked then
        s:='SELECT SUM(preciounit*cantidad) as total, sum(cantidad) as cantidad FROM pedido WHERE id_producto = '+ Q1.fieldbyname('id_producto').asstring
      else
        s:='SELECT SUM(preciounit*cantidad) as total, sum(cantidad) as cantidad FROM ventahist WHERE id_producto = '+ Q1.fieldbyname('id_producto').asstring;

      Q2.sql.clear;
      Q2.sql.add(s);
      Q2.open;

      If (trim(Q2.fieldbyname('cantidad').asstring)<>'') and (trim(Q2.fieldbyname('total').asstring)<>'') then begin
        s:=' UPDATE rptProductoOrigen '
          +' set cantidad='+Q2.fieldbyname('cantidad').asstring+', total='+Q2.fieldbyname('total').asstring
          +' WHERE id_producto= '+ Q1.fieldbyname('id_producto').asstring;
        Q3.sql.clear;
        Q3.sql.add(s);
        Q3.ExecSQL;
      end;
    end;

    Bar.StepIt;
    Q1.next;
  end;

  //--------------------------------------------------

  rptProductoOrigen.Qrpt.close;
  rptProductoOrigen.Qrpt.SQL.clear;
  rptProductoOrigen.Qrpt.SQL.add('SELECT id_producto, Origen, cantidad, total FROM rptProductoOrigen WHERE id_producto >= 0 '+filtro_vendido + Orden);
  rptProductoOrigen.Qrpt.open;
  rptProductoOrigen.ReporteProductoOrigen.Preview;

end;

procedure TFrmFiltroProductoOrigen.Button2Click(Sender: TObject);
begin
  close;
end;

end.
