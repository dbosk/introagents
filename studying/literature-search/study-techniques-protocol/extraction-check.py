"""check.py BATCH...: shape, ids, vocabulary, verbatim quotes and effects."""
import sys,glob,os,json,re,collections
H=os.path.dirname(os.path.abspath(__file__)); W=set(json.load(open(H+'/ways.json')))|{'none'}
V={2:{'meta-analysis','systematic-review','other-review'},4:{'nothing','usual','passive','other-way','variant','unstated'},
 5:{'better','no-difference','worse','mixed','unstated'},7:{'lasted','faded','grew','unstated'}}
nz=lambda s:re.sub(r'\s+',' ',s.translate(str.maketrans('’‘“”–—−\u2010\u2011','\'\'""-----')).replace('\u00ad','')).lower()
U='zero one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen'.split()
D='twenty thirty forty fifty sixty seventy eighty ninety'.split()
def words(n):
    if n<20: return U[n]
    if n<100: return D[n//10-2]+('-'+U[n%10] if n%10 else '')
    return U[n//100]+' hundred'+(' (and )?'+words(n%100) if n%100 else '')
def has(k,t):
    n=int(k); t=t.replace(',','')
    return re.search(r'(?<!\d)'+k+r'(?!\d)',t) or (n<1000 and re.search(r'\b'+words(n).replace('-','[- ]')+r'\b',t))
for b in sys.argv[1:]:
    d=f'{H}/runs/{b}'; R={}; bad=[]; seen=collections.Counter(); n=0
    for f in sorted(glob.glob(d+'/in-*.tsv')):
        for l in open(f,encoding='utf8').read().split('\n')[1:]:
            if l: p=l.split('\t'); R[p[0]]=nz(p[1]+' '+p[4])
    for f in sorted(glob.glob(d+'/out-*.tsv')):
        for l in open(f,encoding='utf8').read().split('\n'):
            if not l.strip(): continue
            p=l.split('\t'); n+=1
            if len(p)!=10: bad.append(('cols',len(p),l[:120])); continue
            seen[p[0]]+=1
            if p[0] not in R: bad.append(('id',p[0])); continue
            if p[1] not in W: bad.append(('way',p[0],p[1]))
            if p[1]=='none': continue
            for i,v in V.items():
                if p[i] not in v: bad.append(('value',p[0],i+1,p[i]))
            if not re.fullmatch(r'\d+|\?',p[3]): bad.append(('k',p[0],p[3]))
            elif p[3]!='?' and not has(p[3],R[p[0]]): bad.append(('k-not-in-text',p[0],p[3]))
            if nz(p[8]) not in R[p[0]]: bad.append(('quote',p[0],p[8]))
            if p[6]!='-' and any(x not in R[p[0]] for x in re.findall(r'\d*[.,]\d+',p[6])): bad.append(('effect',p[0],p[6]))
    miss=[i for i in R if i not in seen]
    print(b,'records',len(R),'rows',n,'missing',len(miss),'problems',len(bad))
    for m in miss: print('  missing',m)
    for x in bad: print('  ',*x)
