object FBalitaUkur: TFBalitaUkur
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Ukur Balita'
  ClientHeight = 389
  ClientWidth = 409
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 167
    Top = 139
    Width = 12
    Height = 13
    Caption = 'Kg'
  end
  object Label2: TLabel
    Left = 316
    Top = 139
    Width = 15
    Height = 13
    Caption = 'Cm'
  end
  object Label3: TLabel
    Left = 247
    Top = 195
    Width = 15
    Height = 13
    Caption = 'Cm'
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 409
    Height = 65
    Align = alTop
    Caption = 'Form Pengukuran Balita'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
  end
  object Panel2: TPanel
    Left = 0
    Top = 336
    Width = 409
    Height = 53
    Align = alBottom
    TabOrder = 1
    object BtSimpan: TBitBtn
      AlignWithMargins = True
      Left = 304
      Top = 6
      Width = 94
      Height = 41
      Margins.Top = 5
      Margins.Right = 10
      Margins.Bottom = 5
      Align = alRight
      Caption = 'Simpan'
      Kind = bkOK
      NumGlyphs = 2
      TabOrder = 0
      OnClick = BtSimpanClick
      ExplicitHeight = 46
    end
    object BtBatal: TBitBtn
      AlignWithMargins = True
      Left = 197
      Top = 6
      Width = 94
      Height = 41
      Margins.Top = 5
      Margins.Right = 10
      Margins.Bottom = 5
      Align = alRight
      Caption = 'Batal'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 1
      ExplicitLeft = 304
      ExplicitHeight = 46
    end
  end
  object PNamaBalita: TPanel
    Left = 0
    Top = 65
    Width = 409
    Height = 32
    Align = alTop
    Caption = 'Nama Balita'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
    ExplicitTop = 71
  end
  object LeBB: TLabeledEdit
    Left = 72
    Top = 136
    Width = 89
    Height = 21
    EditLabel.Width = 59
    EditLabel.Height = 13
    EditLabel.Caption = 'Berat Badan'
    TabOrder = 3
  end
  object LeTB: TLabeledEdit
    Left = 221
    Top = 136
    Width = 89
    Height = 21
    EditLabel.Width = 61
    EditLabel.Height = 13
    EditLabel.Caption = 'Tinggi Badan'
    TabOrder = 4
  end
  object LeLiLa: TLabeledEdit
    Left = 152
    Top = 192
    Width = 89
    Height = 21
    EditLabel.Width = 69
    EditLabel.Height = 13
    EditLabel.Caption = 'Lingkar Kepala'
    TabOrder = 5
  end
  object RgStunting: TRadioGroup
    Left = 72
    Top = 243
    Width = 259
    Height = 64
    Caption = 'Status Stunting'
    Columns = 2
    ItemIndex = 0
    Items.Strings = (
      'Tidak Stunting'
      'Stunting')
    TabOrder = 6
  end
end
