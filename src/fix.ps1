param([string]$_ta)
$ErrorActionPreference = 'Stop'

Add-Type -TypeDefinition @"
using System;
using System.IO;
using System.IO.Compression;

public static class _fa {
    static int _ua(byte[] _da, ref int _pa) {
        int _va = 0;
        for (int _ia = 0; _ia < 5; _ia++) {
            byte _ba = _da[_pa++];
            _va |= (_ba & 127) << (7 * _ia);
            if ((_ba & 128) == 0) break;
        }
        return _va;
    }

    static byte[] _ab(byte[] _da) {
        int _mn = _da[0] | (_da[1] << 8);
        int _mj = _da[2] | (_da[3] << 8);
        if (_mj == 46 && _mn == 16) return _da;
        if (_mj != 47 || _mn != 16) throw new Exception("ABC " + _mj + "." + _mn);
        int _pa = 4;
        int _na = _ua(_da, ref _pa);
        for (int _ia = 1; _ia < _na; _ia++) _ua(_da, ref _pa);
        int _nb = _ua(_da, ref _pa);
        for (int _ia = 1; _ia < _nb; _ia++) _ua(_da, ref _pa);
        int _nc = _ua(_da, ref _pa);
        if (_nc > 1) _pa += 8 * (_nc - 1);
        if (_da[_pa] > 1) throw new Exception("ABC float");
        byte[] _db = new byte[_da.Length - 1];
        Buffer.BlockCopy(_da, 0, _db, 0, _pa);
        Buffer.BlockCopy(_da, _pa + 1, _db, _pa, _da.Length - _pa - 1);
        _db[2] = 46;
        _db[3] = 0;
        return _db;
    }

    public static int _fx(string _ta) {
        byte[] _ra = File.ReadAllBytes(_ta);
        bool _cz = _ra[0] == 67 && _ra[1] == 87 && _ra[2] == 83;
        byte[] _bd;
        if (_cz) {
            using (var _ms = new MemoryStream(_ra, 10, _ra.Length - 14))
            using (var _ds = new DeflateStream(_ms, CompressionMode.Decompress))
            using (var _os = new MemoryStream()) {
                _ds.CopyTo(_os);
                _bd = _os.ToArray();
            }
        } else {
            _bd = new byte[_ra.Length - 8];
            Buffer.BlockCopy(_ra, 8, _bd, 0, _bd.Length);
        }
        int _pa = (5 + 4 * (_bd[0] >> 3) + 7) / 8 + 4;
        int _ch = 0;
        using (var _om = new MemoryStream()) {
            _om.Write(_bd, 0, _pa);
            while (_pa < _bd.Length) {
                int _cl = _bd[_pa] | (_bd[_pa + 1] << 8);
                _pa += 2;
                int _tc = _cl >> 6;
                int _tl = _cl & 63;
                bool _lf = _tl == 63;
                if (_lf) {
                    _tl = BitConverter.ToInt32(_bd, _pa);
                    _pa += 4;
                }
                byte[] _tg = new byte[_tl];
                Buffer.BlockCopy(_bd, _pa, _tg, 0, _tl);
                _pa += _tl;
                if (_tc == 72 || _tc == 82) {
                    int _hd = _tc == 82 ? Array.IndexOf(_tg, (byte)0, 4) + 1 : 0;
                    byte[] _sa = new byte[_tg.Length - _hd];
                    Buffer.BlockCopy(_tg, _hd, _sa, 0, _sa.Length);
                    byte[] _sb = _ab(_sa);
                    if (_sb != _sa) _ch++;
                    byte[] _nt = new byte[_hd + _sb.Length];
                    if (_hd > 0) Buffer.BlockCopy(_tg, 0, _nt, 0, _hd);
                    Buffer.BlockCopy(_sb, 0, _nt, _hd, _sb.Length);
                    _tg = _nt;
                }
                if (_lf || _tg.Length >= 63) {
                    int _nh = (_tc << 6) | 63;
                    _om.WriteByte((byte)(_nh & 255));
                    _om.WriteByte((byte)(_nh >> 8));
                    byte[] _lb = BitConverter.GetBytes(_tg.Length);
                    _om.Write(_lb, 0, 4);
                } else {
                    int _nh = (_tc << 6) | _tg.Length;
                    _om.WriteByte((byte)(_nh & 255));
                    _om.WriteByte((byte)(_nh >> 8));
                }
                _om.Write(_tg, 0, _tg.Length);
                if (_tc == 0) break;
            }
            byte[] _ob = _om.ToArray();
            byte[] _pl;
            if (_cz) {
                using (var _zm = new MemoryStream()) {
                    _zm.WriteByte(120);
                    _zm.WriteByte(156);
                    using (var _ds = new DeflateStream(_zm, CompressionLevel.Optimal, true)) {
                        _ds.Write(_ob, 0, _ob.Length);
                    }
                    uint _s1 = 1, _s2 = 0;
                    for (int _ia = 0; _ia < _ob.Length; _ia++) {
                        _s1 += _ob[_ia];
                        if (_s1 >= 65521) _s1 -= 65521;
                        _s2 += _s1;
                        if (_s2 >= 65521) _s2 -= 65521;
                    }
                    uint _ad = (_s2 << 16) | _s1;
                    _zm.WriteByte((byte)(_ad >> 24));
                    _zm.WriteByte((byte)(_ad >> 16));
                    _zm.WriteByte((byte)(_ad >> 8));
                    _zm.WriteByte((byte)_ad);
                    _pl = _zm.ToArray();
                }
            } else {
                _pl = _ob;
            }
            byte[] _fn = new byte[8 + _pl.Length];
            Buffer.BlockCopy(_ra, 0, _fn, 0, 4);
            byte[] _ln = BitConverter.GetBytes(_ob.Length + 8);
            Buffer.BlockCopy(_ln, 0, _fn, 4, 4);
            Buffer.BlockCopy(_pl, 0, _fn, 8, _pl.Length);
            File.WriteAllBytes(_ta, _fn);
        }
        return _ch;
    }
}
"@

$_rc = [_fa]::_fx($_ta)
$_sz = (Get-Item $_ta).Length
Write-Host ("Patched ABC: " + $_rc + " (" + $_sz + " bytes)")
