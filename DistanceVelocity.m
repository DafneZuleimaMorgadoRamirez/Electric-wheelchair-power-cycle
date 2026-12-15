% Description: Basic steps to filter and calculate velocity or distance from XSENS
% attached to wheel of electric/power wheelchair.
% Input: Matrixes T1 to T18 with all subjects and trials
% Output:	Velocity, Distance
% Author:	Dafne Morgado, UCL
% Date:     Aug 31st, 2017
% Last Changes:	Sept 6th, 2017
% Version:	1.00

%% Using previously selected microtrips, distance, time calculated by my collaborator

%Load "Selected microtrip distances and times.mat"
%x (time,s) and y (distance, m) data numbering correspond to:
% 1 -> flat surface
% 2 -> slope descending 6.1%
% 3 -> slope ascending 12%
% 4 -> slope ascending 6.1%
% 5 -> lateral slope 4%
% 6 -> lateral slope 2.5%

%velocity calculation (m/s)
for i=1:length(y1)
    v1(i,1)=y1(i,1)/x1(i,1);
end
for i=1:length(y2) 
    v2(i,1)=y2(i,1)/x2(i,1);
end
for i=1:length(y3)
    v3(i,1)=y3(i,1)/x3(i,1);
end
for i=1:length(y4)
    v4(i,1)=y4(i,1)/x4(i,1);
end
for i=1:length(y5)
    v5(i,1)=y5(i,1)/x5(i,1);
end
for i=1:length(y6)
    v6(i,1)=y6(i,1)/x6(i,1);
end

%plot distance
createfigure6vectors(x1,y1,x2,y2,x3,y3,x4,y4,x5,y5,x6,y6,'Time (s)','Distance (m)');
%plot velocity
createfigure6vectors(x1,v1,x2,v2,x3,v3,x4,v4,x5,v5,x6,v6,'Time (s)','Velocity (m/s)');

%% General fixed variables intrinsic to experimental data acquisition conditions
sampFreq=75; %xsens sampling frequency
wheelDiam=0.34; %Wheelchair diameter (meters)

%% Exploration and filtering of data

%Plot to see what you have, any anomalies with the data to be registered
%Low pass filter with filfilt
samplfreq1=75;  Fc2=5; N=5; ftype='low'; nyquistfreq=samplfreq1/2;
[b,a]=butter(N,Fc2/nyquistfreq,ftype);
aa=9768; %greater number of columns among trials
bb=216; %greater number of columns among trials
%pad arrays to be able to concatenate later
T1pad=padarray(T1,[aa-size(T1,1) bb-size(T1,2)],0,'post');
T2pad=padarray(T2,[aa-size(T2,1) bb-size(T2,2)],0,'post');
T3pad=padarray(T3,[aa-size(T3,1) bb-size(T3,2)],0,'post');
T4pad=padarray(T4,[aa-size(T4,1) bb-size(T4,2)],0,'post');
T5pad=padarray(T5,[aa-size(T5,1) bb-size(T5,2)],0,'post');
T6pad=padarray(T6,[aa-size(T6,1) bb-size(T6,2)],0,'post');
T7pad=padarray(T7,[aa-size(T7,1) bb-size(T7,2)],0,'post');
T8pad=padarray(T8,[aa-size(T8,1) bb-size(T8,2)],0,'post');
T9pad=padarray(T9,[aa-size(T9,1) bb-size(T9,2)],0,'post');
T10pad=padarray(T10,[aa-size(T10,1) bb-size(T10,2)],0,'post');
T11pad=padarray(T11,[aa-size(T11,1) bb-size(T11,2)],0,'post');
T12pad=padarray(T12,[aa-size(T12,1) bb-size(T12,2)],0,'post');
T13pad=padarray(T13,[aa-size(T13,1) bb-size(T13,2)],0,'post');
T14pad=padarray(T14,[aa-size(T14,1) bb-size(T14,2)],0,'post');
T15pad=padarray(T15,[aa-size(T15,1) bb-size(T15,2)],0,'post');
T16pad=padarray(T16,[aa-size(T16,1) bb-size(T16,2)],0,'post');
T17pad=padarray(T17,[aa-size(T17,1) bb-size(T17,2)],0,'post');
T18pad=padarray(T18,[aa-size(T18,1) bb-size(T18,2)],0,'post');

