function [results,rawTimings] = measureConstruction(N,cases,nRep)
% Measure full A-BRG build and each independently constructed conventional BRG.
Pre=N.Pre; C=N.C; PA=N.PA; P1=N.P1; P2=N.P2; Ar=N.Ar; br=N.br; Tr=N.Tr;
% Warm-up all three construction paths before timing.
M0 = dirm.model.initialMarking(1,1);
[~,~] = dirm.graph.buildABRG(Pre,C,M0,PA,Ar,br,Tr);
G = dirm.graph.buildBRG(Pre,C,M0,P1); G = dirm.graph.buildBRG(Pre,C,M0,P2); clear G
nc = size(cases,1); data = zeros(nc,16); raw = zeros(nc*nRep,5);
for i=1:nc
    n = cases(i,1); m = cases(i,2); M0=dirm.model.initialMarking(n,m);
    times = zeros(nRep,3); stats = zeros(nRep,8);
    for r=1:nRep
        % Rotate order to reduce systematic warm-up/order effects.
        order = mod((0:2)+r-1,3)+1;
        for s=order
            switch s
                case 1
                    tic; [A,G] = dirm.graph.buildABRG(Pre,C,M0,PA,Ar,br,Tr); times(r,1)=toc;
                    stats(r,1:4)=[size(G.M,2),size(G.E,1),size(A.Z,1),size(A.E,1)];
                    assert(size(A.Z,1)<=2*size(G.M,2) && size(A.E,1)<=2*size(G.E,1));
                    clear A G
                case 2
                    tic; G=dirm.graph.buildBRG(Pre,C,M0,P1); times(r,2)=toc;
                    stats(r,5:6)=[size(G.M,2),size(G.E,1)]; clear G
                case 3
                    tic; G=dirm.graph.buildBRG(Pre,C,M0,P2); times(r,3)=toc;
                    stats(r,7:8)=[size(G.M,2),size(G.E,1)]; clear G
            end
        end
        assert(isequal(stats(r,:),stats(1,:)), 'Nonrepeatable graph counts.');
        assert(isequal(stats(r,1:2),stats(r,7:8)), 'BRG-2 must match underlying BRG counts.');
        raw((i-1)*nRep+r,:)=[n m times(r,:)];
    end
    a=stats(1,:); t=median(times,1); total=median(times(:,2)+times(:,3));
    data(i,:)=[n m a a(5)+a(7) a(6)+a(8) t total];
    fprintf('n=%d, m=%d: A-BRG %d/%d, two BRGs %d/%d; %.6g vs %.6g s\n', ...
        n,m,a(3),a(4),a(5)+a(7),a(6)+a(8),t(1),total);
end
results=array2table(data,'VariableNames',{'n','m','V_base','E_base', ...
    'V_A','E_A','V_1','E_1','V_2','E_2','V_two','E_two', ...
    'Time_A_s','Time_1_s','Time_2_s','Time_two_s'});
results.Time_ratio_A_over_two=results.Time_A_s./results.Time_two_s;
rawTimings=array2table(raw,'VariableNames',{'n','m','Time_A_s','Time_1_s','Time_2_s'});
rawTimings.Repetition=repmat((1:nRep).',size(cases,1),1);
rawTimings.Time_two_s=rawTimings.Time_1_s+rawTimings.Time_2_s;
end
