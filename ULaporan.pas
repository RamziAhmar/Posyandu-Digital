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
    procedure CbBulanIniClick(Sender: TObject);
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
