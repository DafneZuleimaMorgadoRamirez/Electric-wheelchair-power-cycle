function aModified=MakePositive(a)
[m,n]=size(a);
for i=1:m
    for j=1:n
        if a(i,j)<0
            a(i,j)=a(i,j)*-1;
        end
    end
end
aModified=a;
end
