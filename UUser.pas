unit UUser;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls;

type
  TFUser = class(TForm)
    Panel1: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    BbRefresh: TBitBtn;
    BbTambah: TBitBtn;
    Hapus: TBitBtn;
    BbEdit: TBitBtn;
    Panel5: TPanel;
    Label1: TLabel;
    EdCari: TEdit;
    BbCari: TBitBtn;
    BbReset: TBitBtn;
    DBGrid1: TDBGrid;
    DSUser: TDataSource;
    procedure WidtAdjusment;
    procedure BbRefreshClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Refresh;
    procedure BbCariClick(Sender: TObject);
    procedure BbResetClick(Sender: TObject);
    procedure BbTambahClick(Sender: TObject);
    procedure BbEditClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FUser: TFUser;

implementation

{$R *.dfm}

uses UDM, UUserForm;

procedure TFUser.BbCariClick(Sender: TObject);
begin
  if EdCari.Text = '' then
    begin
      Refresh;
    end;

  DM.QUser.Close;
  DM.QUser.SQL.Add('WHERE nama LIKE :search');
  DM.QUser.ParamByName('search').AsString := EdCari.Text + '%';
  DM.QUser.Open;

  BbCari.Visible := False;
  BbReset.Visible := True;
end;

procedure TFUser.BbEditClick(Sender: TObject);
var
id: integer;
namaUser: String;
begin
  if DM.QUser.Eof or DM.QUser.Bof then
    begin
      ShowMessage('Tidak ada data user yang dipilih');
      Exit;
    end;

  namaUser := DM.QUser.FieldByName('nama').AsString;

  FUserForm.BbSimpan.Visible := False;
  FUserForm.BbEdit.Visible := True;
  FUserForm.EdNama.Text := namaUser;
  FUserForm.EdUsername.Text := DM.QUser.FieldByName('username').AsString;
  FUserForm.EdNama.Text := DM.QUser.FieldByName('nama').AsString;

  if DM.QUser.FieldByName('role').AsString = 'admin' then
    FUserForm.RgRole.ItemIndex := 0
  else
    FUserForm.RgRole.ItemIndex := 1;

  FUserForm.Caption := 'Formulir Edit User ' + namaUser;
  FUserForm.Panel1.Caption := 'Formulir Edit Data User ' + namaUser;
  FUserForm.EdPassword.Visible := false;
  FUserForm.EdKonfirmPassword.Visible := false;
  FUserForm.ShowModal;
end;

procedure TFUser.BbRefreshClick(Sender: TObject);
begin
  Refresh;
end;

procedure TFUser.BbResetClick(Sender: TObject);
begin
  Refresh;
  EdCari.Text := '';
  EdCari.SetFocus;

  BbReset.Visible := False;
  BbCari.Visible := True;
end;

procedure TFUser.BbTambahClick(Sender: TObject);
begin
  FUserForm.Caption := 'Formulir Tambah User';
  FUserForm.Panel1.Caption := 'Formulir Tambah Data User';
  FUserForm.EdNama.Text := '';
  FUserForm.EdUsername.Text := '';
  FUserForm.EdPassword.Text := '';
  FUserForm.EdKonfirmPassword.Text := '';
  FUserForm.RgRole.ItemIndex := 0;
  FUserForm.BbSimpan.Visible := True;
  FUserForm.BbEdit.Visible := False;
  FUserForm.ShowModal;
end;

procedure TFUser.FormShow(Sender: TObject);
begin
  WidtAdjusment
end;

procedure TFUser.Refresh;
begin
  DM.QUser.Close;
  DM.QUser.SQL.Text := 'SELECT id, nama, username, role FROM users ';
  DM.QUser.Open;
  WidtAdjusment;
end;

procedure TFUser.WidtAdjusment;
var
  I: Integer;
begin
  for I := 0 to 3 do
    begin
      DBGrid1.Columns[i].Title.Alignment := taCenter;
      DBGrid1.Columns[i].Title.Font.Style := DBGrid1.Columns[i].Title.Font.Style + [fsBold];
    end;

  DM.QUser.Active := true;
  DBGrid1.Columns[0].Alignment := taLeftJustify;
  DBGrid1.Columns[1].Width := 400;
  DBGrid1.Columns[2].Width := 400;
  DBGrid1.Columns[3].Width := 400;
end;

end.
