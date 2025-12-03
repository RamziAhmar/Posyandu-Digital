unit UBalitaUkur;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Buttons;

type
  TFBalitaUkur = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    PNamaBalita: TPanel;
    LeBB: TLabeledEdit;
    Label1: TLabel;
    LeTB: TLabeledEdit;
    Label2: TLabel;
    LeLiLa: TLabeledEdit;
    Label3: TLabel;
    RgStunting: TRadioGroup;
    BtSimpan: TBitBtn;
    BtBatal: TBitBtn;
    procedure BtSimpanClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FBalitaUkur: TFBalitaUkur;

implementation

{$R *.dfm}

uses UDM, UBalita;

procedure TFBalitaUkur.BtSimpanClick(Sender: TObject);
var
idBalita, umurBulan: Integer;
BbKg, TbCm, LiLaCm: Double;
namaBalita: String;
begin
  idBalita := DM.QBalita.FieldByName('id_balita').AsInteger;
  namaBalita := DM.QBalita.FieldByName('nama').AsString;
  umurBulan := DM.QBalita.FieldByName('umur').AsInteger;
  BbKg := StrToFloat(LeBB.Text);
  TbCm := StrToFloat(LeTB.Text);
  LiLaCm := StrToFloat(LeLiLa.Text);

    try
      DM.QUkur.SQL.Clear;
      DM.QUkur.SQL.Text := 'INSERT INTO pengukuran (id_balita, id_user, tanggal_ukur, umur_bulan, bb_kg, tb_cm, lila_cm, status_stunting) VALUES (:id_balita, :id_user, :tanggal_ukur, :umur_bulan, :bb_kg, :tb_cm, :lila_cm, :status_stunting)';
      DM.QUkur.ParamByName('id_balita').AsInteger := idBalita;
      DM.QUkur.ParamByName('id_user').AsInteger := 2;
      DM.QUkur.ParamByName('tanggal_ukur').AsDate := Now;
      DM.QUkur.ParamByName('umur_bulan').AsInteger := umurBulan;
      DM.QUkur.ParamByName('bb_kg').AsFloat := BbKg;
      DM.QUkur.ParamByName('tb_cm').AsFloat := TbCm;
      DM.QUkur.ParamByName('lila_cm').AsFloat := LiLaCm;
      DM.QUkur.ParamByName('status_stunting').AsInteger := RgStunting.ItemIndex;

      DM.QUkur.ExecSQL;
      FBalita.Refresh;
      ShowMessage('Balita ' + namaBalita + ' berhasil Diukur!');
    finally

    end;


end;

end.
