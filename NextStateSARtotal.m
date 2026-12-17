function N = NextStateSARtotal()
N = -ones(98304,192); % (98304,128+64);
k = 1;
for xhH = 0:1
    for xhT = 0:1
        for xhE = 0:1
            for xhM = 0:1
                for xbH = 0:1
                    for xbT = 0:1
                        for xbE = 0:1
                            for xbM = 0:1
                                for xa = 0:1
                                    for xo = 0:2
                                        for d1 = 0:1
                                            for d2 = 0:1
                                                for d3 = 0:1
                                                    for g1 = 0:1
                                                        for g2 = 0:1
                                                            for g3 = 0:1
                                                                N(k,1:128) = emotionNext(d1,d2,d3,g1,g2,g3,xo,xbH,xbT,xbE,xbM);
                                                                N(k,129:192) = driveNext(xhH,xhT,xhE,xhM,xbH,xbT,xbE,xbM,xa,xo);
                                                                k = k+1;
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end