%Concatenate data to matrixes T1s to T18S (selected columns for selected variables)
%and filter where columns 1-8 Acc_X, 9-16 Acc_Y, 17-24 Gyr_Z, 25-32 Yaw
for i=[3 30 57 84 111 138 165 192 4 31 58 85 112 139 166 193 11 38 65 92 119 ...
        146 173 200 24 51 78 105 132 159 186 213];
    if i==3
        j=1;
        T1S(:,j)=filtfilt(b,a,T1pad(:,i)); T10S(:,j)=filtfilt(b,a,T10pad(:,i));
        T2S(:,j)=filtfilt(b,a,T2pad(:,i)); T11S(:,j)=filtfilt(b,a,T11pad(:,i));
        T3S(:,j)=filtfilt(b,a,T3pad(:,i)); T12S(:,j)=filtfilt(b,a,T12pad(:,i));
        T4S(:,j)=filtfilt(b,a,T4pad(:,i)); T13S(:,j)=filtfilt(b,a,T13pad(:,i));
        T5S(:,j)=filtfilt(b,a,T5pad(:,i)); T14S(:,j)=filtfilt(b,a,T14pad(:,i));
        T6S(:,j)=filtfilt(b,a,T6pad(:,i)); T15S(:,j)=filtfilt(b,a,T15pad(:,i));
        T7S(:,j)=filtfilt(b,a,T7pad(:,i)); T16S(:,j)=filtfilt(b,a,T16pad(:,i));
        T8S(:,j)=filtfilt(b,a,T8pad(:,i)); T17S(:,j)=filtfilt(b,a,T17pad(:,i));
        T9S(:,j)=filtfilt(b,a,T9pad(:,i)); T18S(:,j)=filtfilt(b,a,T18pad(:,i));
    else
        j=j+1;
        T1S(:,j)=filtfilt(b,a,T1pad(:,i)); T10S(:,j)=filtfilt(b,a,T10pad(:,i));
        T2S(:,j)=filtfilt(b,a,T2pad(:,i)); T11S(:,j)=filtfilt(b,a,T11pad(:,i));
        T3S(:,j)=filtfilt(b,a,T3pad(:,i)); T12S(:,j)=filtfilt(b,a,T12pad(:,i));
        T4S(:,j)=filtfilt(b,a,T4pad(:,i)); T13S(:,j)=filtfilt(b,a,T13pad(:,i));
        T5S(:,j)=filtfilt(b,a,T5pad(:,i)); T14S(:,j)=filtfilt(b,a,T14pad(:,i));
        T6S(:,j)=filtfilt(b,a,T6pad(:,i)); T15S(:,j)=filtfilt(b,a,T15pad(:,i));
        T7S(:,j)=filtfilt(b,a,T7pad(:,i)); T16S(:,j)=filtfilt(b,a,T16pad(:,i));
        T8S(:,j)=filtfilt(b,a,T8pad(:,i)); T17S(:,j)=filtfilt(b,a,T17pad(:,i));
        T9S(:,j)=filtfilt(b,a,T9pad(:,i)); T18S(:,j)=filtfilt(b,a,T18pad(:,i));
    end
end

%% Concatenate data by microtips

% MT1=4% side slope=T1,T2,T3, MT2=2.5% side slope=T4,T5,T6, MT3=Flat surface=T7,T8,T9
% MT4=6.1% slope=T10,T11,T12, MT5=12% bus ramp=T13,T14,T15, MT6=6.1% slope downhill=T16,T17,T18


