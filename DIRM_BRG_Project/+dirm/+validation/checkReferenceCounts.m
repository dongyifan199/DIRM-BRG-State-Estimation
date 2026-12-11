function checkReferenceCounts(results,referenceFile)
% Independent Python reference counts (no timing values).
ref=readtable(referenceFile);
cols={'V_base','E_base','V_A','E_A','V_1','E_1','V_2','E_2','V_two','E_two'};
matched=0;
for i=1:height(results)
    j=find(ref.n==results.n(i) & ref.m==results.m(i),1);
    if ~isempty(j)
        assert(isequal(results{i,cols},ref{j,cols}), ...
            'Reference graph count mismatch at n=%d,m=%d.',results.n(i),results.m(i));
        matched=matched+1;
    end
end
fprintf('Reference graph counts verified for %d/%d cases.\n',matched,height(results));
end
