function [cases,group] = defaultCases()
% Balanced scaling, then matched-total asymmetric pairs.
k=[1;2;4;6;8;10;12;15];
asym=[2 8;8 2;4 12;12 4;5 15;15 5;10 20;20 10];
cases=[k k;asym];
group=[repmat({'balanced'},numel(k),1);repmat({'asymmetric'},size(asym,1),1)];
end
