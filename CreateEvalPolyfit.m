function [fitResults1]=CreateEvalPolyfit(Measured,Applied,fitdegree)
%[polynomialApplied,polynomialMeasured]=CreateEvalPolyfit(Measured,Applied,fitdegree)
%  Measured:  vector of y data
%  Applied:  vector of x data
% Create axes
figure('PaperSize',[20.98404194812 29.67743169791],'InvertHardcopy','off','Color',[1 1 1]);
axes1 = axes('FontSize',12,'FontName','arial');
ylim(axes1,[1.5 5]); xlim(axes1,[-1 3]);
ylabel('Measured','FontSize',12,'FontName','arial');% Create xlabel
xlabel('Applied','FontSize',12,'FontName','arial');% Create ylabel
box(axes1,'on');
hold(axes1,'all');
% Create plot
plot1 = plot(Applied,Measured,'Parent',axes1,'DisplayName','Measured vs Applied');
% Get xdata and ydata from plot
xdata1 = get(plot1, 'xdata');  ydata1 = get(plot1, 'ydata');
xdata1 = xdata1(:);  ydata1 = ydata1(:); % Make sure data are column vectors
% Remove NaN values and warn
nanMask1 = isnan(xdata1(:)) | isnan(ydata1(:));
if any(nanMask1)
    warning('GeneratedCode:IgnoringNaNs', ...
        'Data points with NaN coordinates will be ignored.');
    xdata1(nanMask1) = [];
    ydata1(nanMask1) = [];
end

% Find x values for plotting the fit based on xlim
axesLimits1 = xlim(axes1);
xplot1 = linspace(axesLimits1(1), axesLimits1(2));
% Preallocate for "Show equations" coefficients
coeffs1 = cell(1,1);
fitResults1 = polyfit(xdata1, ydata1, fitdegree);
% Evaluate polynomial
yplot1 = polyval(fitResults1, xplot1);
% Save type of fit for "Show equations"
fittypesArray1(1) = fitdegree+1;
% Save coefficients for "Show Equation"
coeffs1{1} = fitResults1;
% Plot the fit
fitLine1 = plot(xplot1,yplot1,'DisplayName',['polynomial fit_',fitdegree],'Parent',axes1,'Tag',['polynomial fit_',fitdegree],'Color',[0 0.5 0]);
% Set new line in proper position
setLineOrder(axes1,fitLine1,plot1);
% "Show equations" was selected
showEquations(fittypesArray1,coeffs1,2,axes1);

end

