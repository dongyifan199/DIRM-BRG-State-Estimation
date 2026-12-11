function [ok,y]=minimalExplanation(M,need,P)
% Exact for acyclic unit state-machine implicit subnet, unique producer
% per place. Work backward from the explicit transition's token demand.
% Any feasible vector must supply each deficit through its sole producer;
% recursively propagating deficits upstream yields the least feasible vector.
% Firing the vector in forward topological order realizes the explanation.
y=zeros(numel(P.I),1); demand=need; ok=true;
for p=fliplr(P.topo)
    deficit=max(0,demand(p)-M(p));
    if deficit>0
        j=P.producer(p);
        if j==0, ok=false; return; end
        y(j)=deficit;
        a=P.src(j); demand(a)=demand(a)+deficit;
    end
end
end
