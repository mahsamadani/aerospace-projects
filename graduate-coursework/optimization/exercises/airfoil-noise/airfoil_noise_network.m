clear all
clc
close all

% Load data 
data = readtable('DataSet.xlsx');
x = data{:, 1:5}';
t = data{:, 6}'; 

% training (10%) and test (90%)
n = size(x, 2);
idx = randperm(n);
testIdx = idx(1:round(0.1 * n));
trainIdx = idx(round(0.1 * n) + 1:end);

xTrain = x(:, trainIdx);
tTrain = t(:, trainIdx);
xTest = x(:, testIdx);
tTest = t(:, testIdx);

%Various neurons and layers
hiddenLayers = 1:3;
neurons = 5:5:20;

% Initialize variables to store errors
trainErrors = zeros(length(hiddenLayers), length(neurons));
testErrors = zeros(length(hiddenLayers), length(neurons));

% Train neural network with different configurations
for i = 1:length(hiddenLayers)
    for j = 1:length(neurons)
        hiddenLayerSizes = neurons(j) * ones(1, hiddenLayers(i));
        net = feedforwardnet(hiddenLayerSizes, 'trainlm'); % Using Levenberg-Marquardt algorithm
        
        net = train(net, xTrain, tTrain);
        
        yTrain = net(xTrain);
        trainErrors(i, j) = mean(abs(yTrain - tTrain) ./ abs(tTrain));
        
        yTest = net(xTest);
        testErrors(i, j) = mean(abs(yTest - tTest) ./ abs(tTest));
    end
end

% Display results
disp('Training Errors:');
disp(trainErrors);
disp('Testing Errors:');
disp(testErrors);

% Check for overfitting
overfittingDetected = any(trainErrors < testErrors);
if overfittingDetected
    fprintf('overfitting happend.\n');
else
    fprintf('The model is well-trained.\n');
end

%% different training algorithms
selectedHiddenLayerSize = 10; 
selectedNumHiddenLayers = 2; 

trainingAlgorithms = {'trainlm', 'trainbfg', 'trainrp'};
algorithmErrors = zeros(3, 2); 

for k = 1:length(trainingAlgorithms)
    hiddenLayerSizes = selectedHiddenLayerSize * ones(1, selectedNumHiddenLayers);
    net = feedforwardnet(hiddenLayerSizes, trainingAlgorithms{k}); % Change training function here
    
    net = train(net, xTrain, tTrain);
    
    yTrain = net(xTrain);
    algorithmErrors(k, 1) = mean(abs(yTrain - tTrain) ./ abs(tTrain));
    
    yTest = net(xTest);
    algorithmErrors(k, 2) = mean(abs(yTest - tTest) ./ abs(tTest));
end

% Display results for 3 algorithms
disp('Algorithm Training and Testing Errors:');
disp(algorithmErrors);

% Repeat for 100% of the data
hiddenLayerSizes = selectedHiddenLayerSize * ones(1, selectedNumHiddenLayers);
net = feedforwardnet(hiddenLayerSizes, 'trainlm'); % Using Levenberg-Marquardt algorithm
net = train(net, x, t);

yFull = net(x);
fullError = mean(abs(yFull - t) ./ abs(t));

fprintf('Error for 100%% data: %f\n', fullError);
