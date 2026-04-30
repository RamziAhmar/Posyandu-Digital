object DM: TDM
  OldCreateOrder = False
  Height = 359
  Width = 613
  object FDConnection: TFDConnection
    Params.Strings = (
      'User_Name=root'
      'Server=localhost'
      'Database=smrsp_db'
      'DriverID=MySQL')
    Connected = True
    Left = 304
    Top = 248
  end
  object QBalita: TFDQuery
    Connection = FDConnection
    SQL.Strings = (
      'SELECT'
      'id_balita, '
      'nama,'
      
        'PERIOD_DIFF(DATE_FORMAT(NOW(), '#39'%Y%m'#39'), DATE_FORMAT(tanggal_lahi' +
        'r, '#39'%Y%m'#39')) as umur,'
      'tanggal_lahir,'
      'jenis_kelamin,'
      'nama_ibu,'
      'created_at,'
      'updated_at'
      'FROM balita')
    Left = 56
    Top = 73
  end
  object QBalitaAction: TFDQuery
    Connection = FDConnection
    SQL.Strings = (
      'SELECT * FROM balita')
    Left = 56
    Top = 129
  end
  object QBalitaPengukuran: TFDQuery
    Connection = FDConnection
    SQL.Strings = (
      'SELECT '
      'id_user,'
      'tanggal_ukur,'
      'umur_bulan,'
      'bb_kg,'
      'tb_cm,'
      'lila_cm,'
      'status_stunting,'
      'created_at,'
      'updated_at'
      ' FROM pengukuran WHERE id_balita = :id_balita')
    Left = 472
    Top = 64
    ParamData = <
      item
        Name = 'ID_BALITA'
        ParamType = ptInput
      end>
  end
  object QUkur: TFDQuery
    Connection = FDConnection
    SQL.Strings = (
      'INSERT INTO '
      'pengukuran '
      
        '(id_balita, id_user, tanggal_ukur, umur_bulan, bb_kg, tb_cm, lil' +
        'a_cm, status_stunting) '
      'VALUES '
      
        '(:id_balita, :id_user, :tanggal_ukur, :umur_bulan, :bb_kg, :tb_c' +
        'm, :lila_cm, :status_stunting)')
    Left = 472
    Top = 136
    ParamData = <
      item
        Name = 'ID_BALITA'
        ParamType = ptInput
      end
      item
        Name = 'ID_USER'
        ParamType = ptInput
      end
      item
        Name = 'TANGGAL_UKUR'
        ParamType = ptInput
      end
      item
        Name = 'UMUR_BULAN'
        ParamType = ptInput
      end
      item
        Name = 'BB_KG'
        ParamType = ptInput
      end
      item
        Name = 'TB_CM'
        ParamType = ptInput
      end
      item
        Name = 'LILA_CM'
        ParamType = ptInput
      end
      item
        Name = 'STATUS_STUNTING'
        ParamType = ptInput
      end>
  end
  object QLapPengunjungTotal: TFDQuery
    Connection = FDConnection
    SQL.Strings = (
      'SELECT COUNT(*) '
      'FROM pengukuran '
      'WHERE tanggal_ukur >= :awal '
      'AND tanggal_ukur <= :akhir')
    Left = 192
    Top = 248
    ParamData = <
      item
        Name = 'AWAL'
        ParamType = ptInput
      end
      item
        Name = 'AKHIR'
        ParamType = ptInput
      end>
  end
  object QLapBalitaTotal: TFDQuery
    Connection = FDConnection
    SQL.Strings = (
      'SELECT COUNT(*) FROM balita')
    Left = 432
    Top = 248
  end
  object QStunting: TFDQuery
    Connection = FDConnection
    SQL.Strings = (
      'SELECT COUNT(*) '
      'FROM pengukuran '
      'WHERE tanggal_ukur >= :awal '
      'AND tanggal_ukur <= :akhir '
      'AND status_stunting = 1')
    Left = 368
    Top = 304
    ParamData = <
      item
        Name = 'AWAL'
        ParamType = ptInput
      end
      item
        Name = 'AKHIR'
        ParamType = ptInput
      end>
  end
  object QLakiLaki: TFDQuery
    Connection = FDConnection
    SQL.Strings = (
      'SELECT'#10' COUNT(*) '
      'FROM'#10' pengukuran p '
      #10'INNER JOIN'#10' balita b ON p.id_balita = b.id_balita'#10
      'WHERE'#10' jenis_kelamin = '#39'L'#39
      'AND tanggal_ukur >= :awal'
      'AND tanggal_ukur <= :akhir;')
    Left = 272
    Top = 304
    ParamData = <
      item
        Name = 'AWAL'
        ParamType = ptInput
      end
      item
        Name = 'AKHIR'
        ParamType = ptInput
      end>
  end
  object QPerempuan: TFDQuery
    Connection = FDConnection
    SQL.Strings = (
      'SELECT'#10' COUNT(*) '
      'FROM'#10' pengukuran p '
      #10'INNER JOIN'#10' balita b ON p.id_balita = b.id_balita'#10
      'WHERE'#10' jenis_kelamin = '#39'P'#39
      'AND tanggal_ukur >= :awal'
      'AND tanggal_ukur <= :akhir;')
    Left = 472
    Top = 304
    ParamData = <
      item
        Name = 'AWAL'
        ParamType = ptInput
      end
      item
        Name = 'AKHIR'
        ParamType = ptInput
      end>
  end
  object QTidakStunting: TFDQuery
    Connection = FDConnection
    SQL.Strings = (
      'SELECT COUNT(*) '
      'FROM pengukuran '
      'WHERE tanggal_ukur >= :awal '
      'AND tanggal_ukur <= :akhir '
      'AND status_stunting = 0')
    Left = 184
    Top = 304
    ParamData = <
      item
        Name = 'AWAL'
        ParamType = ptInput
      end
      item
        Name = 'AKHIR'
        ParamType = ptInput
      end>
  end
  object QChartStunting: TFDQuery
    Connection = FDConnection
    SQL.Strings = (
      'SELECT '
      '  CASE '
      '    WHEN status_stunting = 1 THEN '#39'Stunting'#39
      '    ELSE '#39'Tidak Stunting'#39
      '  END AS kategori,'
      '  COUNT(*) AS total'
      'FROM pengukuran'
      'WHERE tanggal_ukur BETWEEN :awal AND :akhir'
      'GROUP BY kategori;')
    Left = 88
    Top = 272
    ParamData = <
      item
        Name = 'AWAL'
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'AKHIR'
        ParamType = ptInput
      end>
  end
  object QLogin: TFDQuery
    Connection = FDConnection
    Left = 272
    Top = 88
  end
  object QUser: TFDQuery
    Active = True
    Connection = FDConnection
    SQL.Strings = (
      'SELECT id, nama, username, role'
      'FROM users')
    Left = 320
    Top = 160
  end
  object QUserAction: TFDQuery
    Connection = FDConnection
    Left = 264
    Top = 168
  end
  object FDLapPengunjung: TFDQuery
    Connection = FDConnection
    SQL.Strings = (
      'SELECT'
      '    p.id_ukur,'
      '    b.nama AS nama_balita,'
      '    u.nama AS nama_user,'
      '    p.tanggal_ukur,'
      '    p.umur_bulan,'
      '    p.bb_kg,'
      '    p.tb_cm,'
      '    p.lila_cm,'
      '    p.status_stunting'
      'FROM pengukuran p'
      'LEFT JOIN balita b ON p.id_balita = b.id_balita'
      'LEFT JOIN users u ON p.id_user = u.id'
      'ORDER BY p.tanggal_ukur DESC;')
    Left = 120
    Top = 208
  end
end
