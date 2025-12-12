unit UMainMenu;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.Buttons, Vcl.StdCtrls,
  Vcl.Imaging.pngimage;

type
  TFMainMenu = class(TForm)
    PMainMenu: TPanel;
    Label1: TLabel;
    SbBalita: TSpeedButton;
    SbLaporan: TSpeedButton;
    SbUser: TSpeedButton;
    BbKeluar: TBitBtn;
    Image1: TImage;
    procedure BbKeluarClick(Sender: TObject);
    procedure SbBalitaClick(Sender: TObject);
    procedure SbLaporanClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure SbUserClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FMainMenu: TFMainMenu;

implementation

{$R *.dfm}

uses UBalita, ULaporan, USession, ULogin, UUser;

procedure TFMainMenu.BbKeluarClick(Sender: TObject);
begin
Application.Terminate;
end;

procedure TFMainMenu.FormCreate(Sender: TObject);
begin
if not Session.LoggedIn then
    begin
      Hide;
      with TFLogin.Create(nil) do
      try
        if ShowModal <> mrOk then
        begin
          Application.Terminate;
          Exit;
        end;
      finally
        Free;
      end;
      Show;
    end;
  if Session.Role = 'admin' then
    SbUser.Visible := True
  else
    SbUser.Visible := False;
end;

procedure TFMainMenu.SbBalitaClick(Sender: TObject);
begin
  FBalita.ShowModal;
end;

procedure TFMainMenu.SbLaporanClick(Sender: TObject);
begin
  FLaporan.ShowModal;
end;

procedure TFMainMenu.SbUserClick(Sender: TObject);
begin
  FUser.ShowModal;
end;

end.
