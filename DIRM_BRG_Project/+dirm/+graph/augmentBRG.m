function A=augmentBRG(G,Ar,br,Tr)
% Definition 2. Construct ONLY reachable augmented vertices from (M0,0).
% Z rows: [basis vertex ID, eta]; E rows: [source,t,gamma,target].
nb=size(G.M,2); neB=size(G.E,1);
Z=zeros(2*nb,2); E=zeros(2*neB,4); ids=zeros(nb,2);
release=all(bsxfun(@le,Ar*G.M,br),1);
Z(1,:)=[1 0]; ids(1,1)=1; nv=1; ne=0; h=1;
while h<=nv
    b=Z(h,1); eta=Z(h,2);
    for e=G.out{b}
        t=G.E(e,2); bp=G.E(e,3);
        pending=(eta==1)||ismember(t,Tr);
        gamma=double(release(bp)&&pending);
        etap=double(~release(bp)&&pending);
        j=ids(bp,etap+1);
        if j==0
            nv=nv+1; j=nv; ids(bp,etap+1)=j; Z(j,:)=[bp,etap];
        end
        ne=ne+1; E(ne,:)=[h,t,gamma,j];
    end
    h=h+1;
end
A.Z=Z(1:nv,:); A.E=E(1:ne,:);
end
