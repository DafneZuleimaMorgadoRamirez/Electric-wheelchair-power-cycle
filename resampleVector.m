function newvector=resampleVector(vector,newlen)
len=length(vector);
x=1:len;x=x';y=vector;
xx=1:(len-1)/(newlen-1):len;
xx=xx';
yy=interp1(x,y,xx,'spline'); %interpolation with a spline to change sampling rate of any data
newvector=yy;
end