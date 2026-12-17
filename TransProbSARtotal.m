function T = TransProbSARtotal()
T = -ones (98304,128*64); 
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
                                    for d1 = 0:1
                                        for d2 = 0:1
                                            for d3 = 0:1
                                                for g1 = 0:1
                                                    for g2 = 0:1
                                                        for g3 = 0:1
                                                            for xo = 0:2
                                                                j =1;
                                                                    for a = 1:4 % additional action
                                                                        for xhHn = 0:1
                                                                            for xhTn = 0:1
                                                                                for xhEn = 0:1
                                                                                    for xhMn = 0:1
                                                                                        for xan = 0:1      
                                                                                            for d1n = 0:1
                                                                                                for d2n = 0:1
                                                                                                    for d3n = 0:1
                                                                                                        for g1n = 0:1
                                                                                                            for g2n = 0:1
                                                                                                                for g3n = 0:1
                                                                                                                    xbHn = (a==1)+xbH*(a>1);
                                                                                                                    xbTn = (a==2)+xbT*(a~=2);
                                                                                                                    xbEn = (a==3)+xbE*(a~=3);
                                                                                                                    xbMn = (a==4)+xbM*(a<4);
                                                                                                                    T(k,j) = probcalcSARtotal(xhH,xhT,xhE,xhM,xbHn,xbTn,xbEn,xbMn,xa,d1,d2,d3,g1,g2,g3,xo,xhHn,xhTn,xhEn,xhMn,xan,d1n,d2n,d3n,g1n,g2n,g3n);
                                                                                                                j = j + 1;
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
