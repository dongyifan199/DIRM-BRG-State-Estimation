function validateBenchmark(N)
% Check exact minimal explanations by exhaustive enumeration in small nets.
% Include asymmetric cases so no assumption n=m enters graph construction.
cases=[1 1;2 2;2 3;3 2];
for i=1:size(cases,1)
    M0=dirm.model.initialMarking(cases(i,1),cases(i,2));
    partitions={N.PA,N.P1,N.P2}; counts=zeros(1,8);
    for s=1:3
        G=dirm.graph.buildBRG(N.Pre,N.C,M0,partitions{s});
        dirm.validation.validateMinimalVectors(G,N.Pre,N.C,partitions{s});
        if s==1
            A=dirm.graph.augmentBRG(G,N.Ar,N.br,N.Tr);
            counts(1:4)=[size(G.M,2),size(G.E,1),size(A.Z,1),size(A.E,1)];
            assert(counts(3)<=2*counts(1) && counts(4)<=2*counts(2));
        else
            counts(2*s+1:2*s+2)=[size(G.M,2),size(G.E,1)];
        end
    end
    assert(isequal(counts(1:2),counts(7:8)));
    if i==1
        assert(isequal(counts,[8 11 11 15 4 4 8 11]),'Original example count mismatch.');
        dirm.validation.validateReleasePath(N.Pre,N.C,N.PA,N.Ar,N.br,N.Tr);
    elseif i==2
        assert(isequal(counts,[30 64 44 94 10 16 30 64]));
    end
end
fprintf('Validation passed for (1,1), (2,2), (2,3), (3,2).\n');
end
