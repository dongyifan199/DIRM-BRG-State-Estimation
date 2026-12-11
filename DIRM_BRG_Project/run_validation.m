function run_validation()
% Test graph construction and minimal explanation vectors without timing.
N=dirm.model.makeNet();
dirm.validation.validateBenchmark(N);
end
