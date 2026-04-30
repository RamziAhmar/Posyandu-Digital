unit UDM;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MySQL,
  FireDAC.Phys.MySQLDef, FireDAC.VCLUI.Wait, Data.DB, FireDAC.Comp.Client,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt,
  FireDAC.Comp.DataSet;

type
  TDM = class(TDataModule)
    FDConnection: TFDConnection;
    QBalita: TFDQuery;
    QBalitaAction: TFDQuery;
    QBalitaPengukuran: TFDQuery;
    QUkur: TFDQuery;
    QLapPengunjungTotal: TFDQuery;
    QLapBalitaTotal: TFDQuery;
    QStunting: TFDQuery;
    QLakiLaki: TFDQuery;
    QPerempuan: TFDQuery;
    QTidakStunting: TFDQuery;
    QChartStunting: TFDQuery;
    QLogin: TFDQuery;
    QUser: TFDQuery;
    QUserAction: TFDQuery;
    FDLapPengunjung: TFDQuery;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DM: TDM;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
