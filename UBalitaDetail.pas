unit UBalitaDetail;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Data.DB, Vcl.Grids,
  Vcl.DBGrids, Vcl.StdCtrls;

type
  TFBalitaDetail = class(TForm)
    Panel1: TPanel;
    DBGrid1: TDBGrid;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    LeNama: TLabeledEdit;
    LeNamaIbu: TLabeledEdit;
    LeUmur: TLabeledEdit;
    LeTanggalLahir: TLabeledEdit;
    LeJenisKelamin: TLabeledEdit;
    LeTerdaftar: TLabeledEdit;
    EdCari: TEdit;
    Label1: TLabel;
    DSPengukuran: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FBalitaDetail: TFBalitaDetail;

implementation

{$R *.dfm}

uses UDM;

end.
