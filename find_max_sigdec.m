function y = find_max_sigdec(x)
y = 0;
A = size(x);
for ii = 1:A(1);
    for jj = 1:A(2)
    z(ii,jj) = sprintf("%.9f",x(ii,jj));
    w = char(z(ii,jj));
    B = size(w);
    increment1 = 0;
    increment2 = 0;
    while w((B(2)-increment2)) == '0'
        increment2 = increment2 + 1;
    end
    for kk = 1:B(2)
        increment1 = increment1 + 1;
        if w(kk) == '.'
            SigFig1 = B(2) - increment1 - increment2;
            if SigFig1 > y
                y = SigFig1
            end
        end
    end
    end
end