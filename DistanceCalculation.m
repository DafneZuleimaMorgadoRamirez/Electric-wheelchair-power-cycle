%Calculate distance from 3D inertial sensors

Gyr_Z1(isnan(GyrZ)) = 0;
splrate = 1/75;
values = zeros(length(GyrZ),1);
%unwrapp gyroscopic data degrees/s
% for (i= 2 : length(GyrZ))
%   values(i)=values(i-1)+GyrZ(i)*splrate; %previous value in value(i-1)+ degrees/s * 0.013s = degrees 
% end
% % Transform the unwrapped angle in linear displacement
% for (i=1 : length(GyrZ))
%     values(i)=(0.17 * values(i)); %wheel radius (meters) * degrees
% end

%previous value in value(i-1)+ degrees/s * 0.013s * wheel radius (meters)= degrees*meters
for i= 2 : length(GyrZ)
  values(i)=values(i-1)+GyrZ(i)*splrate*0.17; 
end

%Use accordingly
GyrZ=T1T2T3;
GyrZ=T10T11T12;

splrate = 1/75;
values = zeros(length(GyrZ),1);
for j=1:24
    GyrTemp=GyrZ(:,j);
    ltemp=length(GyrTemp);
    for i=2:ltemp
        values(i)=values(i-1)+GyrTemp(i)*splrate*0.17;
    end
    Distance(:,j)=abs(values);
end

