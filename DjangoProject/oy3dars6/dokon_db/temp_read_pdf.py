import sys
try:
    from pypdf import PdfReader
    reader = PdfReader('d:/django-submissions/DjangoProject/oy3dars6/dokon_db/3-oy 6-dars sql uygav vazifa fn41, alter tablega oid.pdf')
    for page in reader.pages:
        print(page.extract_text())
except ImportError:
    import urllib.request
    import json
    print("pypdf not installed, unable to read")
