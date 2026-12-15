%Code use to test and find most suitable filter settings

%% Box plot as of 5th July 2018
Labels={'Flat','4%','6.1%','12%','2.5%'};
boxplot(AllfMAmeanNof,Labels,'Colors','k','Notch','off','OutlierSize',4,'Symbol','k')
figure
boxplot(AllfMAmaxNof,Labels,'Colors','m','Notch','off','OutlierSize',4,'Symbol','k')

%% Data processing as of 3rd July 2018
%all raw power willl be: (1)MA filtered and (2)low pass filtered

%Moving average filter
B = 1/100*ones(100,1); %100 points
MAa = filter(B,1,a);
MAb = filter(B,1,b);
MAc = filter(B,1,c);
MAd = filter(B,1,d);
MAe = filter(B,1,e);
MAf = filter(B,1,f);

%super low pass power
N    = 5;      % Order
Fc1  = 1;     % Cutoff Frequency
ftype = 'low';
samplfreq2=100; nyquistfreq2=samplfreq2/2;
[b2,a2] = butter(N,Fc1/nyquistfreq2,ftype);
fMAa=filtfilt(b2,a2,MAa);
fMAb=filtfilt(b2,a2,MAb);
fMAc=filtfilt(b2,a2,MAc);
fMAd=filtfilt(b2,a2,MAd);
fMAe=filtfilt(b2,a2,MAe);
fMAf=filtfilt(b2,a2,MAf);

%Caculate maximum and mean power for each subject and each trial
fMAamax=max(fMAa);
fMAbmax=max(fMAb);
fMAcmax=max(fMAc);
fMAdmax=max(fMAd);
fMAemax=max(fMAe);
fMAfmax=max(fMAf);

%Simple mean that includes the zero and negative values
fMAamean=mean(fMAa);
fMAbmean=mean(fMAb);
fMAcmean=mean(fMAc);
fMAdmean=mean(fMAd);
fMAemean=mean(fMAe);
fMAfmean=mean(fMAf);

%General caculation of power across trials and subjects
fMAaGM=mean(fMAa(fMAa>0));
fMAbGM=mean(fMAb(fMAb>0));
fMAcGM=mean(fMAc(fMAc>0));
fMAdGM=mean(fMAd(fMAd>0));
fMAeGM=mean(fMAe(fMAe>0));
fMAfGM=mean(fMAf(fMAf>0));

%Code trialed to check the calculation of mean without zeros or NaNs, the "mean" function of Matlab is OK 
%set all zeros to Nan then caculate mean ignoring NaNs
% tempa=fMAa;
% tempa(tempa==0)=NaN;
% fMAamean2=mean(tempa,'omitnan');
% 
% abcd(abcd == 0) = NaN;                                  % Set Zeros To �NaN�
% mean_abcd = mean(abcd, 3, 'omitnan');                   % Use 'omitnan' Argument And Take �mean� Across 3rd Dimension
% 
% %Individual calculation of max and mean power
% fMAaPos=fMAa(fMAa(:,1)>0); %guide argument to be put inside a loop
% 
% [m,n]=size(a);
% fMAatemp=NaN([m,n]);
% for i=1:n
%     temp=fMAa(fMAa(:,i)>0);
%     if length(temp)<1600
%         %pad vector with NaNs at the end so all are the same m size
%         padsize=m-length(temp);
%         temp2=padarray(temp,padsize,NaN,'post');
%         fMAatemp(:,i)=temp2;
%         clear temp2
%     else
%         fMAatemp(:,i)=temp;
%     end
%     clear temp;
% end
% fMAaMv2=mean(fMAatemp); %modify this line to exclude NaN values

% temp=fMAa(fMAa(:,1)>0);
% fMAatemp(:,1)=temp;
% fMAatemp(:,2)=vertcat(temp);
% trial=fMAatemp;
% padsize=m-length(trial(:,1));
% trialPad=padarray(trial,padsize,NaN,'post');
% 

%% Data processing as of 6th June 2018
%all raw power willl be: MA filtered and low pass filtered

