import sys
try:
    import pypdf
except ImportError:
    import subprocess
    subprocess.check_call([sys.executable, "-m", "pip", "install", "pypdf"])
    import pypdf

try:
    reader = pypdf.PdfReader(r"d:\django-submissions\django\fn41\month3\lesson08\sql joins uyga topshiriq part 2 manytomany related.pdf")
    text = ""
    for page in reader.pages:
        text += page.extract_text() + "\n"
    with open(r"d:\django-submissions\django\fn41\month3\lesson08\pdf_text.txt", "w", encoding="utf-8") as f:
        f.write(text)
    print("PDF extraction complete.")
except Exception as e:
    print(f"Error: {e}")
