object FBalita: TFBalita
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Daftar Balita Posyandu Digital ABC'
  ClientHeight = 385
  ClientWidth = 752
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  ShowHint = True
  WindowState = wsMaximized
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 752
    Height = 65
    Align = alTop
    Caption = 'Posyandu Digital ABC'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 643
  end
  object Panel2: TPanel
    Left = 0
    Top = 65
    Width = 752
    Height = 320
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 643
    ExplicitHeight = 310
    object Panel3: TPanel
      Left = 1
      Top = 1
      Width = 750
      Height = 41
      Align = alTop
      Caption = 'Daftar Balita'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      ExplicitWidth = 641
    end
    object Panel4: TPanel
      Left = 1
      Top = 42
      Width = 750
      Height = 47
      Align = alTop
      TabOrder = 1
      ExplicitWidth = 641
      object BbRefresh: TBitBtn
        AlignWithMargins = True
        Left = 162
        Top = 6
        Width = 95
        Height = 35
        Margins.Left = 10
        Margins.Top = 5
        Margins.Bottom = 5
        Align = alLeft
        Caption = 'Refresh'
        Glyph.Data = {
          DE010000424DDE01000000000000760000002800000024000000120000000100
          0400000000006801000000000000000000001000000000000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333444444
          33333333333F8888883F33330000324334222222443333388F3833333388F333
          000032244222222222433338F8833FFFFF338F3300003222222AAAAA22243338
          F333F88888F338F30000322222A33333A2224338F33F8333338F338F00003222
          223333333A224338F33833333338F38F00003222222333333A444338FFFF8F33
          3338888300003AAAAAAA33333333333888888833333333330000333333333333
          333333333333333333FFFFFF000033333333333344444433FFFF333333888888
          00003A444333333A22222438888F333338F3333800003A2243333333A2222438
          F38F333333833338000033A224333334422224338338FFFFF8833338000033A2
          22444442222224338F3388888333FF380000333A2222222222AA243338FF3333
          33FF88F800003333AA222222AA33A3333388FFFFFF8833830000333333AAAAAA
          3333333333338888883333330000333333333333333333333333333333333333
          0000}
        NumGlyphs = 2
        TabOrder = 0
        OnClick = BbRefreshClick
        ExplicitTop = 8
      end
      object BbTambah: TBitBtn
        AlignWithMargins = True
        Left = 449
        Top = 6
        Width = 109
        Height = 35
        Margins.Top = 5
        Margins.Right = 10
        Margins.Bottom = 5
        Align = alRight
        Caption = 'Tambah Balita'
        TabOrder = 1
        OnClick = BbTambahClick
        ExplicitLeft = 542
        ExplicitTop = 4
      end
      object Hapus: TBitBtn
        AlignWithMargins = True
        Left = 669
        Top = 6
        Width = 70
        Height = 35
        Margins.Top = 5
        Margins.Right = 10
        Margins.Bottom = 5
        Align = alRight
        Caption = 'Hapus'
        TabOrder = 2
        OnClick = HapusClick
        ExplicitLeft = 531
      end
      object BbEdit: TBitBtn
        AlignWithMargins = True
        Left = 571
        Top = 6
        Width = 92
        Height = 35
        Margins.Top = 5
        Margins.Bottom = 5
        Align = alRight
        Caption = 'Edit'
        TabOrder = 3
        OnClick = BbEditClick
        ExplicitLeft = 472
      end
      object BitBtn1: TBitBtn
        AlignWithMargins = True
        Left = 11
        Top = 6
        Width = 138
        Height = 35
        Margins.Left = 10
        Margins.Top = 5
        Margins.Bottom = 5
        Align = alLeft
        Caption = 'Tambah Pengukuran'
        TabOrder = 4
        OnClick = BitBtn1Click
      end
      object BbDetail: TBitBtn
        AlignWithMargins = True
        Left = 327
        Top = 6
        Width = 109
        Height = 35
        Margins.Top = 5
        Margins.Right = 10
        Margins.Bottom = 5
        Align = alRight
        Caption = 'Detail'
        TabOrder = 5
        OnClick = BbDetailClick
        ExplicitLeft = 542
        ExplicitTop = 4
      end
    end
    object DBGrid1: TDBGrid
      Left = 1
      Top = 129
      Width = 750
      Height = 190
      Align = alClient
      DataSource = DSBalita
      ReadOnly = True
      TabOrder = 2
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'id_balita'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'nama'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'umur'
          Title.Caption = 'Umur'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'tanggal_lahir'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'jenis_kelamin'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'nama_ibu'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'created_at'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'updated_at'
          Visible = True
        end>
    end
    object Panel5: TPanel
      Left = 1
      Top = 89
      Width = 750
      Height = 40
      Align = alTop
      TabOrder = 3
      ExplicitLeft = 2
      ExplicitTop = 91
      object Label1: TLabel
        AlignWithMargins = True
        Left = 11
        Top = 6
        Width = 19
        Height = 23
        Margins.Left = 10
        Margins.Top = 5
        Margins.Bottom = 10
        Align = alLeft
        Alignment = taCenter
        Caption = 'Cari'
        ExplicitHeight = 13
      end
      object EdCari: TEdit
        AlignWithMargins = True
        Left = 36
        Top = 8
        Width = 213
        Height = 24
        Margins.Top = 7
        Margins.Bottom = 7
        Align = alLeft
        TabOrder = 0
        ExplicitTop = 6
      end
      object BbCari: TBitBtn
        AlignWithMargins = True
        Left = 262
        Top = 6
        Width = 59
        Height = 28
        Margins.Left = 10
        Margins.Top = 5
        Margins.Bottom = 5
        Align = alLeft
        Caption = 'Cari'
        TabOrder = 1
        OnClick = BbCariClick
      end
      object BbReset: TBitBtn
        AlignWithMargins = True
        Left = 329
        Top = 6
        Width = 64
        Height = 28
        Margins.Left = 5
        Margins.Top = 5
        Margins.Bottom = 5
        Align = alLeft
        Caption = 'Reset'
        TabOrder = 2
        Visible = False
        OnClick = BbResetClick
      end
    end
  end
  object DSBalita: TDataSource
    DataSet = DM.QBalita
    Left = 480
    Top = 257
  end
end
