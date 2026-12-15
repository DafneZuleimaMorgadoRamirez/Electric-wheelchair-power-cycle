% Create data vectors from plot
% I was given a plot and I needed the data that my collaborator could not find

h = gcf; %current figure handle
axesObjs = get(h, 'Children');  %axes handles
dataObjs = get(axesObjs, 'Children'); %handles to low-level graphics objects in axes
objTypes = get(dataObjs, 'Type');  %type of low-level graphics object
%dataObjs = axesObjs.Children;
xdata = get(dataObjs, 'XData');  %data from low-level grahics objects
ydata = get(dataObjs, 'YData');
xdata=xdata';
ydata=ydata';

x1=xdata{1,1}';
y1=ydata{1,1}';

x2=xdata{2,1}';
y2=ydata{2,1}';

x3=xdata{3,1}';
y3=ydata{3,1}';

x4=xdata{4,1}';
y4=ydata{4,1}';

x5=xdata{5,1}';
y5=ydata{5,1}';

x6=xdata{6,1}';
y6=ydata{6,1}';

createfigure6vectors(x1,y1,x2,y2,x3,y3,x4,y4,x5,y5,x6,y6,'Time (s)','Distance (m)');

plot(xdata,ydata)
