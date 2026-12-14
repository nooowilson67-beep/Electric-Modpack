from pathlib import Path
from zipfile import ZipFile
import sys, hashlib
src=Path(sys.argv[1]); compiled=Path(sys.argv[2]); dst=Path(sys.argv[3])
entry='com/blackgear/platform/core/util/config/neoforge/ForgeConfigValue.class'
replacement=compiled.read_bytes()
with ZipFile(src,'r') as zin:
    assert zin.testzip() is None, 'Original Platform jar fails ZIP integrity'
    names=zin.namelist()
    assert names.count(entry)==1, f'Expected one {entry}, found {names.count(entry)}'
    with ZipFile(dst,'w') as zout:
        for info in zin.infolist():
            data=replacement if info.filename==entry else zin.read(info.filename)
            zout.writestr(info,data)
with ZipFile(dst,'r') as z:
    assert z.testzip() is None, 'Patched Platform jar fails ZIP integrity'
    assert z.read(entry)==replacement, 'Patched class not installed in jar'
print('patched_zip_ok=True')
print('changed_entry='+entry)
print('original_sha1='+hashlib.sha1(src.read_bytes()).hexdigest())
print('patched_sha1='+hashlib.sha1(dst.read_bytes()).hexdigest())
print('patched_sha256='+hashlib.sha256(dst.read_bytes()).hexdigest())