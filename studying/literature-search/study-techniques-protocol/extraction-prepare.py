"""prepare.py: the kept syntheses of export-5.csv, one per title, in seeded
order, as working folders runs/bNN with a brief and parts of 20 records."""
import csv,os,re,random,json
csv.field_size_limit(10**9)
H=os.path.dirname(os.path.abspath(__file__)); N,B=20,100
MARK={'supports-claim','qualifies-claim','bears-on-claim','evidence-synthesis',
 'delayed-test','real-course','transfer-tests','material-dependence','learner-differences',
 'replication','judgement-gap','test-dependence','strategy-quality'}
key=lambda s:re.sub(r'\W+',' ',s.lower()).strip()
one=lambda s:re.sub(r'\s+',' ',s).strip()
rows=[x for x in csv.DictReader(open(f'{H}/../agents/import/export-5.csv',newline='')) if x['status']=='kept']
seen={};dup={}
for x in rows:
    x['T']=[t.strip() for t in x['tags'].split(';') if t.strip()]
    if 'evidence-synthesis' not in x['T']: continue
    k=key(x['title'])
    if k in seen: dup[x['paper_id']]=seen[k]['paper_id']; continue
    seen[k]=x
import glob
done={l.split('\t')[0] for f in glob.glob(f'{H}/runs/b*/in-*.tsv') for l in open(f,encoding='utf8')}
donet={key(l.split('\t')[1]) for f in glob.glob(f'{H}/runs/b*/in-*.tsv') for l in open(f,encoding='utf8') if '\t' in l}
old=json.load(open(f'{H}/duplicates.json'))
S=[x for x in seen.values() if x['paper_id'] not in done and x['paper_id'] not in old and key(x['title']) not in donet]; random.Random(20261227).shuffle(S)
json.dump({**old,**dup},open(f'{H}/duplicates.json','w'),indent=1)
# theme meanings from the screening brief and the round-2 list
mean={}
for l in open(f'{H}/../brief.md',encoding='utf8'):
    m=re.match(r'([a-z0-9-]+) = (.+)',l)
    if m: mean.setdefault(m[1],m[2].strip())
for l in open(f'{H}/../brief.md',encoding='utf8'):
    m=re.match(r'>   ([a-z0-9-]+): (.+)',l)
    if m: mean.setdefault(m[1],m[2].strip())
for f in ('themes','themes-rest','themes-round2'):
    for l in open(f'{H}/../agents/import/{f}.tsv',encoding='utf8'):
        p=l.rstrip('\n').split('\t')
        if len(p)>1: mean.setdefault(p[0],p[1])
used={t for x in rows for t in x['T']}
ways=sorted(used-MARK)
miss=[t for t in ways if t not in mean]; print('no meaning:',miss)
json.dump({t:mean.get(t,'') for t in ways},open(f'{H}/ways.json','w'),indent=1)
wl='\n'.join(f'{t} = {mean[t]}' for t in ways if t in mean)
brief=open(f'{H}/brief.template.md',encoding='utf8').read().replace('@@WAYS@@',wl)
for i in range(0,len(S),B):
    d=f'{H}/runs/b{i//B+18:02d}'; os.makedirs(d,exist_ok=True); p=S[i:i+B]
    ks=range(0,len(p),N)
    for j,q in enumerate(ks,1):
        with open(f'{d}/in-{j}.tsv','w',encoding='utf8') as f:
            f.write('id\ttitle\tyear\ttags\tabstract\n')
            for x in p[q:q+N]: f.write('\t'.join([x['paper_id'],one(x['title']),x['year'],
              ','.join(t for t in x['T'] if t not in MARK) or '-',one(x['abstract'])])+'\n')
    open(f'{d}/brief.md','w',encoding='utf8').write(brief.replace('@@K@@',str(len(ks))).replace('@@N@@',str(len(p))))
print(len(S),'reviews',len(dup),'duplicates')
