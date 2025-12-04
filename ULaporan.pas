unit ULaporan;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, frxClass, frxDBSet;

type
  TFLaporan = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    BbOk: TBitBtn;
    BbBatal: TBitBtn;
    DtAwal: TDateTimePicker;
    DtAkhir: TDateTimePicker;
    Label1: TLabel;
    Label2: TLabel;
    CbBulanIni: TCheckBox;
    FrLaporan: TfrxReport;
    FrDSPengunjung: TfrxDBDataset;
    FrDSTotalBalita: TfrxDBDataset;
    FrDSStunting: TfrxDBDataset;
    FrDSTidakStunting: TfrxDBDataset;
    FrDsLakiLaki: TfrxDBDataset;
    FrDsPerempuan: TfrxDBDataset;
    procedure CbBulanIniClick(Sender: TObject);
    procedure BbOkClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FLaporan: TFLaporan;

implementation

{$R *.dfm}

uses UDM;

procedure TFLaporan.BbOkClick(Sender: TObject);
var
pAwal, pAkhir, Periode: String;
begin
  if CbBulanIni.Checked = False then
    begin
      pAwal := FormatDateTime('dd-mmmm-yyyy', DtAwal.Date);
      pAkhir := FormatDateTime('dd-mmmm-yyyy', DtAkhir.Date);
      Periode := pAwal + ' s/d ' + pAkhir;

      DM.QLapPengunjungTotal.Close;
      DM.QLapPengunjungTotal.ParamByName('awal').AsDate := DtAwal.Date;
      DM.QLapPengunjungTotal.ParamByName('akhir').AsDate := DtAkhir.Date;
      DM.QLapPengunjungTotal.Open;

      DM.QStunting.Close;
      DM.QStunting.ParamByName('awal').AsDate := DtAwal.Date;
      DM.QStunting.ParamByName('akhir').AsDate := DtAkhir.Date;
      DM.QStunting.Open;

      DM.QTidakStunting.Close;
      DM.QTidakStunting.ParamByName('awal').AsDate := DtAwal.Date;
      DM.QTidakStunting.ParamByName('akhir').AsDate := DtAkhir.Date;
      DM.QTidakStunting.Open;

      DM.QLakiLaki.Close;
      DM.QLakiLaki.ParamByName('awal').AsDate := DtAwal.Date;
      DM.QLakiLaki.ParamByName('akhir').AsDate := DtAkhir.Date;
      DM.QLakiLaki.Open;

      DM.QPerempuan.Close;
      DM.QPerempuan.ParamByName('awal').AsDate := DtAwal.Date;
      DM.QPerempuan.ParamByName('akhir').AsDate := DtAkhir.Date;
      DM.QPerempuan.Open;
    end
  else
    begin
      Periode := FormatDateTime('mmmm-yyyy', Now);
      DM.QLapPengunjungTotal.Close;
      DM.QLapPengunjungTotal.SQL.Text := 'SELECT COUNT(*) FROM pengukuran WHERE YEAR(tanggal_ukur) = YEAR(CURDATE()) AND MONTH(tanggal_ukur) = MONTH(CURDATE());';
      DM.QLapPengunjungTotal.Open;
    end;


  FrLaporan.Variables['Periode'] := QuotedStr(Periode);
  FrLaporan.ShowReport;
end;

procedure TFLaporan.CbBulanIniClick(Sender: TObject);
begin
  if CbBulanIni.Checked = true then
    begin
      DtAwal.Enabled := false;
      dtAkhir.Enabled := false;
    end
  else
    begin
      DtAwal.Enabled := true;
      dtAkhir.Enabled := true;
    end;
end;

end.
