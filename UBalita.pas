unit UBalita;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Data.DB,
  Vcl.Buttons, Vcl.Grids, Vcl.DBGrids, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TFBalita = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    DBGrid1: TDBGrid;
    BbRefresh: TBitBtn;
    DSBalita: TDataSource;
    BbTambah: TBitBtn;
    Hapus: TBitBtn;
    BbEdit: TBitBtn;
    BitBtn1: TBitBtn;
    Panel5: TPanel;
    Label1: TLabel;
    EdCari: TEdit;
    BbDetail: TBitBtn;
    BbCari: TBitBtn;
    BbReset: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure WidthAdjustment;
    procedure Refresh;
    procedure BbEditClick(Sender: TObject);
    procedure HapusClick(Sender: TObject);
    procedure BbTambahClick(Sender: TObject);
    procedure BbRefreshClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BbDetailClick(Sender: TObject);
    procedure BbCariClick(Sender: TObject);
    procedure BbResetClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FBalita: TFBalita;

implementation

{$R *.dfm}

uses UMainMenu, UDM, UBalitaForm, UBalitaDetail, UBalitaUkur;

procedure TFBalita.BbCariClick(Sender: TObject);
begin
  if EdCari.Text = '' then
    begin
      Refresh;
    end;

  DM.QBalita.Close;
  DM.QBalita.SQL.Add('WHERE nama LIKE :search');
  DM.QBalita.ParamByName('search').AsString := EdCari.Text + '%';
  DM.QBalita.Open;

  BbCari.Visible := False;
  BbReset.Visible := True;
end;

procedure TFBalita.BbDetailClick(Sender: TObject);
var
idBalita: Integer;
nama, umur, tanggalLahir, jenisKelamin, namaIbu, terdaftar, Jk: String;
begin
  if DM.QBalita.Eof or DM.QBalita.Bof then
    begin
      ShowMessage('Tidak ada data balita yang dipilih');
      Exit;
    end;

  idBalita := DM.QBalita.FieldByName('id_balita').AsInteger;
  nama := DM.QBalita.FieldByName('nama').AsString;
  umur := DM.QBalita.FieldByName('umur').AsString;
  tanggalLahir := DM.QBalita.FieldByName('tanggal_lahir').AsString;
  jenisKelamin := DM.QBalita.FieldByName('jenis_kelamin').AsString;
  if jenisKelamin = 'L' then
    Jk := 'Laki-laki'
  else
    Jk := 'Perempuan';
  namaIbu := DM.QBalita.FieldByName('nama_ibu').AsString;
  terdaftar := DM.QBalita.FieldByName('created_at').AsString;

  FBalitaDetail.Caption := 'Detail Balita ' + nama;
  FBalitaDetail.LeNama.Text := nama;
  FBalitaDetail.LeNamaIbu.Text := namaIbu;
  FBalitaDetail.LeUmur.Text := umur + ' bulan';
  FBalitaDetail.LeTanggalLahir.Text := tanggalLahir;
  FBalitaDetail.LeJenisKelamin.Text := Jk;
  FBalitaDetail.LeTerdaftar.Text := terdaftar;

  DM.QBalitaPengukuran.Close;
  DM.QBalitaPengukuran.ParamByName('id_balita').AsInteger := idBalita;
  DM.QBalitaPengukuran.Open;

  FBalitaDetail.ShowModal;
end;

procedure TFBalita.BbEditClick(Sender: TObject);
var
idBalita: integer;
namaBalita: String;
begin
  if DM.QBalita.Eof or DM.QBalita.Bof then
    begin
      ShowMessage('Tidak ada data balita yang dipilih');
      Exit;
    end;

  namaBalita := DM.QBalita.FieldByName('nama').AsString;

  FBalitaForm.BbSimpan.Visible := False;
  FBalitaForm.BbEdit.Visible := True;
  FBalitaForm.EdNama.Text := namaBalita;
  FBalitaForm.EdNamaIbu.Text := DM.QBalita.FieldByName('nama_ibu').AsString;
  FBalitaForm.DpTanggalLahir.Date := DM.QBalita.FieldByName('tanggal_lahir').AsDateTime;

  if DM.QBalita.FieldByName('jenis_kelamin').AsString = 'L' then
    FBalitaForm.RgJenisKelamin.ItemIndex := 0
  else
    FBalitaForm.RgJenisKelamin.ItemIndex := 1;

  FBalitaForm.Caption := 'Formulir Edit Balita ' + namaBalita;
  FBalitaForm.Panel1.Caption := 'Formulir Edit Data Balita ' + namaBalita;
  FBalitaForm.ShowModal;
