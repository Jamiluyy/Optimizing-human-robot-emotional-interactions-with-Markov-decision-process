function N = driveNext(xhH,xhT,xhE,xhM,xbH,xbT,xbE,xbM,xa,xo)
M = ones(1,64);
z = 1;
for d1n = 0:1
    for d2n = 0:1
        for d3n = 0:1
            for g1n = 0:1
                for g2n = 0:1
                    for g3n = 0:1
                        M(z) = S2indexSARtotal([xhH,xhT,xhE,xhM,xbH,xbT,xbE,xbM,xa,xo,d1n,d2n,d3n,g1n,g2n,g3n]); % xon ?
                        z = z + 1;
                    end
                end
            end
        end
    end
end
N = M;