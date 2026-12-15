%To fine tune the power cycle data specifically for the IEEE paper Morgado Ramirez, D. Z.,
%Rasha, L., Barbareschi, G., Suzuki, T., Caplan, I., McKinnon, I., Brett, D. J. L., & Holloway, C.
%(2019). Adjusted method to calculate an electric wheelchair power cycle: fuel cell implementation
%example. Journal of Energy Storage, 23, 371–380. https://doi.org/10.1016/j.est.2019.01.027

%Reference .mat file for these calculations is: Power Cycle Construction Plot DATA edited.mat
%Calculate average to sections where horizontal lines are desired
ind1(:,1)=mean(y(177:967));
ind2(:,1)=mean(y(1094:1404));
ind3(:,1)=mean(y(1445:2189));
ind4(:,1)=mean(y(2439:2816));
ind5(:,1)=mean(y(3203:4034));
ind6(:,1)=mean(y(4119:4449));
ind7(:,1)=mean(y(4469:5245));
ind8(:,1)=mean(y(5374:5672));

yEdited=vertcat(y(1:176),ind1,y(968:1093),ind2,y(1405:1444),ind3,y(2190:2438),...
    ind4,y(2817:3202),ind5,y(4035:4118),ind6,y(4450:4468),ind7,y(5246:5373),ind8,y(5673:5847));

plot(x,yEdited);

%% Power cycle construction and comparisons with data from collaborator's file

%Load file "Selected microtrips for power readings and splines.mat"
%remove zeros from data while concatenating it to be able to plot it
pc1xx=vertcat(xFlatSurface',xSlopeAscend61',xLatSlope25',xLatSlope4',xLatSlope25',xFlatSurface',xSlopeAscend61');

%Same power cycle collaboratir built but without stop after slope 2.5%
pc1y=vertcat(nonzeros(yFlatSurface'),nonzeros(ySlopeAscend61'),nonzeros(yLatSlope25'),...
    nonzeros(yLatSlope4'),nonzeros(yLatSlope25'),nonzeros(yFlatSurface'),nonzeros(ySlopeAscend61'));
pc1x=0:0.01:3000;
pc1x=pc1x(1:length(pc1y));
plot(pc1x,pc1y)

% %New power cycle including desdend slope "PowerCycle v2"
% pc2y=vertcat(nonzeros(yFlatSurface'),nonzeros(ySlopeAscend61'),nonzeros(yLatSlope25'),...
%     nonzeros(yLatSlope4'),nonzeros(yLatSlope25'),nonzeros(yFlatSurface'),...
%     nonzeros(ySlopeAscend61'),nonzeros(ySlopeDescend'));
% pc2x=0:0.01:3000;
% pc2x=pc2x(1:length(pc2y));
% plot(pc2x,pc2y)
% 
% plot(pc1x,pc1y,pc2x,pc2y)
% pc2x=pc2x';

%To remove the beginning of the microtrips just before the peak power appears
%a=LatSlope 2.5% b=LatSlope 4% c=Slope Ascending 6.1% d=Slope Ascending 12%
%e=Slope descending 6.1% f=flat surface
xa=xLatSlope25(20:1521);    ya=yLatSlope25(20:1521);
xb=xLatSlope4(1:1090);      yb=yLatSlope4(1:1090);
xc=xSlopeAscend61(25:904);  yc=ySlopeAscend61(25:904);
xd=xSlopeAscend12(37:664);  yd=ySlopeAscend12(37:664);
xe=xSlopeDescend(127:1036); ye=ySlopeDescend(127:1036);
xf=xFlatSurface(26:1180);   yf=yFlatSurface(26:1180);

%Cutting arrays to match length (time duration (s) of velocity)
indxa=xa<9.4; yaV=ya(indxa);%9.21=LatSlope=a 2.5%
indxb=xb<11.44; ybV=yb(indxb);%11.61=LatSlope=b 4%
indxc=xc<8.22; ycV=yc(indxc);%8.26=Slope Ascending=c 6.1%
indxd=xd<6.21; ydV=yd(indxd);%6.54=Slope Ascending 12%=d
indxe=xe<8.00; yeV=ye(indxe);%7.99=Slope descending=e 6.1%
indxf=xf<9.92; yfV=yf(indxf);%10.07=flat %surface=f

% Create figure
figure1 = figure;
% Create axes
axes1 = axes('Parent',figure1);
hold(axes1,'on');
% Create plot
plot(yaV,'DisplayName','LatSlope 2.5%');
plot(ybV,'DisplayName','LatSlope 4%');
plot(ycV,'DisplayName','SlopeAscend 6.1%');
plot(ydV,'DisplayName','SlopeAscend 12%');
plot(yeV,'DisplayName','SlopeDescend 6.1%');
plot(yfV,'DisplayName','Flat surface');
box(axes1,'on');

%pc2yTime Adjusted is the power cycle built based on microtrips power cut
%to the time we have available for the velocities, that were calculated on
%xsens data
%pc1xx=vertcat(xFlatSurface',xSlopeAscend61',xLatSlope25',xLatSlope4',xLatSlope25',xFlatSurface',xSlopeAscend61',xSlopeAscend12');

pc2yTimeAdjusted=vertcat(yfV,ycV,yaV,ybV,yaV,yfV,ycV,ydV);
pc2ytime=pc2x(1:length(pc2yTimeAdjusted));
plot(pc2ytime,pc2yTimeAdjusted)

%% Use NewPower, NewTime and NewVelocity to calculate the same my collaborator tested in Excel, but I do it here in Matlab
Mv1=234; Mv2=274; fr=0.013; g=9.81; pair=1.225; Af=1; Cd=0.6; nt1=0.6; nt2=0.8;

dV=vertcat(0,diff(NewVelocity)); dt=vertcat(0,diff(NewTime));
Ffric1=Mv1*fr*g; Ffric2=Mv2*fr*g;
Faero=(NewVelocity.^2)*0.5*pair*Cd*Af;
Facc1=(dV./dt).*Mv1; Facc2=(dV./dt).*Mv2; Facc1(1,1)=0; Facc2(1,1)=0;
Pwheels1=NewVelocity.*(Ffric1+Faero+Facc1);
Pwheels2=NewVelocity.*(Ffric2+Faero+Facc2);
Pe11=Pwheels1*nt1;
Pe21=Pwheels2*nt1;
Pe12=Pwheels1*nt2;
Pe22=Pwheels2*nt2;

figure;
plot(NewTime,Pe11)
hold
plot(NewTime,Pe21)
plot(NewTime,Pe12)
plot(NewTime,Pe22)
plot(NewTime,NewPower)
plot(NewTime,fNewPower)
plot(NewTime,MAout4);
yyaxis right
plot(NewTime,NewVelocity)