%Moving average filter
B = 1/100*ones(100,1); %100 points
MAb = filter(B,1,BPr);
MAd = filter(B,1,DPr);

%super low pass power
N    = 5;      % Order
Fc1  = 1;     % Cutoff Frequency
ftype = 'low';
samplfreq2=100; nyquistfreq2=samplfreq2/2;
[b2,a2] = butter(N,Fc1/nyquistfreq2,ftype);
f2BP=filtfilt(b2,a2,MAb);
f2DP=filtfilt(b2,a2,MAd);



%% Data processing as of 29th May 2018
%all raw power willl be: downsampled, low pass filtered, MA filtered
%distance data will be downsampled

%downsample (https://uk.mathworks.com/help/signal/ug/changing-signal-sample-rate.html)
samplfreq=100; %Original sampling rate 100Hz
samplfreq2=10;
[P2,Q2]=rat(samplfreq2/samplfreq);
%resample power
BP2=resample(BPr,P2,Q2);
DP2=resample(DPr,P2,Q2);

samplfreq=75; %Original sampling rate 75Hz
samplfreq2=10;
[P2,Q2]=rat(samplfreq2/samplfreq);
%resample distance
D4=resample(DistanceT1T2T3,P2,Q2);
D6_1=resample(DistanceT10T11T12,P2,Q2);

% %resample distance
% Bd2=resample(Bdr,P2,Q2);
% Dd2=resample(Ddr,P2,Q2);

%calculate new time vectors
T2=0:0.1:10000;
BPt2=T2(1:length(BP2));
DPt2=T2(1:length(DP2));

%super low pass power
N    = 5;      % Order
Fc1  = 1;     % Cutoff Frequency
ftype = 'low';
samplfreq2=10; nyquistfreq2=samplfreq2/2;
[b2,a2] = butter(N,Fc1/nyquistfreq2,ftype);
f2BP=filtfilt(b2,a2,BP2);
f2DP=filtfilt(b2,a2,DP2);

%Moving average filter
B = 1/5*ones(5,1); %5 points
MAb = filter(B,1,f2BP);
MAd = filter(B,1,f2DP);

%% Data processing used as of 6 April 2018
%downsample (https://uk.mathworks.com/help/signal/ug/changing-signal-sample-rate.html)
samplfreq=100; %Original sampling rate 100Hz
samplfreq1=5; samplfreq2=10;
[P1,Q1]=rat(samplfreq1/samplfreq);
[P2,Q2]=rat(samplfreq2/samplfreq);

%Getting raw distance from the original image of Giulia (data extrated from the figure)
%y1,y2,y3,y4,y5,y6
%Edr=distance12;
Adr=y1; Bdr=y4; Cdr=y6; Ddr=y5; Edr=y3;
%Creating time vectors for the raw distances
T=0:0.01:10000; %@100Hz
RawAT=T(1:length(Adr));
RawBT=T(1:length(Bdr));
RawCT=T(1:length(Cdr));
RawDT=T(1:length(Ddr));
RawET=T(1:length(Edr));

%CPr=ydata;
%resample power
AP1=resample(APr,P1,Q1); AP2=resample(APr,P2,Q2);
BP1=resample(BPr,P1,Q1); BP2=resample(BPr,P2,Q2);
CP1=resample(CPr,P1,Q1); CP2=resample(CPr,P2,Q2);
DP1=resample(DPr,P1,Q1); DP2=resample(DPr,P2,Q2);
EP1=resample(EPr,P1,Q1); EP2=resample(EPr,P2,Q2);
%resample distance
Ad1=resample(Adr,P1,Q1); Ad2=resample(Adr,P2,Q2);
Bd1=resample(Bdr,P1,Q1); Bd2=resample(Bdr,P2,Q2);
Cd1=resample(Cdr,P1,Q1); Cd2=resample(Cdr,P2,Q2);
Dd1=resample(Ddr,P1,Q1); Dd2=resample(Ddr,P2,Q2);
Ed1=resample(Edr,P1,Q1); Ed2=resample(Edr,P2,Q2);
%calculate new time vectors
T1=0:0.2:10000; T2=0:0.1:10000;
APt1=T1(1:length(AP1)); APt2=T2(1:length(AP2));
BPt1=T1(1:length(BP1)); BPt2=T2(1:length(BP2));
CPt1=T1(1:length(CP1)); CPt2=T2(1:length(CP2));
DPt1=T1(1:length(DP1)); DPt2=T2(1:length(DP2));
EPt1=T1(1:length(EP1)); EPt2=T2(1:length(EP2));
%figure; plot(APt1,AP1); hold; plot(APt2,AP2);

%low pass power
N    = 5;      % Order
Fc1  = 1;     % Cutoff Frequency
ftype = 'low';
samplfreq1=5; nyquistfreq1=samplfreq1/2;
samplfreq2=10; nyquistfreq2=samplfreq2/2;
[b1,a1] = butter(N,Fc1/nyquistfreq1,ftype);
[b2,a2] = butter(N,Fc1/nyquistfreq2,ftype);
f1AP=filtfilt(b1,a1,AP1); f2AP=filtfilt(b2,a2,AP2);
f1BP=filtfilt(b1,a1,BP1); f2BP=filtfilt(b2,a2,BP2);
f1CP=filtfilt(b1,a1,CP1); f2CP=filtfilt(b2,a2,CP2);
f1DP=filtfilt(b1,a1,DP1); f2DP=filtfilt(b2,a2,DP2);
f1EP=filtfilt(b1,a1,EP1); f2EP=filtfilt(b2,a2,EP2);

%Moving average filter
A = 1/5*ones(5,1); %5 points for 5Hz data
B = 1/10*ones(10,1); %10 points for 10Hz data
MAf1AP = filter(A,1,f1AP); MAf2AP = filter(B,1,f2AP);
MAf1BP = filter(A,1,f1BP); MAf2BP = filter(B,1,f2BP);
MAf1CP = filter(A,1,f1CP); MAf2CP = filter(B,1,f2CP);
MAf1DP = filter(A,1,f1DP); MAf2DP = filter(B,1,f2DP);
MAf1EP = filter(A,1,f1EP); MAf2EP = filter(B,1,f2EP);

%Ev=Velocity12;
%low pass velocity
N    = 5;      % Order
Fc1  = 1.3;     % Cutoff Frequency
ftype = 'low';
samplfreq2=10; nyquistfreq2=samplfreq2/2;
[b2,a2] = butter(N,Fc1/nyquistfreq2,ftype);
f4Av=filtfilt(b2,a2,Av);
fBv=filtfilt(b2,a2,Bv);
fCv=filtfilt(b2,a2,Cv);
fDv=filtfilt(b2,a2,Dv);
fEv=filtfilt(b2,a2,Ev);

%% Data processing used as of 15 March 2018

%low pass
N    = 5;      % Order
Fc2  = 30;     % Cutoff Frequency
ftype = 'low';
samplfreq=100; nyquistfreq=samplfreq/2;
[bb,aa] = butter(N,Fc2/nyquistfreq,ftype);

af=filtfilt(bb,aa,a);
bf=filtfilt(bb,aa,b);
cf=filtfilt(bb,aa,c);
df=filtfilt(bb,aa,d);
ef=filtfilt(bb,aa,e);

%Moving average filter
B = 1/100*ones(100,1); %100 points
MAa = filter(B,1,a);
MAb = filter(B,1,b);
MAc = filter(B,1,c);
MAd = filter(B,1,d);
MAe = filter(B,1,e);

%maximums
MAamax=max(MAa); MAbmax=max(MAb); MAcmax=max(MAc); MAdmax=max(MAd); MAemax=max(MAe);

%means (excluding the zeros at the end of vectors)
amean=mean(nonzeros(a));

atrial=nonzeros(a);

%% Velocities filtering

%Data processing used as of 15 March 2018

%low pass
N    = 5;      % Order
Fc2  = 1;     % Cutoff Frequency
ftype = 'low';
samplfreq=100; nyquistfreq=samplfreq/2;
[bb,aa] = butter(N,Fc2/nyquistfreq,ftype);
T=0:0.01:10000;

V12f=filtfilt(bb,aa,V12);
%V12T=T(1:length(V12));
V4f=filtfilt(bb,aa,V4);
V2_5f=filtfilt(bb,aa,V2_5);
V6_1f=filtfilt(bb,aa,V6_1);
VFlatf=filtfilt(bb,aa,VFlat);

% Fc2  = 0.5;     % Cutoff Frequency
% [bb,aa] = butter(N,Fc2/nyquistfreq,ftype);
% V12f2=filtfilt(bb,aa,V12);
% 
% 
% Fc2  = 0.1;     % Cutoff Frequency
% [bb,aa] = butter(N,Fc2/nyquistfreq,ftype);
% V12f3=filtfilt(bb,aa,V12);
% 
% %Moving average filter
% B = 1/100*ones(100,1); %100 points
% MAV12 = filter(B,1,V12f);



%% Previous trials
%Moving average filter type 1
y=Power; x=Time;

windowWidth = 11; % Whatever you want.
kernel = ones(windowWidth,1) / windowWidth;
out = filter(kernel, 1, y);
plot(x,y)
plot(x,out)

windowWidth = 20; % Whatever you want.
kernel = ones(windowWidth,1) / windowWidth;
out2 = filter(kernel, 1, y);

windowWidth = 30; % Whatever you want.
kernel = ones(windowWidth,1) / windowWidth;
out3 = filter(kernel, 1, y);

windowWidth = 40; % Whatever you want.
kernel = ones(windowWidth,1) / windowWidth;
out4 = filter(kernel, 1, y);

windowWidth = 50; % Whatever you want.
kernel = ones(windowWidth,1) / windowWidth;
out5 = filter(kernel, 1, y);

windowWidth = 60; % Whatever you want.
kernel = ones(windowWidth,1) / windowWidth;
out6 = filter(kernel, 1, y);

windowWidth = 70; % Whatever you want.
kernel = ones(windowWidth,1) / windowWidth;
out7 = filter(kernel, 1, y);

windowWidth = 80; % Whatever you want.
kernel = ones(windowWidth,1) / windowWidth;
out8 = filter(kernel, 1, y);

windowWidth = 90; % Whatever you want.
kernel = ones(windowWidth,1) / windowWidth;
out9 = filter(kernel, 1, y);

windowWidth = 100; % Whatever you want.
kernel = ones(windowWidth,1) / windowWidth;
out10 = filter(kernel, 1, y);

windowWidth = 1; % Whatever you want.
kernel = ones(windowWidth,1) / windowWidth;
out11 = filter(kernel, 1, y);

windowWidth = 3; % Whatever you want.
kernel = ones(windowWidth,1) / windowWidth;
out12 = filter(kernel, 1, y);

windowWidth = 5; % Whatever you want.
kernel = ones(windowWidth,1) / windowWidth;
out13 = filter(kernel, 1, y);

windowWidth = 8; % Whatever you want.
kernel = ones(windowWidth,1) / windowWidth;
out14 = filter(kernel, 1, y);

windowWidth = 150; % Whatever you want.
kernel = ones(windowWidth,1) / windowWidth;
out15 = filter(kernel, 1, y);

windowWidth = 200; % Whatever you want.
kernel = ones(windowWidth,1) / windowWidth;
out16 = filter(kernel, 1, y);

windowWidth = 350; % Whatever you want.
kernel = ones(windowWidth,1) / windowWidth;
out17 = filter(kernel, 1, y);

plot(x,[y,out2,out3,out4,out5,out6,out7,out8,out9,out10,out11,out12,out13,out14,out15,out16,out17]);

%% Moving average filter type 2

B = 1/10*ones(10,1); %10 points
MAout = filter(B,1,y);

B = 1/5*ones(5,1); %5 points
MAout2 = filter(B,1,y);

B = 1/30*ones(30,1); %30 points
MAout3 = filter(B,1,y);

B = 1/50*ones(50,1); %50 points
MAout4 = filter(B,1,y);

B = 1/70*ones(70,1); %70 points
MAout5 = filter(B,1,y);

B = 1/100*ones(100,1); %100 points
MAout6 = filter(B,1,y);

B = 1/200*ones(200,1); %200 points
MAout7 = filter(B,1,y);

B = 1/500*ones(500,1); %500 points
MAout8 = filter(B,1,y);

plot(x,[y,MAout,MAout2,MAout3,MAout4,MAout5,MAout6,MAout7,MAout8,NumPower]);

%% Low pass filt on Power before Moving Average to study the effect
%Moving average figure results produced and saved as "Pilot view of NumPower MAfilterPower RawPower.fig"

N    = 5;      % Order
Fc2  = 3;     % Cutoff Frequency
ftype = 'low';
samplfreq=100; nyquistfreq=samplfreq/2;
[b,a] = butter(N,Fc2/nyquistfreq,ftype);
fPower=filtfilt(b,a,Power);
y2=fPower;
B = 1/100*ones(100,1); %100 points
MAout6f = filter(B,1,y2);

N    = 5;      % Order
Fc2  = 1;     % Cutoff Frequency
ftype = 'low';
samplfreq=100; nyquistfreq=samplfreq/2;
[b,a] = butter(N,Fc2/nyquistfreq,ftype);
fPower2=filtfilt(b,a,Power);
y3=fPower2;
B = 1/100*ones(100,1); %100 points
MAout6f2 = filter(B,1,y3);

N    = 5;      % Order
Fc2  = 0.5;     % Cutoff Frequency
ftype = 'low';
samplfreq=100; nyquistfreq=samplfreq/2;
[b,a] = butter(N,Fc2/nyquistfreq,ftype);
fPower3=filtfilt(b,a,Power);
y4=fPower3;
B = 1/100*ones(100,1); %100 points
MAout6f3 = filter(B,1,y4);

N    = 5;      % Order
Fc2  = 0.3;     % Cutoff Frequency
ftype = 'low';
samplfreq=100; nyquistfreq=samplfreq/2;
[b,a] = butter(N,Fc2/nyquistfreq,ftype);
fPower4=filtfilt(b,a,Power);
y5=fPower4;
B = 1/100*ones(100,1); %100 points
MAout6f4 = filter(B,1,y5);

%% Moving average application on individual microtrips
%Procedure done hoping the presentation of the built Power Cycle resembles
%better the numericla power and also to present individual microtrips in
%the other plots for the paper, but after the moving average filter applied
% Data saved in "Moving average individual microtrips.mat"
%Based on previous tests, I will start testing a window width of 100
%without low pass filter

%RawUncutData 14/March/2018
RawP=vertcat(nonzeros(AP),nonzeros(BP),nonzeros(CP),...
    nonzeros(DP),nonzeros(CP),nonzeros(AP),nonzeros(EP));
T=0:0.01:10000;
RawPT=T(1:length(RawP));
figure;
plot(RawPT,RawP)
%RawUncutData nonzeros MA filter
B1 = 1/10*ones(10,1); %10 points
B2 = 1/20*ones(20,1); %20 points
B3 = 1/30*ones(30,1); %30 points
B4 = 1/40*ones(40,1); %40 points
B5 = 1/50*ones(50,1); %50 points
B6 = 1/60*ones(60,1); %60 points
B7 = 1/70*ones(70,1); %70 points
B8 = 1/80*ones(80,1); %80 points
B9 = 1/90*ones(90,1); %90 points
B10 = 1/100*ones(100,1); %100 points
MAP=filter(B10,1,RawP);
figure;
hold; plot(RawPT,RawP); plot(RawPT,MAP);
%RawUncutData individual filters

MA1AP=filter(B1,1,AP); MA1BP=filter(B1,1,BP); MA1CP=filter(B1,1,CP); MA1DP=filter(B1,1,DP); MA1EP=filter(B1,1,EP);
MA2AP=filter(B2,1,AP); MA2BP=filter(B2,1,BP); MA2CP=filter(B2,1,CP); MA2DP=filter(B2,1,DP); MA2EP=filter(B2,1,EP); 	
MA3AP=filter(B3,1,AP); MA3BP=filter(B3,1,BP); MA3CP=filter(B3,1,CP); MA3DP=filter(B3,1,DP); MA3EP=filter(B3,1,EP); 	
MA4AP=filter(B4,1,AP); MA4BP=filter(B4,1,BP); MA4CP=filter(B4,1,CP); MA4DP=filter(B4,1,DP); MA4EP=filter(B4,1,EP); 	
MA5AP=filter(B5,1,AP); MA5BP=filter(B5,1,BP); MA5CP=filter(B5,1,CP); MA5DP=filter(B5,1,DP); MA5EP=filter(B5,1,EP); 	
MA6AP=filter(B6,1,AP); MA6BP=filter(B6,1,BP); MA6CP=filter(B6,1,CP); MA6DP=filter(B6,1,DP); MA6EP=filter(B6,1,EP); 	
MA7AP=filter(B7,1,AP); MA7BP=filter(B7,1,BP); MA7CP=filter(B7,1,CP); MA7DP=filter(B7,1,DP); MA7EP=filter(B7,1,EP); 	
MA8AP=filter(B8,1,AP); MA8BP=filter(B8,1,BP); MA8CP=filter(B8,1,CP); MA8DP=filter(B8,1,DP); MA8EP=filter(B8,1,EP); 	
MA9AP=filter(B9,1,AP); MA9BP=filter(B9,1,BP); MA9CP=filter(B9,1,CP); MA9DP=filter(B9,1,DP); MA9EP=filter(B9,1,EP); 	
MA10AP=filter(B10,1,AP); MA10BP=filter(B10,1,BP); MA10CP=filter(B10,1,CP); MA10DP=filter(B10,1,DP); MA10EP=filter(B10,1,EP); 	
T=0:0.01:10000;
APT=T(1:length(AP)); BPT=T(1:length(BP)); CPT=T(1:length(CP)); DPT=T(1:length(DP)); EPT=T(1:length(EP));

figure;
hold; plot(APT',MA1AP); plot(BPT',MA1BP); plot(CPT',MA1CP); plot(DPT',MA1DP); plot(EPT',MA1EP);
figure;
hold; plot(APT',MA2AP); plot(BPT',MA2BP); plot(CPT',MA2CP); plot(DPT',MA2DP); plot(EPT',MA2EP);
figure;
hold; plot(APT',MA3AP); plot(BPT',MA3BP); plot(CPT',MA3CP); plot(DPT',MA3DP); plot(EPT',MA3EP);
figure;
hold; plot(APT',MA4AP); plot(BPT',MA4BP); plot(CPT',MA4CP); plot(DPT',MA4DP); plot(EPT',MA4EP);
figure;
hold; plot(APT',MA5AP); plot(BPT',MA5BP); plot(CPT',MA5CP); plot(DPT',MA5DP); plot(EPT',MA5EP);
figure;
hold; plot(APT',MA6AP); plot(BPT',MA6BP); plot(CPT',MA6CP); plot(DPT',MA6DP); plot(EPT',MA6EP);
figure;
hold; plot(APT',MA7AP); plot(BPT',MA7BP); plot(CPT',MA7CP); plot(DPT',MA7DP); plot(EPT',MA7EP);
figure;
hold; plot(APT',MA8AP); plot(BPT',MA8BP); plot(CPT',MA8CP); plot(DPT',MA8DP); plot(EPT',MA8EP);
figure;
hold; plot(APT',MA9AP); plot(BPT',MA9BP); plot(CPT',MA9CP); plot(DPT',MA9DP); plot(EPT',MA9EP);
figure;
hold; plot(APT',MA10AP); plot(BPT',MA10BP); plot(CPT',MA10CP); plot(DPT',MA10DP); plot(EPT',MA10EP);

% %Export to Excel
% filename='MAData10to100.xlsx';
% Excel = actxserver ('Excel.Application');
% File=['E:\Zuleima UCL CS\PowerUp\Publications\IEEE\Giulia Electric wheelchair power cycle\Matlab\',filename];
% if ~exist(File,'file')
%     ExcelWorkbook = Excel.workbooks.Add;
%     ExcelWorkbook.SaveAs(File,1);
%     ExcelWorkbook.Close(false);
% end
% invoke(Excel.Workbooks,'Open',File);
% 
%  s1 = {'MA1AP','MA1BP','MA1CP','MA1DP','MA1EP'};
%  s2 = {MA1AP,MA1BP,MA1CP,MA1DP,MA1EP};
%  xlswrite1(filename,s1,'one','A1');
%  xlswrite1(filename,s2,'one','A3');
% invoke(Excel.ActiveWorkbook,'Save');
% Excel.Quit
% Excel.delete
% clear Excel
% disp(['Total Processing Time = ',num2str(toc/60),' min'])

%Raw data
MTy=vertcat(nonzeros(yFlatSurface'),nonzeros(ySlopeAscend61'),nonzeros(yLatSlope25'),...
    nonzeros(yLatSlope4'),nonzeros(yLatSlope25'),nonzeros(yFlatSurface'),nonzeros(ySlopeAscend61')...
    ,nonzeros(ySlopeAscend12'));
MTx=0:0.01:10000;
MTx=MTx(1:length(MTy));
figure;
plot(MTx',MTy)

%Modified data excluding instances where velocity was 0 or negatives were
%found. Editing was done in Excel with Lara. Final vectors used here.

B = 1/100*ones(100,1); %100 points
MAaP=filter(B,1,aP); MAbP=filter(B,1,bP); MAcP=filter(B,1,cP); MAdP=filter(B,1,dP); MAeP=filter(B,1,eP); 	 
MAdP2=filter(B,1,dP2);
figure;
hold; plot(aT,MAaP); plot(bT,MAbP); plot(cT,MAcP); plot(dT,MAdP); plot(dT2,MAdP2); plot(eT,MAeP);

RawCutPower=vertcat(eP,cP,aP,bP,aP,eP,cP,dP);
Velocities=vertcat(eV,cV,aV,bV,aV,eV,cV,dV);
Tx=0:0.01:20000;
VTx=Tx(1:length(Velocities));

PowerMAMTs=vertcat(MAeP,MAcP,MAaP,MAbP,MAaP,MAeP,MAcP,MAdP);
MTx=0:0.01:20000;
MTx=MTx(1:length(PowerMAMTs));
figure;
plot(MTx,PowerMAMTs);
%Cross correlation between MAPower and NumPower
[acor,lag] = xcorr(PowerMAMTs,NumPower);
figure
plot(lag,acor)
%Determine lag in time at which maximum correlation is found
a3 = gca;
[~,I] = max(abs(acor));
lagDiff = lag(I);
timeDiff = lagDiff/100; %100 is the sampling frequency
a3.XTick = sort([-1000:500:1000 lagDiff]);
%Align and replot
s1al = NumPower(lagDiff+1:end);
t1al = (0:length(s1al)-1)/100;

subplot(2,1,1)
plot(t1al',s1al)
title('NumPower, aligned')

subplot(2,1,2)
plot(MTx',PowerMAMTs)
title('PowerMAMTs')
xlabel('Time (s)')

%Other type of cross correlation calculation
[Cab,lagsab] = xcorr(PowerMAMTs,NumPower);
CabNormFactor=(norm(NumPower)*norm(PowerMAMTs))*(1/length(PowerMAMTs)); %Normalize so it is between 0 and 1
CabNorm=Cab./CabNormFactor;%Normalize so it is between 0 and 1
plot(lagsab,CabNorm)

%Other way is sample cross correlation
[XCF,lags,bounds] = crosscorr(PowerMAMTs,NumPower);
crosscorr(PowerMAMTs,NumPower,60);

%Correlation coefficient
%first make a copy of PowerMAMTs adding zeros at the end so it is the same
%length as the NumPower
R=corrcoef(PowerMAMTsCopy,NumPower); %Not very good, it gives 0.3426
