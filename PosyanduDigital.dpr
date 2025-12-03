program PosyanduDigital;

uses
  Vcl.Forms,
  UBalita in 'UBalita.pas' {FBalita},
  UMainMenu in 'UMainMenu.pas' {FMainMenu},
  UDM in 'UDM.pas' {DM: TDataModule},
  UBalitaForm in 'UBalitaForm.pas' {FBalitaForm},
  UBalitaDetail in 'UBalitaDetail.pas' {FBalitaDetail},
  UBalitaUkur in 'UBalitaUkur.pas' {FBalitaUkur},
  ULaporan in 'ULaporan.pas' {FLaporan};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFMainMenu, FMainMenu);
  Application.CreateForm(TFBalita, FBalita);
  Application.CreateForm(TDM, DM);
  Application.CreateForm(TFBalitaForm, FBalitaForm);
  Application.CreateForm(TFBalitaDetail, FBalitaDetail);
  Application.CreateForm(TFBalitaUkur, FBalitaUkur);
  Application.CreateForm(TFLaporan, FLaporan);
  Application.Run;
end.
