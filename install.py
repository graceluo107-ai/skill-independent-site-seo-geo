"""Install verified packages without replacing existing user skills."""
import argparse,hashlib,json,os,shutil,sys,tempfile
from pathlib import Path
def main():
 p=argparse.ArgumentParser(description=__doc__)
 p.add_argument("--skill",action="append",help="Folder name; repeat to select several.")
 p.add_argument("--destination",type=Path)
 a=p.parse_args()
 root=Path(__file__).resolve().parent
 data=json.loads((root/"manifest.json").read_text(encoding="utf-8"))
 selected=data["skills"]
 if a.skill:
  missing=set(a.skill)-{s["folder"] for s in selected}
  if missing:p.error("Unknown skill(s): "+", ".join(sorted(missing)))
  selected=[s for s in selected if s["folder"] in a.skill]
 for item in selected:
  folder=item["folder"]
  if "/" in folder or "\\" in folder or folder in {".",".."}:raise ValueError("Unsafe skill folder")
  src=(root/"skills"/folder).resolve()
  for f in item["files"]:
   target=(src/f["path"]).resolve()
   if not target.is_relative_to(src):raise ValueError("Unsafe file path")
   if not target.is_file() or hashlib.sha256(target.read_bytes()).hexdigest()!=f["sha256"]:
    raise ValueError("Missing or modified file: "+folder+"/"+f["path"])
 dest=a.destination or (Path(os.environ["CODEX_HOME"])/"skills" if os.environ.get("CODEX_HOME") else Path.home()/".codex"/"skills")
 dest=dest.expanduser().resolve();dest.mkdir(parents=True,exist_ok=True)
 installed=skipped=0
 for item in selected:
  name=item["folder"];target=dest/name
  if target.exists():print("SKIP (already exists):",name);skipped+=1;continue
  # Same-filesystem staging keeps partial packages out of discovered skill names.
  stage=Path(tempfile.mkdtemp(prefix="."+name+"-install-",dir=dest))
  shutil.copytree(root/"skills"/name,stage,dirs_exist_ok=True)
  stage.rename(target);installed+=1;print("INSTALLED:",name)
 print(f"Finished. Installed: {installed}; skipped: {skipped}; destination: {dest}")
 print("Start a new Codex task; configure external dependencies separately.")
if __name__=="__main__":
 try:main()
 except Exception as e:print("Installation stopped:",e,file=sys.stderr);sys.exit(1)

