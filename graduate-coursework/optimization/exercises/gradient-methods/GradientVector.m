function [G] = GradientVector(X)

G(1,1) = exp(X(1)) + 4 * X(1) + 2 * X(2);
G(2,1) = exp(X(2)) + 2 * X(1) + 2 * X(2);

global NumFunc
NumFunc = NumFunc + 4;
