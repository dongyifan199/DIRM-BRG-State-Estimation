function validateMinimalVectors(G,Pre,C,P)
% Independent exhaustive enumeration of reachable implicit Parikh vectors
% at every basis marking (small k only), followed by Pareto-minimality.
q=numel(P.I);
for b=1:size(G.M,2)
    M=G.M(:,b); Y=zeros(1,q); marks=M; seen=containers.Map('KeyType','char','ValueType','double'); seen(dirm.graph.markingKey(Y(1,:)))=1;
    h=1;
    while h<=size(Y,1)
        for j=1:q
            t=P.I(j);
            if all(marks(:,h)>=Pre(:,t))
                v=Y(h,:); v(j)=v(j)+1; k=dirm.graph.markingKey(v);
                if ~isKey(seen,k)
                    Y(end+1,:)=v; marks(:,end+1)=marks(:,h)+C(:,t); %#ok<AGROW>
                    seen(k)=size(Y,1);
                end
            end
        end
        h=h+1;
    end
    for t=P.E
        cand=Y(all(bsxfun(@ge,marks,Pre(:,t)),1),:); minimal=true(size(cand,1),1);
        for a=1:size(cand,1)
            minimal(a)=~any(all(bsxfun(@le,cand,cand(a,:)),2)&any(bsxfun(@lt,cand,cand(a,:)),2));
        end
        truth=cand(minimal,:); actual=G.Y(G.E(:,1)==b & G.E(:,2)==t,:);
        assert(isequal(sortrows(truth),sortrows(actual)), 'Minimal explanation validation failed.');
    end
end
end
