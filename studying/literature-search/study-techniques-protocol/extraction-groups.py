"""groups.py: the table by group; a review counts once per group."""
import csv,json,re,os,collections as C
csv.field_size_limit(10**9); H=os.path.dirname(os.path.abspath(__file__))
key=lambda s:re.sub(r'\W+',' ',s.lower()).strip()
G=[l.rstrip('\n').split('\t') for l in open(H+'/groups.tsv')]; W=set(json.load(open(H+'/ways.json')))
for n,w in G: assert set(w.split())<=W,(n,set(w.split())-W)
r=list(csv.reader(open(H+'/reviews.tsv',encoding='utf8'),delimiter='\t',quoting=csv.QUOTE_NONE))[1:]
S=[x for x in csv.DictReader(open(H+'/../agents/import/export-5.csv',newline='')) if x['status']=='kept' and 'evidence-synthesis' not in x['tags']]
print('| Way of studying | Reviews (pooled) | Better | Mixed | No difference | Worse | Compared with passive or other active way: better/all | Delayed test: lasted or grew/faded | Single studies (delayed test) |\n|---|---:|---:|---:|---:|---:|---:|---:|---:|')
allr=set(); inn=set()
for n,w in G:
    w=set(w.split()); D=C.defaultdict(list)
    for x in r:
        if x[0] in w: D[x[1]].append(x)
    c=C.Counter(); a=C.Counter()
    for i,X in D.items():
        d={x[7] for x in X}-{'unstated'}
        c['unstated' if not d else d.pop() if len(d)==1 else 'mixed']+=1
        a['meta']+=any(x[4]=='meta-analysis' for x in X)
        q=[x for x in X if x[6] in('passive','other-way')]; a['cmp']+=bool(q); a['cmpb']+=bool(q) and all(x[7]=='better' for x in q)
        dl={x[9] for x in X}; a['last']+=bool(dl&{'lasted','grew'}); a['fade']+='faded' in dl
    inn|=set(D); s={};
    for x in S:
        t={y.strip() for y in x['tags'].split(';')}
        if t&w: s[key(x['title'])]='delayed-test' in t or s.get(key(x['title']),False)
    print(f"| {n} | {len(D)} ({a['meta']}) | {c['better']} | {c['mixed']} | {c['no-difference']} | {c['worse']} | {a['cmpb']}/{a['cmp']} | {a['last']}/{a['fade']} | {len(s)} ({sum(s.values())}) |")
print('\nreviews in a group',len(inn),'of',len({x[1] for x in r}))
rest=C.Counter(x[0] for x in r if not any(x[0] in w.split() for _,w in G)); print('ways in no group',rest.most_common(60))
