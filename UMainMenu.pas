unit UMainMenu;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.Buttons, Vcl.StdCtrls;

type
  TFMainMenu = class(TForm)
    PMainMenu: TPanel;
    Label1: TLabel;
    SbBalita: TSpeedButton;
    SbLaporan: TSpeedButton;
    SbUser: TSpeedButton;
    BbKeluar: TBitBtn;
    procedure BbKeluarClick(Sender: TObject);
    procedure SbBalitaClick(Sender: TObject);
    procedure SbLaporanClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FMainMenu: TFMainMenu;

implementation

{$R *.dfm}

uses UBalita, ULaporan;

procedure TFMainMenu.BbKeluarClick(Sender: TObject);
begin
Application.Terminate;
end;

procedure TFMainMenu.SbBalitaClick(Sender: TObject);
begin
  FBalita.ShowModal;
end;

procedure TFMainMenu.SbLaporanClick(Sender: TObject);
begin
  FLaporan.ShowModal;
end;

end.
