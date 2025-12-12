unit UUserForm;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  Vcl.WinXPickers, System.Hash;

type
  TFUserForm = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    EdNama: TEdit;
    Panel2: TPanel;
    BbSimpan: TBitBtn;
    BbBatal: TBitBtn;
    BbEdit: TBitBtn;
    Panel1: TPanel;
    Label3: TLabel;
    Label4: TLabel;
    EdUsername: TEdit;
    Label5: TLabel;
    Label6: TLabel;
    EdPassword: TEdit;
    Label7: TLabel;
    Label8: TLabel;
    EdKonfirmPassword: TEdit;
    RgRole: TRadioGroup;
    procedure BbEditClick(Sender: TObject);
    procedure BbSimpanClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FUserForm: TFUserForm;

implementation

{$R *.dfm}

uses UDM, UUser;

procedure TFUserForm.BbEditClick(Sender: TObject);
var
nama, username, password, konfirmasiPassword, role: String;
id: Integer;
begin
  nama := EdNama.Text;
  if RgRole.ItemIndex = 0 then
    role := 'admin'
  else
    role := 'kader';
  username := EdUsername.Text;
  password := EdPassword.Text;
  konfirmasiPassword := EdKonfirmPassword.Text;
  id := DM.QUser.FieldByName('id').AsInteger;
  if EdPassword.Text = EdKonfirmPassword.Text then
    try
      DM.QUserAction.SQL.Clear;
      DM.QUserAction.SQL.Text := 'UPDATE users SET nama = :nama, username = :username, password = :password , role = :role, updated_at = :updated_at WHERE id = :id;';
      DM.QUserAction.ParamByName('id').AsInteger := id;
      DM.QUserAction.ParamByName('nama').AsString := nama;
      DM.QUserAction.ParamByName('password').AsString := THashMD5.GetHashString(password);
      DM.QUserAction.ParamByName('username').AsString := username;
      DM.QUserAction.ParamByName('role').AsString := role;
      DM.QUserAction.ParamByName('updated_at').AsDateTime := Now;
      DM.QUserAction.ExecSQL;

      FUser.Refresh;
      ShowMessage('Data Balita ' + nama + ' berhasil diubah!');
    except
      on E: Exception do
        ShowMessage('Gagal mengedit user, Error:' + E.Message);
    end
  else
    ShowMessage('Password dan Konfirmasi Password tidak sesuai!');
end;

procedure TFUserForm.BbSimpanClick(Sender: TObject);
var
nama, username, password, konfirmasiPassword, role: String;
id: Integer;
begin
  nama := EdNama.Text;
  if RgRole.ItemIndex = 0 then
    role := 'admin'
  else
    role := 'kader';
  username := EdUsername.Text;
  password := EdPassword.Text;
  konfirmasiPassword := EdKonfirmPassword.Text;
  id := DM.QUser.FieldByName('id').AsInteger;
  if EdPassword.Text = EdKonfirmPassword.Text then
    try
      DM.QUserAction.SQL.Clear;
      DM.QUserAction.SQL.Text := 'INSERT INTO users (nama, username, password , role) VALUES (:nama, :username, :password, :role)';
      DM.QUserAction.ParamByName('nama').AsString := nama;
      DM.QUserAction.ParamByName('password').AsString := THashMD5.GetHashString(password);
      DM.QUserAction.ParamByName('username').AsString := username;
      DM.QUserAction.ParamByName('role').AsString := role;
      DM.QUserAction.ExecSQL;

      FUser.Refresh;
      ShowMessage('Data Balita ' + nama + ' berhasil ditambah!');
    except
      on E: Exception do
        ShowMessage('Gagal menambahkan user, Error:' + E.Message);
    end
  else
    ShowMessage('Password dan Konfirmasi Password tidak sesuai!');
end;

end.
