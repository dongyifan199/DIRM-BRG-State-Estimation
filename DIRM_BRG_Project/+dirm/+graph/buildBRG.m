function G=buildBRG(Pre,C,M0,P)
% Paper Section II-B: vertices are basis markings, edges are (source,t,target).
% Every edge is obtained from a componentwise minimal explanation vector.
% No reachability graph is precomputed. Markings stored columnwise.
np=numel(M0); cap=128; M=zeros(np,cap); M(:,1)=M0;
E=zeros(cap,3); Y=zeros(cap,numel(P.I)); out=cell(1,cap);
idx=containers.Map('KeyType','char','ValueType','double'); idx(dirm.graph.markingKey(M0))=1;
nv=1; ne=0; h=1; CI=C(:,P.I);
while h<=nv
    b=M(:,h); local=zeros(1,numel(P.E)); nl=0;
    for t=P.E
        [ok,y]=dirm.graph.minimalExplanation(b,Pre(:,t),P);
        if ~ok, continue; end
        enabled=b+CI*y;
        assert(all(enabled>=Pre(:,t)));
        next=enabled+C(:,t); k=dirm.graph.markingKey(next);
        if isKey(idx,k)
            j=idx(k);
        else
            nv=nv+1; j=nv; idx(k)=j;
            if nv>size(M,2), M(:,end+1:2*size(M,2))=0; out{size(M,2)}=[]; end
            M(:,j)=next;
        end
        ne=ne+1;
        if ne>size(E,1)
            newcap=2*size(E,1); E(newcap,3)=0;
            if ~isempty(P.I), Y(newcap,numel(P.I))=0; end
        end
        E(ne,:)=[h,t,j]; Y(ne,:)=y(:).'; nl=nl+1; local(nl)=ne;
    end
    out{h}=local(1:nl); h=h+1;
end
G.M=M(:,1:nv); G.E=E(1:ne,:); G.Y=Y(1:ne,:); G.out=out(1:nv); G.I=P.I; G.Eset=P.E;
end
