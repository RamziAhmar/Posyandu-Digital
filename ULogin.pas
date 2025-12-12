unit ULogin;

interface

uses
  Winapi.Windows, Winapi.Messages, System.Hash, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  Vcl.Imaging.pngimage;

type
  TFLogin = class(TForm)
    Panel1: TPanel;
    Image1: TImage;
    Label1: TLabel;
    LeUsername: TLabeledEdit;
    LePassword: TLabeledEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure SpeedButton1Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FLogin: TFLogin;

implementation

{$R *.dfm}

uses UDM, USession, UMainMenu;

procedure TFLogin.BitBtn1Click(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TFLogin.BitBtn2Click(Sender: TObject);
begin
DM.QLogin.Close;
  DM.QLogin.SQL.Text :=
    'SELECT id, username, role '+
    'FROM users WHERE username = :u AND password = :p';

  DM.QLogin.ParamByName('u').AsString := LeUsername.Text;
  DM.QLogin.ParamByName('p').AsString := THashMD5.GetHashString(LePassword.Text);
  DM.QLogin.Open;

  if not DM.QLogin.Eof then
  begin
    Session.LoggedIn := True;
    Session.IdUser := DM.QLogin.FieldByName('id').AsInteger;
    Session.Username := DM.QLogin.FieldByName('username').AsString;
    Session.Role := DM.QLogin.FieldByName('role').AsString;

    ModalResult := mrOk;
  end
  else
    MessageDlg('Username atau password salah.', mtError, [mbOK], 0);
end;

procedure TFLogin.SpeedButton1Click(Sender: TObject);
begin
DM.QLogin.Close;
  DM.QLogin.SQL.Text :=
    'SELECT id, username, role '+
    'FROM users WHERE username = :u AND password = :p';

  DM.QLogin.ParamByName('u').AsString := LeUsername.Text;
  DM.QLogin.ParamByName('p').AsString := THashMD5.GetHashString(LePassword.Text);
  DM.QLogin.Open;

  if not DM.QLogin.Eof then
  begin
    Session.LoggedIn := True;
    Session.IdUser := DM.QLogin.FieldByName('id').AsInteger;
    Session.Username := DM.QLogin.FieldByName('username').AsString;
    Session.Role := DM.QLogin.FieldByName('role').AsString;

    ModalResult := mrOk;
  end
  else
    MessageDlg('Username atau password salah.', mtError, [mbOK], 0);
end;

end.
