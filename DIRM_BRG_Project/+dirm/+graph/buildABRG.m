function [A,G]=buildABRG(Pre,C,M0,P,Ar,br,Tr)
G=dirm.graph.buildBRG(Pre,C,M0,P); A=dirm.graph.augmentBRG(G,Ar,br,Tr);
end
