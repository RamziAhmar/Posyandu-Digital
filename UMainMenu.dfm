object FMainMenu: TFMainMenu
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize]
  Caption = 'Posyandu Digital'
  ClientHeight = 409
  ClientWidth = 414
  Color = clCream
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 96
  TextHeight = 13
  object PMainMenu: TPanel
    Left = 64
    Top = 40
    Width = 289
    Height = 337
    Color = clWhite
    ParentBackground = False
    TabOrder = 0
    object Label1: TLabel
      Left = 40
      Top = 24
      Width = 209
      Height = 32
      Caption = 'Selamat Datang'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -27
      Font.Name = 'Arial Rounded MT Bold'
      Font.Style = []
      ParentFont = False
    end
    object SbBalita: TSpeedButton
      Left = 40
      Top = 88
      Width = 209
      Height = 41
      Cursor = crHandPoint
      BiDiMode = bdLeftToRight
      Caption = 'Balita && Pengukuran'
      ParentBiDiMode = False
      OnClick = SbBalitaClick
    end
    object SbLaporan: TSpeedButton
      Left = 40
      Top = 135
      Width = 209
      Height = 41
      Cursor = crHandPoint
      BiDiMode = bdLeftToRight
      Caption = 'Laporan'
      ParentBiDiMode = False
      OnClick = SbLaporanClick
    end
    object SbUser: TSpeedButton
      Left = 40
      Top = 182
      Width = 209
      Height = 41
      Cursor = crHandPoint
      BiDiMode = bdLeftToRight
      Caption = 'Kelola User'
      ParentBiDiMode = False
    end
    object BbKeluar: TBitBtn
      Left = 40
      Top = 264
      Width = 209
      Height = 41
      Caption = 'Keluar'
      Kind = bkClose
      NumGlyphs = 2
      TabOrder = 0
      OnClick = BbKeluarClick
    end
  end
end
