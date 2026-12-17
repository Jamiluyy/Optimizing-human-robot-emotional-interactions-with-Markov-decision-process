function M = emotionNext(d1,d2,d3,g1,g2,g3,xo,xbH,xbT,xbE,xbM)
M = ones(1,128); % 512
z = 1;
for a = 1:4
    for xhHn = 0:1
        for xhTn = 0:1
            for xhEn = 0:1
                for xhMn = 0:1
                    for xan = 0:1
                        xbHn = (a==1)+xbH*(a>1);
                        xbTn = (a==2)+xbT*(a~=2);
                        xbEn = (a==3)+xbE*(a~=3);
                        xbMn = (a==4)+xbM*(a<4);
                        M(z) = S2indexSARtotal([xhHn,xhTn,xhEn,xhMn,xbHn,xbTn,xbEn,xbMn,xan,xo,d1,d2,d3,g1,g2,g3]);
                        z = z + 1;
                    end
                end
            end
        end
    end
end