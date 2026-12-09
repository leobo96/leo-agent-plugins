#!/usr/bin/env python3
"""List every place a plugin names another plugin, or a skill, agent or command another plugin owns.
Usage: registry-name-scan.py <repo-root> [plugin ...]   Prints `plugin<TAB>path:line<TAB>name<TAB>owner`.
Skipped: the registry plugin (its job is to name everyone), evals, each plugin's dependencies skill,
and the pairs in tests/registry-name-allowlist.txt (`path|name`, `#` comments)."""
import os,re,sys
root=sys.argv[1]; only=set(sys.argv[2:])
pdir=os.path.join(root,'plugins'); plugins=sorted(os.listdir(pdir))
owner={}
for p in plugins:
    for sub in ('skills','commands'):
        d=os.path.join(pdir,p,sub)
        if os.path.isdir(d):
            for n in os.listdir(d): owner[n]=p
    d=os.path.join(pdir,p,'agents')
    if os.path.isdir(d):
        for n in os.listdir(d):
            if n.endswith('.md'): owner[n[:-3]]=p
names=sorted(list(owner)+plugins,key=len,reverse=True)
pat=re.compile(r'(?<![\w-])('+'|'.join(map(re.escape,names))+r')(?![\w-])')
allow=set()
af=os.path.join(root,'tests','registry-name-allowlist.txt')
if os.path.isfile(af):
    for l in open(af):
        l=l.strip()
        if l and not l.startswith('#'): allow.add(l)
for p in plugins:
    if only and p not in only: continue
    for dp,dn,fs in os.walk(os.path.join(pdir,p)):
        if re.search(r'(^|/)evals?(/|$)',os.path.relpath(dp,pdir)) or os.path.relpath(dp,pdir).startswith("leo-admin/commands"): continue
        if p=='leo-router' and re.search(r'skills/leo-router-(registry|repo-concepts)', os.path.relpath(dp,pdir)): continue
        if dp.endswith('-dependencies'): continue
        for f in fs:
            if not f.endswith(('.md','.sh','.py','.json','.tsv')): continue
            path=os.path.join(dp,f); rel=os.path.relpath(path,root)
            for i,l in enumerate(open(path,errors='ignore'),1):
                for m in pat.finditer(l):
                    n=m.group(1); o=n if n in plugins else owner[n]
                    if o==p or f"{rel}|{n}" in allow: continue
                    print(f"{p}\t{rel}:{i}\t{n}\t{o}")