for j=1:1:8
    MT1Acc_X(:,j)=T1S(:,j);  MT1Acc_X(:,j+8)=T2S(:,j);  MT1Acc_X(:,j+16)=T3S(:,j);
    MT2Acc_X(:,j)=T4S(:,j);  MT2Acc_X(:,j+8)=T5S(:,j);  MT2Acc_X(:,j+16)=T6S(:,j);
    MT3Acc_X(:,j)=T7S(:,j);  MT3Acc_X(:,j+8)=T8S(:,j);  MT3Acc_X(:,j+16)=T9S(:,j);
    MT4Acc_X(:,j)=T10S(:,j); MT4Acc_X(:,j+8)=T11S(:,j); MT4Acc_X(:,j+16)=T12S(:,j);
    MT5Acc_X(:,j)=T13S(:,j); MT5Acc_X(:,j+8)=T14S(:,j); MT5Acc_X(:,j+16)=T15S(:,j);
    MT6Acc_X(:,j)=T16S(:,j); MT6Acc_X(:,j+8)=T17S(:,j); MT6Acc_X(:,j+16)=T18S(:,j);
    
    MT1Acc_Y(:,j)=T1S(:,j+8);  MT1Acc_Y(:,j+8)=T2S(:,j+8);  MT1Acc_Y(:,j+16)=T3S(:,j+8);
    MT2Acc_Y(:,j)=T4S(:,j+8);  MT2Acc_Y(:,j+8)=T5S(:,j+8);  MT2Acc_Y(:,j+16)=T6S(:,j+8);
    MT3Acc_Y(:,j)=T7S(:,j+8);  MT3Acc_Y(:,j+8)=T8S(:,j+8);  MT3Acc_Y(:,j+16)=T9S(:,j+8);
    MT4Acc_Y(:,j)=T10S(:,j+8); MT4Acc_Y(:,j+8)=T11S(:,j+8); MT4Acc_Y(:,j+16)=T12S(:,j+8);
    MT5Acc_Y(:,j)=T13S(:,j+8); MT5Acc_Y(:,j+8)=T14S(:,j+8); MT5Acc_Y(:,j+16)=T15S(:,j+8);
    MT6Acc_Y(:,j)=T16S(:,j+8); MT6Acc_Y(:,j+8)=T17S(:,j+8); MT6Acc_Y(:,j+16)=T18S(:,j+8);
    
    MT1Gyr_Z(:,j)=T1S(:,j+16);  MT1Gyr_Z(:,j+8)=T2S(:,j+16);  MT1Gyr_Z(:,j+16)=T3S(:,j+16);
    MT2Gyr_Z(:,j)=T4S(:,j+16);  MT2Gyr_Z(:,j+8)=T5S(:,j+16);  MT2Gyr_Z(:,j+16)=T6S(:,j+16);
    MT3Gyr_Z(:,j)=T7S(:,j+16);  MT3Gyr_Z(:,j+8)=T8S(:,j+16);  MT3Gyr_Z(:,j+16)=T9S(:,j+16);
    MT4Gyr_Z(:,j)=T10S(:,j+16); MT4Gyr_Z(:,j+8)=T11S(:,j+16); MT4Gyr_Z(:,j+16)=T12S(:,j+16);
    MT5Gyr_Z(:,j)=T13S(:,j+16); MT5Gyr_Z(:,j+8)=T14S(:,j+16); MT5Gyr_Z(:,j+16)=T15S(:,j+16);
    MT6Gyr_Z(:,j)=T16S(:,j+16); MT6Gyr_Z(:,j+8)=T17S(:,j+16); MT6Gyr_Z(:,j+16)=T18S(:,j+16);
    
    MT1Yaw(:,j)=T1S(:,j+24);  MT1Yaw(:,j+8)=T2S(:,j+24);  MT1Yaw(:,j+16)=T3S(:,j+24);
    MT2Yaw(:,j)=T4S(:,j+24);  MT2Yaw(:,j+8)=T5S(:,j+24);  MT2Yaw(:,j+16)=T6S(:,j+24);
    MT3Yaw(:,j)=T7S(:,j+24);  MT3Yaw(:,j+8)=T8S(:,j+24);  MT3Yaw(:,j+16)=T9S(:,j+24);
    MT4Yaw(:,j)=T10S(:,j+24); MT4Yaw(:,j+8)=T11S(:,j+24); MT4Yaw(:,j+16)=T12S(:,j+24);
    MT5Yaw(:,j)=T13S(:,j+24); MT5Yaw(:,j+8)=T14S(:,j+24); MT5Yaw(:,j+16)=T15S(:,j+24);
    MT6Yaw(:,j)=T16S(:,j+24); MT6Yaw(:,j+8)=T17S(:,j+24); MT6Yaw(:,j+16)=T18S(:,j+24);
