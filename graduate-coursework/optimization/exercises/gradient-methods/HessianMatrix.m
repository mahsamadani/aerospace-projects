function [J] = HessianMatrix(X)

J(1,1) = exp(X(1)) + 4;
J(1,2) = 2;
J(2,1) = 2;
J(2,2) = exp(X(2)) + 2;

global NumFunc
NumFunc = NumFunc + 5;
