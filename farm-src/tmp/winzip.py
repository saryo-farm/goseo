import zipfile, os, sys, time
def winzip(out, root, base):
    # root: parent dir; base: folder (or file) name inside root to store
    with zipfile.ZipFile(out, 'w') as z:
        p = os.path.join(root, base)
        items = [p] if os.path.isfile(p) else []
        if os.path.isdir(p):
            for d, ds, fs in os.walk(p):
                ds.sort()
                rel = os.path.relpath(d, root).replace(os.sep, '/')
                zi = zipfile.ZipInfo(rel + '/', date_time=time.localtime(os.path.getmtime(d))[:6]); zi.create_system = 0; zi.external_attr = 0x10
                z.writestr(zi, b'')
                for f in sorted(fs): items.append(os.path.join(d, f))
        for f in items:
            rel = os.path.relpath(f, root).replace(os.sep, '/')
            zi = zipfile.ZipInfo(rel, date_time=time.localtime(os.path.getmtime(f))[:6])
            zi.compress_type = zipfile.ZIP_DEFLATED; zi.create_system = 0; zi.external_attr = 0x20
            z.writestr(zi, open(f, 'rb').read(), compresslevel=6)
    z = zipfile.ZipFile(out); assert z.testzip() is None
    print(out, os.path.getsize(out), [i.filename for i in z.infolist()])
winzip(sys.argv[1], sys.argv[2], sys.argv[3])