end;

procedure TFBalita.BbTambahClick(Sender: TObject);
begin
  FBalitaForm.Caption := 'Formulir Tambah Balita';
  FBalitaForm.Panel1.Caption := 'Formulir Tambah Data Balita';
  FBalitaForm.EdNama.Text := '';
  FBalitaForm.EdNamaIbu.Text := '';
  FBalitaForm.BbSimpan.Visible := True;
  FBalitaForm.BbEdit.Visible := False;
  FBalitaForm.ShowModal;
end;

procedure TFBalita.BitBtn1Click(Sender: TObject);
var
idBalita, umurBulan, statusStunting: Integer;
namaBalita: String;
begin
  if DM.QBalita.Eof or DM.QBalita.Bof then
    begin
      ShowMessage('Tidak ada data balita yang dipilih');
      Exit;
    end;

  namaBalita := DM.QBalita.FieldByName('nama').AsString;

  FBalitaUkur.PNamaBalita.Caption := namaBalita;
  FBalitaUkur.LeBB.Text := '';
  FBalitaUkur.LeTB.Text := '';
  FBalitaUkur.LeLiLa.Text := '';
  FBalitaUkur.ShowModal;
end;

procedure TFBalita.BbRefreshClick(Sender: TObject);
begin
  Refresh;
end;

procedure TFBalita.BbResetClick(Sender: TObject);
begin
  Refresh;
  EdCari.Text := '';
  EdCari.SetFocus;

  BbReset.Visible := False;
  BbCari.Visible := True;
end;

procedure TFBalita.FormShow(Sender: TObject);
begin
 WidthAdjustment;
end;

procedure TFBalita.HapusClick(Sender: TObject);
var
idBalita: integer;
namaBalita, balita: string;

begin
  if DM.QBalita.Eof or DM.QBalita.Bof then
    begin
      ShowMessage('Tidak ada data balita yang dipilih');
      Exit;
    end;

  try
    idBalita := DM.QBalita.FieldByName('id_balita').AsInteger;
    namaBalita := DM.QBalita.FieldByName('nama').AsString;

    if MessageDlg('Anda yakin ingin menghapus balita: ' + namaBalita + '?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      begin
        DM.QBalitaAction.Active := false;
        try
          DM.QBalitaAction.SQL.Clear;
          DM.QBalitaAction.SQL.Text := 'DELETE FROM balita WHERE id_balita = :idBalita';
          DM.QBalitaAction.ParamByName('idBalita').Value := idBalita;
          DM.QBalitaAction.ExecSQL;

          ShowMessage('Data berhasil dihapus');
          WidthAdjustment;
        finally
          Refresh;
        end;
      end;

  Except
    on E: Exception do
      begin
        ShowMessage('Error saat menghaput data: ' + E.Message);

        if not DM.QBalita.Active then
          begin
            Refresh;
          end;
      end;

  end;

end;

procedure TFBalita.Refresh;
begin
  DM.QBalita.Close;
  DM.QBalita.SQL.Text := 'SELECT id_balita, nama, PERIOD_DIFF(DATE_FORMAT(NOW(), "%Y%m"), DATE_FORMAT(tanggal_lahir, "%Y%m")) as umur, tanggal_lahir, jenis_kelamin, nama_ibu, created_at, updated_at FROM balita';
  DM.QBalita.Open;
  WidthAdjustment;
end;

procedure TFBalita.WidthAdjustment;
var
  I: Integer;
begin
  for I := 0 to 7 do
    begin
      DBGrid1.Columns[i].Title.Alignment := taCenter;
      DBGrid1.Columns[i].Title.Font.Style := DBGrid1.Columns[i].Title.Font.Style + [fsBold];
    end;

  DM.QBalita.Active := true;
  DBGrid1.Columns[0].Alignment := taLeftJustify;
  DBGrid1.Columns[1].Width := 200;
  DBGrid1.Columns[4].Width := 100;
  DBGrid1.Columns[4].Alignment := taCenter;
  DBGrid1.Columns[5].Width := 200;
end;

end.