end

%% Apply maths to data to calculate velocity or speed

distanceMT1=wrapTo180(MT1Gyr_Z)*0.17;
distanceMT2=wrapTo180(MT2Gyr_Z)*0.17;
distanceMT3=wrapTo180(MT3Gyr_Z)*0.17;
distanceMT4=wrapTo180(MT4Gyr_Z)*0.17;
distanceMT5=wrapTo180(MT5Gyr_Z)*0.17;
distanceMT6=wrapTo180(MT6Gyr_Z)*0.17;

%For a time vector at 75 Hz to keep original time
timestandard=0:1/75:130.23;

%CONTINUE HERE
%Make matrix with 24 columns, each with the timestandard
%velocityMT1=distanceMT1/MISSINGTIMESTANDARDMATRIX;

%Velocity from accelerometer data
%filter data
% accelFilt1 = filtfilt(b,a,Acc_X);
% accelFilt2 = filtfilt(b,a,Acc_Y);
% yawfilt = filtfilt(b,a,Yaw);
% %For a time vector at 75 Hz to keep original time
% vectorlength=50001; timestandard=0:1/75:(vectorlength-1); 
% timestandard=timestandard(1:50001); timestandard=timestandard(:);
% AccelX=resampleVector(accelFilt1,vectorlength);
% AccelY=resampleVector(accelFilt2,vectorlength);
% NAccelX=AccelX-AccelX(1,1);
% NAccelY=AccelY-AccelY(1,1);
% YAW=resampleVector(yawfilt,vectorlength);

figure0 = figure;
Matrix=horzcat(AccelX,AccelY,NAccelX,NAccelY);
% Create axes
axes1 = axes('Parent',figure0);
box(axes1,'on');
hold(axes1,'all');

% Create multiple lines using matrix input to plot
plot1 = plot(Matrix,'Parent',axes1);
set(plot1(1),'DisplayName','AccelX');
set(plot1(2),'DisplayName','AccelY');
set(plot1(3),'DisplayName','NAccelX');
set(plot1(4),'DisplayName','NAccelY');
 
%get angle (in radians) from x and y accelerometer data
radang = unwrap(atan2(AccelX,AccelY));
% convert angle to degrees
%rev = radang/2/pi;
angdeg=rad2deg(radang);

% Calculate the derivative of the revolutions (speed)
diffRev = [diff(andeg)*sampFreq; 0];
figure;
plot(timestandard,diffRev)
% Calculate wheelchair speed (velocity m/s)
wcSpeed = diffRev*wheelDiam*pi;
figure;
plot(timestandard,wcSpeed)

%% DISTANCE A
%distance= angle between x and y of accelerometer * wheel radius
angleXY=atan2(NAccelX,NAccelY);
distanceA=wrapTo180(angleXY)*0.17;

%% DISTANCE B
%distance= wrapping of yaw * wheel radius
wrappedYAW=wrapTo180(YAW);
distanceB=wrappedYAW*0.17;

%%
%Distance from angular wheel speed (yaw)
yawfilt = filtfilt(b,a,Yaw);
YAW=resampleVector(yawfilt,vectorlength);
figure;
plot(timestandard,YAW)
for i=1:length(YAW);
    if i==1;
        distance(1,1)=0;
    elseif i<length(YAW)
        temp=((YAW(i+1)-YAW(i))/360)*wheelDiam*pi;
        distance(i,1)=temp;
    elseif i==length(YAW)
        distance(50001,1)=0;
    end
end
figure;
plot(timestandard,distance)

for i=1:length(distance)
    Velocity(i,1)=distance(i)/timestandard(i);
end
figure;
plot(timestandard,Velocity)


