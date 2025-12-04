object FLaporan: TFLaporan
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Laporan Kegiatan Posyandu'
  ClientHeight = 376
  ClientWidth = 362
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
    Left = 98
    Top = 157
    Width = 36
    Height = 13
    Caption = 'Periode'
  end
  object Label2: TLabel
    Left = 98
    Top = 215
    Width = 34
    Height = 13
    Caption = 'Sampai'
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 362
    Height = 81
    Align = alTop
    Caption = 'Buat Laporan Kegiatan Posyandu'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
  end
  object Panel2: TPanel
    Left = 0
    Top = 322
    Width = 362
    Height = 54
    Align = alBottom
    TabOrder = 1
    object BbOk: TBitBtn
      AlignWithMargins = True
      Left = 257
      Top = 6
      Width = 94
      Height = 42
      Margins.Top = 5
      Margins.Right = 10
      Margins.Bottom = 5
      Align = alRight
      Caption = 'Buat'
      Default = True
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333388F3333333333000033334224333333333333
        338338F3333333330000333422224333333333333833338F3333333300003342
        222224333333333383333338F3333333000034222A22224333333338F338F333
        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
        0000333333333A222433333333333338F338F33300003333333333A222433333
        333333338F338F33000033333333333A222433333333333338F338F300003333
        33333333A222433333333333338F338F00003333333333333A22433333333333
        3338F38F000033333333333333A223333333333333338F830000333333333333
        333A333333333333333338330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
      TabOrder = 0
      OnClick = BbOkClick
    end
    object BbBatal: TBitBtn
      AlignWithMargins = True
      Left = 150
      Top = 6
      Width = 94
      Height = 42
      Margins.Top = 5
      Margins.Right = 10
      Margins.Bottom = 5
      Align = alRight
      Caption = 'Batal'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 1
    end
  end
  object DtAwal: TDateTimePicker
    Left = 98
    Top = 176
    Width = 175
    Height = 25
    Date = 45994.000000000000000000
    Time = 0.659736817127850400
    DoubleBuffered = False
    ParentDoubleBuffered = False
    ParentShowHint = False
    ShowHint = False
    TabOrder = 2
  end
  object DtAkhir: TDateTimePicker
    Left = 98
    Top = 232
    Width = 175
    Height = 25
    Date = 45994.000000000000000000
    Time = 0.659736817127850400
    TabOrder = 3
  end
  object CbBulanIni: TCheckBox
    Left = 98
    Top = 126
    Width = 97
    Height = 17
    Caption = 'Bulan Ini'
    TabOrder = 4
    OnClick = CbBulanIniClick
  end
  object FrLaporan: TfrxReport
    Version = '6.4.9'
    DataSet = FrDSPengunjung
    DataSetName = 'LapPengunjung'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 45995.337847812500000000
    ReportOptions.LastChange = 45995.694334409700000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 288
    Top = 104
    Datasets = <
      item
        DataSet = FrDSChartStunting
        DataSetName = 'FrDSChartStunting'
      end
      item
        DataSet = FrDsLakiLaki
        DataSetName = 'FrDsLakiLaki'
      end
      item
        DataSet = FrDsPerempuan
        DataSetName = 'FrDsPerempuan'
      end
      item
        DataSet = FrDSStunting
        DataSetName = 'FrDsStunting'
      end
      item
        DataSet = FrDSTidakStunting
        DataSetName = 'FrDsTidakStunting'
      end
      item
        DataSet = FrDSPengunjung
        DataSetName = 'LapPengunjung'
      end
      item
        DataSet = FrDSTotalBalita
        DataSetName = 'TotalBalita'
      end>
    Variables = <
      item
        Name = ' Laporan'
        Value = Null
      end
      item
        Name = 'PeriodeAwal'
        Value = Null
      end
      item
        Name = 'PeriodeAkhir'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 215.900000000000000000
      PaperHeight = 279.400000000000000000
      PaperSize = 1
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object Header1: TfrxHeader
        FillType = ftBrush
        Frame.Typ = []
        Height = 117.165430000000000000
        Top = 18.897650000000000000
        Width = 740.409927000000000000
        object Memo1: TfrxMemoView
          Align = baCenter
          AllowVectorExport = True
          Left = 147.212693500000000000
          Top = 18.897650000000000000
          Width = 445.984540000000000000
          Height = 49.133890000000000000
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -29
          Font.Name = 'Times New Roman'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Memo.UTF8W = (
            'Laporan Kegiatan Posyandu')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 3.779530000000000000
          Top = 94.488250000000000000
          Width = 419.527830000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            'Periode Tanggal : [<Periode>]')
          Formats = <
            item
            end
            item
            end>
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Frame.Typ = []
        Height = 215.433210000000000000
        Top = 158.740260000000000000
        Width = 740.409927000000000000
        DataSet = FrDSTotalBalita
        DataSetName = 'TotalBalita'
        RowCount = 0
        object TotalBalitaTotalBalita: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 211.653680000000000000
          Top = 18.897650000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataField = 'COUNT(*)'
          DataSet = FrDSTotalBalita
          DataSetName = 'TotalBalita'
          Frame.Typ = []
          Memo.UTF8W = (
            '[TotalBalita."COUNT(*)"]')
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 30.236240000000000000
          Top = 18.897650000000000000
          Width = 154.960730000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            'Balita Terdaftar Hari ini')
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 30.236240000000000000
          Top = 49.133890000000000000
          Width = 154.960730000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            'Pengunjung periode ini')
        end
        object LapPengunjungLapPengunjung: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 211.653680000000000000
          Top = 49.133890000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataSet = FrDSPengunjung
          DataSetName = 'LapPengunjung'
          Frame.Typ = []
          Memo.UTF8W = (
            '[LapPengunjung."COUNT(*)"]  Balita diukur')
        end
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 517.795610000000000000
          Top = 18.897650000000000000
          Width = 154.960730000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            'Dibuat Oleh : User 1')
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 30.236240000000000000
          Top = 79.370130000000000000
          Width = 154.960730000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            'Balita Stunting')
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 30.236240000000000000
          Top = 109.606370000000000000
          Width = 154.960730000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            'Balita Tidak Stunting')
        end
        object FrDsStuntingFrDsStunting: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 211.653680000000000000
          Top = 79.370130000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataSet = FrDSStunting
          DataSetName = 'FrDsStunting'
          Frame.Typ = []
          Memo.UTF8W = (
            '[FrDsStunting."COUNT(*)"]')
        end
        object FrDsTidakStuntingFrDsTidakStunting: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 211.653680000000000000
          Top = 109.606370000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataSet = FrDSTidakStunting
          DataSetName = 'FrDsTidakStunting'
          Frame.Typ = []
          Memo.UTF8W = (
            '[FrDsTidakStunting."COUNT(*)"]')
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 30.236240000000000000
          Top = 143.622140000000000000
          Width = 154.960730000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            'Laki-laki')
        end
        object FrDsLakiLakiFrDsLakiLaki: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 211.653680000000000000
          Top = 143.622140000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataSet = FrDsLakiLaki
          DataSetName = 'FrDsLakiLaki'
          Frame.Typ = []
          Memo.UTF8W = (
            '[FrDsLakiLaki."COUNT(*)"]')
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 30.236240000000000000
          Top = 177.637910000000000000
          Width = 154.960730000000000000
          Height = 18.897650000000000000
          Frame.Typ = []
          Memo.UTF8W = (
            'Perempuan')
        end
        object FrDsPerempuanFrDsPerempuan: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 211.653680000000000000
          Top = 177.637910000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DataSet = FrDsPerempuan
          DataSetName = 'FrDsPerempuan'
          Frame.Typ = []
          Memo.UTF8W = (
            '[FrDsPerempuan."COUNT(*)"]')
        end
      end
    end
  end
  object FrDSPengunjung: TfrxDBDataset
    UserName = 'LapPengunjung'
    CloseDataSource = False
    DataSet = DM.QLapPengunjungTotal
    BCDToCurrency = False
    Left = 296
    Top = 184
  end
  object FrDSTotalBalita: TfrxDBDataset
    UserName = 'TotalBalita'
    CloseDataSource = False
    DataSet = DM.QLapBalitaTotal
    BCDToCurrency = False
    Left = 216
    Top = 104
  end
  object FrDSStunting: TfrxDBDataset
    UserName = 'FrDsStunting'
    CloseDataSource = False
    DataSet = DM.QStunting
    BCDToCurrency = False
    Left = 296
    Top = 256
  end
  object FrDSTidakStunting: TfrxDBDataset
    UserName = 'FrDsTidakStunting'
    CloseDataSource = False
    DataSet = DM.QTidakStunting
    BCDToCurrency = False
    Left = 192
    Top = 264
  end
  object FrDsLakiLaki: TfrxDBDataset
    UserName = 'FrDsLakiLaki'
    CloseDataSource = False
    DataSet = DM.QLakiLaki
    BCDToCurrency = False
    Left = 8
    Top = 128
  end
  object FrDsPerempuan: TfrxDBDataset
    UserName = 'FrDsPerempuan'
    CloseDataSource = False
    DataSet = DM.QPerempuan
    BCDToCurrency = False
    Left = 48
    Top = 224
  end
  object FrDSChartStunting: TfrxDBDataset
    UserName = 'FrDSChartStunting'
    CloseDataSource = False
    DataSet = DM.QChartStunting
    BCDToCurrency = False
    Left = 32
    Top = 184
  end
end
