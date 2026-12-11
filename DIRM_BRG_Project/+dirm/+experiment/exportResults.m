function exportResults(results,rawTimings,nRep,outputDir)
if ~exist(outputDir,'dir'), mkdir(outputDir); end
writetable(results,fullfile(outputDir,'results.csv'));
writetable(rawTimings,fullfile(outputDir,'raw_timings.csv'));
fid=fopen(fullfile(outputDir,'environment.txt'),'w');
assert(fid>=0,'Could not write environment record.');
closer=onCleanup(@()fclose(fid)); %#ok<NASGU>
fprintf(fid,'Implicit partitions: A={t5}; BRG-1={t4,t5}; BRG-2={t5}\n');
fprintf(fid,'MATLAB: %s\nComputer: %s\nRepetitions: %d\nDate: %s\n', ...
    version,computer,nRep,datestr(now,31));
fprintf(fid,'Time_two = median of paired BRG-1 + BRG-2 times.\n');
fprintf(fid,'Offline construction only; graphs built independently.\n');
fprintf(fid,'A-BRG time includes its underlying BRG.\n');
fprintf(fid,'Additional two-BRG release tracking/synchronization costs excluded.\n');
end
