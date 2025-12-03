object FBalitaDetail: TFBalitaDetail
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize]
  Caption = 'Detail Pengukuran Balita'
  ClientHeight = 438
  ClientWidth = 774
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 774
    Height = 73
    Align = alTop
    Caption = 'Detail Balita'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -21
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 305
    Width = 774
    Height = 133
    Align = alClient
    DataSource = DSPengukuran
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
  end
  object Panel2: TPanel
    Left = 0
    Top = 273
    Width = 774
    Height = 32
    Align = alTop
    TabOrder = 2
    ExplicitTop = 265
    object Label1: TLabel
      Left = 11
      Top = 6
      Width = 19
      Height = 13
      Caption = 'Cari'
    end
    object EdCari: TEdit
      Left = 36
      Top = 4
      Width = 173
      Height = 21
      TabOrder = 0
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 73
    Width = 774
    Height = 168
    Align = alTop
    TabOrder = 3
    object LeNama: TLabeledEdit
      Left = 36
      Top = 32
      Width = 193
      Height = 21
      EditLabel.Width = 27
      EditLabel.Height = 13
      EditLabel.Caption = 'Nama'
      ReadOnly = True
      TabOrder = 0
    end
    object LeNamaIbu: TLabeledEdit
      Left = 268
      Top = 78
      Width = 193
      Height = 21
      EditLabel.Width = 46
      EditLabel.Height = 13
      EditLabel.Caption = 'Nama Ibu'
      ReadOnly = True
      TabOrder = 1
    end
    object LeUmur: TLabeledEdit
      Left = 36
      Top = 80
      Width = 81
      Height = 21
      EditLabel.Width = 25
      EditLabel.Height = 13
      EditLabel.Caption = 'Umur'
      ReadOnly = True
      TabOrder = 2
    end
    object LeTanggalLahir: TLabeledEdit
      Left = 36
      Top = 128
      Width = 113
      Height = 21
      EditLabel.Width = 64
      EditLabel.Height = 13
      EditLabel.Caption = 'Tanggal Lahir'
      ReadOnly = True
      TabOrder = 3
    end
    object LeJenisKelamin: TLabeledEdit
      Left = 268
      Top = 32
      Width = 113
      Height = 21
      EditLabel.Width = 63
      EditLabel.Height = 13
      EditLabel.Caption = 'Jenis Kelamin'
      ReadOnly = True
      TabOrder = 4
    end
    object LeTerdaftar: TLabeledEdit
      Left = 268
      Top = 128
      Width = 137
      Height = 21
      EditLabel.Width = 87
      EditLabel.Height = 13
      EditLabel.Caption = 'Terdaftar Tanggal'
      ReadOnly = True
      TabOrder = 5
    end
  end
  object Panel4: TPanel
    Left = 0
    Top = 241
    Width = 774
    Height = 32
    Align = alTop
    Caption = 'Hasil Pengukuran'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 4
    ExplicitTop = 155
  end
  object DSPengukuran: TDataSource
    DataSet = DM.QBalitaPengukuran
    Left = 616
    Top = 336
  end
end
