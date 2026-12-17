function C = RewardSARtotal()
C = -ones(2^15*3,1); %(98304,1); Reward NOT cost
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
                                                                % a1=200; a2=180; a3=160; a4=170; a5=300; b1=30; b2=60; b3=120; A1=100; A2=200; A3=50;
                                                                a1=200; a2=180; a3=160; a4=170; a5=300; b1=60; b2=120; b3=30; A1=100; A2=200; A3=50;
                                                                C(k) =  a1*xhH + a2*xhT + a3*xhE + a4*xhM + a5*xa + A1*d1 + A2*d2 + A3*d3 + b1*g1 + b2*g2 + b3*g3;
                                                                k = k + 1;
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
