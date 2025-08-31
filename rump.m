% Rump's polynomial example in MATLAB

x = 77617;
y = 33096;

f = @(x,y) (1335 - 4*x^2)*y^6 + 4 * x^2 * (11*x^2*y^2 - 121*y^4 - 2) + 22*y^8;

f(x,y)
f(int64(x),int64(y))
