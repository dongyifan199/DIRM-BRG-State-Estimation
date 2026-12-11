function P=makePartition(Pre,Post,I)
% For the present example all implicit transitions are unit state-machine
% arcs and each place has at most one implicit predecessor transition.
% A topological ordering gives the exact unique minimal explanation (if any).
np=size(Pre,1); nt=size(Pre,2); I=I(:).';
P.I=I; P.E=setdiff(1:nt,I,'stable');
P.src=zeros(1,numel(I)); P.dst=P.src; P.producer=zeros(1,np);
indeg=zeros(1,np);
for j=1:numel(I)
    t=I(j); a=find(Pre(:,t)); b=find(Post(:,t));
    assert(numel(a)==1 && numel(b)==1 && Pre(a,t)==1 && Post(b,t)==1, ...
        'Specialized routine requires unit state-machine implicit transitions.');
    assert(P.producer(b)==0,'Multiple implicit producers not supported.');
    P.src(j)=a; P.dst(j)=b; P.producer(b)=j; indeg(b)=indeg(b)+1;
end
q=find(indeg==0); q=q(:).'; head=1;
while head<=numel(q)
    p=q(head); head=head+1;
    for j=find(P.src==p)
        d=P.dst(j); indeg(d)=indeg(d)-1;
        if indeg(d)==0, q(end+1)=d; end %#ok<AGROW>
    end
end
assert(numel(q)==np,'Implicit subnet must be acyclic.');
P.topo=q;
end
