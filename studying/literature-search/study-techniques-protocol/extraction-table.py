"""table.py: per way of studying, what the reviews found and how many single
studies were kept.  Writes ways-table.tsv and reviews.tsv (one row per review
and way, with title and year)."""
import csv,glob,os,json,collections as C,re
csv.field_size_limit(10**9)
H=os.path.dirname(os.path.abspath(__file__)); D=set(json.load(open(H+'/duplicates.json')))
key=lambda s:re.sub(r'\W+',' ',s.lower()).strip()
rows=[x for x in csv.DictReader(open(H+'/../agents/import/export-5.csv',newline='')) if x['status']=='kept']
M={x['paper_id']:x for x in rows}; T=lambda x:{t.strip() for t in x['tags'].split(';')}
O=[l.split('\t') for f in sorted(glob.glob(H+'/runs/b*/out-*.tsv')) for l in open(f,encoding='utf8').read().split('\n') if l.strip()]
R=C.defaultdict(list); none=set(); seen=set()
for o in O:
    if o[1]=='none': none.add(o[0]); continue
    if (o[0],o[1]) in seen: continue            # one line per review and way
    seen.add((o[0],o[1])); R[o[1]].append(o)
S=C.defaultdict(set); SD=C.defaultdict(set); SC=C.defaultdict(set)
for x in rows:
    t=T(x)
    if 'evidence-synthesis' in t: continue
    k=key(x['title'])
    for w in t:
        S[w].add(k)
        if 'delayed-test' in t: SD[w].add(k)
        if 'real-course' in t: SC[w].add(k)
ways=json.load(open(H+'/ways.json')); H1=['way','reviews','meta','better','mixed','no-diff','worse','unstated','better_vs_passive','vs_other','vs_usual','vs_nothing','vs_variant','vs_unstated','lasted','grew','faded','singles','singles_delayed','singles_course']
out=[]
for w in ways:
    r=R[w]; d=C.Counter(o[5] for o in r); b=C.Counter(o[4] for o in r if o[5]=='better'); l=C.Counter(o[7] for o in r)
    if not r and not S[w]: continue
    out.append([w,len(r),sum(o[2]=='meta-analysis' for o in r),d['better'],d['mixed'],d['no-difference'],d['worse'],d['unstated'],b['passive'],b['other-way'],b['usual'],b['nothing'],b['variant'],b['unstated'],l['lasted'],l['grew'],l['faded'],len(S[w]),len(SD[w]),len(SC[w])])
out.sort(key=lambda r:(-r[1],-r[17]))
with open(H+'/ways-table.tsv','w') as f: f.write('\n'.join('\t'.join(map(str,r)) for r in [H1]+out)+'\n')
with open(H+'/reviews.tsv','w',encoding='utf8') as f:
    f.write('way\tid\tyear\ttitle\tkind\tstudies\tcompared\tdirection\teffect\tdelay\tquote\tnote\n')
    for w in sorted(R):
        for o in sorted(R[w],key=lambda o:M[o[0]]['year'],reverse=True): f.write('\t'.join([w,o[0],M[o[0]]['year'],re.sub(r'\s+',' ',M[o[0]]['title'])]+o[2:])+'\n')
print('reviews',len({o[0] for o in O}),'with a finding',len({o[0] for o in O if o[1]!='none'}),'none only',len(none-{o[0] for o in O if o[1]!='none'}),'rows',len(seen))
