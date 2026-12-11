function results = run_benchmark(cases,nRep,outputDir)
% Run from the project root; no extra MATLAB toolboxes required.
% results=run_benchmark;                           % all 16 cases
% results=run_benchmark([1 1;2 8;8 2],5);           % custom cases
% results=run_benchmark([],7,'my_results');         % custom output directory
root=fileparts(mfilename('fullpath'));
if nargin<1 || isempty(cases)
    cases=dirm.experiment.defaultCases();
end
if nargin<2 || isempty(nRep), nRep=5; end
if nargin<3 || isempty(outputDir), outputDir=fullfile(root,'results'); end
validateattributes(cases,{'numeric'},{'2d','ncols',2,'integer','positive','finite'});
validateattributes(nRep,{'numeric'},{'scalar','integer','positive','finite'});
cases=double(cases);
N=dirm.model.makeNet();
dirm.validation.validateBenchmark(N);
[results,rawTimings]=dirm.experiment.measureConstruction(N,cases,nRep);
% Compare against independently computed graph counts wherever available.
dirm.validation.checkReferenceCounts(results,fullfile(root,'reference','reference_counts.csv'));
dirm.experiment.exportResults(results,rawTimings,nRep,outputDir);
disp(results(:,{'n','m','V_A','E_A','V_two','E_two','Time_A_s','Time_two_s','Time_ratio_A_over_two'}));
fprintf('Results saved to %s\n',outputDir);
end
