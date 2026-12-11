"""Independent, model-specific graph-count verification (Python 3, stdlib).
No timing data. Explicitly enumerates implicit firing vectors for small cases;
uses closed-form minimum token demand for larger cases. Zero-based indices.
"""
from collections import deque
from itertools import product
from pathlib import Path
import csv

PRE=((0,), (1,), (2,6), (4,), (5,), (3,))
POST=((1,), (2,), (3,4), (5,), (6,), (0,))
CASES=[(k,k) for k in (1,2,4,6,8,10,12,15)]+[(2,8),(8,2),(4,12),(12,4),(5,15),(15,5),(10,20),(20,10)]

def fire(M,t):
    if any(M[p]==0 for p in PRE[t]): return None
    out=list(M)
    for p in PRE[t]: out[p]-=1
    for p in POST[t]: out[p]+=1
    return tuple(out)

def brute_explanations(M,I,t):
    Y={(0,)*len(I):M}; todo=deque(Y)
    while todo:
        y=todo.popleft()
        for j,u in enumerate(I):
            nxt=fire(Y[y],u)
            if nxt is None: continue
            v=list(y);v[j]+=1;v=tuple(v)
            if v not in Y: Y[v]=nxt;todo.append(v)
    feasible={y:fire(N,t) for y,N in Y.items() if fire(N,t) is not None}
    return {y:N for y,N in feasible.items() if not any(z!=y and all(a<=b for a,b in zip(z,y)) for z in feasible)}

def successor(M,I,t):
    # Only t3 can require an implicit explanation in these partitions.
    y=[0]*len(I)
    X=M
    if t==2 and M[2]>0 and M[6]==0:
        if 4 not in I: return {}
        if M[5]==0:
            if 3 not in I or M[4]==0: return {}
            X=fire(X,3);y[I.index(3)]+=1
        X=fire(X,4);y[I.index(4)]+=1
    N=fire(X,t)
    return {tuple(y):N} if N is not None else {}

def brg(n,m,I,check=False):
    initial=(0,n,0,0,m,0,0)
    M=[initial];ids={initial:0};out=[];edge_count=0
    for b in M:
        edges=[]
        for t in range(6):
            if t in I: continue
            succ=successor(b,I,t)
            if check: assert succ==brute_explanations(b,I,t),(b,I,t,succ)
            for N in succ.values():
                if N not in ids: ids[N]=len(M);M.append(N)
                edges.append((t,ids[N]));edge_count+=1
        out.append(edges)
    return M,out,edge_count

def augment(M,out):
    Z=[(0,0)]; seen=set(Z); ne=0
    for b,eta in Z:
        for t,d in out[b]:
            pending=eta or t==3
            release=M[d][0]>=1
            gamma=int(release and pending)
            new=(d,int(pending and not release))
            assert not gamma or new[1]==0
            if new not in seen: seen.add(new);Z.append(new)
            ne+=1
    return len(Z),ne

def counts(n,m,check=False):
    M,out,eb=brg(n,m,(4,),check)
    va,ea=augment(M,out)
    B1,_,e1=brg(n,m,(3,4),check)
    B2,_,e2=brg(n,m,(4,),check)
    assert (len(M),eb)==(len(B2),e2)
    assert va<=2*len(M) and ea<=2*eb
    return [n,m,len(M),eb,va,ea,len(B1),e1,len(B2),e2,len(B1)+len(B2),e1+e2]

if __name__=='__main__':
    for n,m in [(1,1),(2,2),(2,3),(3,2)]: counts(n,m,True)
    rows=[counts(n,m) for n,m in CASES]
    assert rows[0][2:10]==[8,11,11,15,4,4,8,11]
    assert rows[1][2:10]==[30,64,44,94,10,16,30,64]
    assert [r[4:6] for r in rows[:8]]==[[11,15],[44,94],[244,710],[776,2590],[1880,6798],[3860,14718],[7084,28054],[15215,62728]]
    p=Path(__file__).with_name('reference_counts.csv')
    with p.open('w',newline='') as f:
        w=csv.writer(f);w.writerow('n m V_base E_base V_A E_A V_1 E_1 V_2 E_2 V_two E_two'.split());w.writerows(rows)
    print(p)
    for r in rows: print(r)
