function T = TransProbSAR2()
T = -ones (1536,32*4); %(1536,32*4)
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
                                        j =1;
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
                                                                T(k,j) = probcalcSAR2(xhH, xhT, xhE, xhM, xbHn, xbTn, xbEn, xbMn, xa, xo, xhHn,xhTn,xhEn,xhMn,xan);
                                                                j = j + 1;
                                                            end
                                                        end
                                                    end
                                               end
                                            end
                                            if sum(T(k,j-32:j-1))==0
                                            disp('error');
                                            end
                                            T(k,j-32:j-1) = T(k,j-32:j-1)./sum(T(k,j-32:j-1));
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