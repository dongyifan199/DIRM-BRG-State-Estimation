function M0 = initialMarking(n,m)
% M0 = n*p2 + m*p5; both token populations are independently variable.
validateattributes(n,{'numeric'},{'scalar','integer','positive','finite'});
validateattributes(m,{'numeric'},{'scalar','integer','positive','finite'});
M0=[0;double(n);0;0;double(m);0;0];
end
