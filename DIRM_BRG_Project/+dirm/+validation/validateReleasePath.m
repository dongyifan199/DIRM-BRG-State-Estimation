function validateReleasePath(Pre,C,P,Ar,br,Tr)
M0=[0;1;0;0;1;0;0]; [A,G]=dirm.graph.buildABRG(Pre,C,M0,P,Ar,br,Tr);
expected=[0 0 0 1]; path=[4 2 3 6]; v=1;
for j=1:numel(path)
    e=find(A.E(:,1)==v & A.E(:,2)==path(j) & A.E(:,3)==expected(j));
    assert(numel(e)==1); v=A.E(e,4);
end
assert(A.Z(v,2)==0 && isequal(G.M(:,A.Z(v,1)),[1;0;0;0;1;0;0]));
% Also verify the uncompressed original firing sequence.
M=M0; for t=[4 2 5 3 6], assert(all(M>=Pre(:,t))); M=M+C(:,t); end
assert(isequal(M,[1;0;0;0;1;0;0]));
end
