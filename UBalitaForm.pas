unit UBalitaForm;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.WinXPickers, Vcl.ExtCtrls,
  Vcl.StdCtrls, Vcl.Buttons;

type
  TFBalitaForm = class(TForm)
    Label1: TLabel;
    EdNama: TEdit;
    Label2: TLabel;
    Panel1: TPanel;
    Label3: TLabel;
    Label4: TLabel;
    DpTanggalLahir: TDatePicker;
    RgJenisKelamin: TRadioGroup;
    Label5: TLabel;
    EdNamaIbu: TEdit;
    Label6: TLabel;
    Panel2: TPanel;
    BbSimpan: TBitBtn;
    BbBatal: TBitBtn;
    BbEdit: TBitBtn;
    procedure BbSimpanClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BbBatalClick(Sender: TObject);
    procedure BbEditClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FBalitaForm: TFBalitaForm;

implementation

{$R *.dfm}

uses UDM, UBalita;

procedure TFBalitaForm.BbBatalClick(Sender: TObject);
begin
Self.CloseModal;
end;

procedure TFBalitaForm.BbEditClick(Sender: TObject);
var
nama, tanggalLahir, jenisKelamin, namaIbu: String;
idBalita: Integer;
begin
  nama := EdNama.Text;
  if RgJenisKelamin.ItemIndex = 0 then
    jenisKelamin := 'L'
  else
    jenisKelamin := 'P';
  namaIbu := EdNamaIbu.Text;
  idBalita := DM.QBalita.FieldByName('id_balita').AsInteger;

  try
    DM.QBalitaAction.SQL.Clear;
    DM.QBalitaAction.SQL.Text := 'UPDATE balita SET nama = :nama, tanggal_lahir = :tanggal_lahir, jenis_kelamin = :jenis_kelamin, nama_ibu = :nama_ibu, updated_at = :updated_at WHERE id_balita = :id_balita';
    DM.QBalitaAction.ParamByName('id_balita').AsInteger := idBalita;
    DM.QBalitaAction.ParamByName('nama').AsString := nama;
    DM.QBalitaAction.ParamByName('tanggal_lahir').AsDate := DpTanggalLahir.Date;
    DM.QBalitaAction.ParamByName('jenis_kelamin').AsString := jenisKelamin;
    DM.QBalitaAction.ParamByName('nama_ibu').AsString := namaIbu;
    DM.QBalitaAction.ParamByName('updated_at').AsDateTime := Now;
    DM.QBalitaAction.ExecSQL;

    FBalita.Refresh;
    ShowMessage('Data Balita ' + nama + ' berhasil diubah!');
  except
    on E: Exception do
      ShowMessage('Gagal menambahkan balita, Error:' + E.Message);
  end;
end;

procedure TFBalitaForm.BbSimpanClick(Sender: TObject);
var
nama, tanggalLahir, jenisKelamin, namaIbu: String;
begin
  nama := EdNama.Text;
  if RgJenisKelamin.ItemIndex = 0 then
    jenisKelamin := 'L'
  else
    jenisKelamin := 'P';
  namaIbu := EdNamaIbu.Text;

  try
    DM.QBalitaAction.SQL.Clear;
    DM.QBalitaAction.SQL.Text := 'INSERT INTO balita (nama,tanggal_lahir,jenis_kelamin,nama_ibu) VALUES (:nama,:tanggal_lahir,:jenis_kelamin,:nama_ibu)';
    DM.QBalitaAction.ParamByName('nama').AsString := nama;
    DM.QBalitaAction.ParamByName('tanggal_lahir').AsDate := DpTanggalLahir.Date;
    DM.QBalitaAction.ParamByName('jenis_kelamin').AsString := jenisKelamin;
    DM.QBalitaAction.ParamByName('nama_ibu').AsString := namaIbu;
    DM.QBalitaAction.ExecSQL;
    ShowMessage('Balita berhasil di tambahkan!');
    DM.QBalita.SQL.Clear;
    DM.QBalita.SQL.Add('SELECT * FROM balita');
    DM.QBalita.Open;
    FBalita.WidthAdjustment;
  except
    on E: Exception do
      ShowMessage('Gagal menambahkan balita, Error:' + E.Message);
  end;
end;

procedure TFBalitaForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  EdNama.Text := '';
  EdNama.SetFocus;
  EdNamaIbu.Text := '';

end;

end.
