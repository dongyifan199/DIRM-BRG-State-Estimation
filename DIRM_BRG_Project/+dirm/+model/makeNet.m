function N = makeNet()
% Original LPN, with t6 explicit in every graph.
% Rows p1,...,p7; columns t1,...,t6.
Pre = [1 0 0 0 0 0;
       0 1 0 0 0 0;
       0 0 1 0 0 0;
       0 0 0 0 0 1;
       0 0 0 1 0 0;
       0 0 0 0 1 0;
       0 0 1 0 0 0];
Post = [0 0 0 0 0 1;
        1 0 0 0 0 0;
        0 1 0 0 0 0;
        0 0 1 0 0 0;
        0 0 1 0 0 0;
        0 0 0 1 0 0;
        0 0 0 0 1 0];
C = Post-Pre;
To = [1 2 3]; Tr = 4; Tu = [5 6];
Ar = [-1 0 0 0 0 0 0]; br = -1;
IA = 5; I1 = [4 5]; I2 = 5;
assert(all(Ar*C(:,I1)==0) && all(Ar*C(:,I2)==0));
assert(~any(ismember(6,[IA I1 I2])));
assert(isequal(sort([To Tr Tu]),1:6));
assert(all(Ar*C(:,IA)==0));
assert(all([ones(1,4) zeros(1,3)]*C==0));
assert(all([zeros(1,4) ones(1,3)]*C==0));
% The same exact minimal-explanation routine is used for all partitions.
PA = dirm.model.makePartition(Pre,Post,IA);
P1 = dirm.model.makePartition(Pre,Post,I1);
P2 = dirm.model.makePartition(Pre,Post,I2);

N.Pre=Pre; N.Post=Post; N.C=C;
N.To=To; N.Tr=Tr; N.Tu=Tu;
N.labels={'a','c','b','h','',''};
N.labelsHidden={'a','c','b','','',''};
N.labelsRelease=N.labels;
N.Ar=Ar; N.br=br; N.PA=PA; N.P1=P1; N.P2=P2;
end
