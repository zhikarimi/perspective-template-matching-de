% Main script for Perspective Template Matching using Differential Evolution

addpath(fileparts(mfilename('fullpath')));

sourcePath = 'source.jpg';
templatePath = 'template.jpg';

if ~isfile(sourcePath) || ~isfile(templatePath)
    error('Place source.jpg and template.jpg in the working directory before running.');
end

source = imread(sourcePath);
template = imread(templatePath);

sourceGray = rgb2gray(source);
templateGray = rgb2gray(template);

costFunction = @(params) perspectiveCost(params, sourceGray, templateGray);

numIterations = 1000;
populationSize = 10;
mutationFactor = 0.8;
crossoverProbability = 0.7;
searchBounds = [0, 360];

bestParams = differentialEvolutionMatch( ...
    costFunction, ...
    numIterations, ...
    populationSize, ...
    mutationFactor, ...
    crossoverProbability, ...
    searchBounds ...
);

disp('Best Parameters [tx, ty, theta]:');
disp(bestParams);

result = applyPerspectiveTransform(template, bestParams, source);

figure;
subplot(1, 2, 1);
imshow(source);
title('Original Image');

subplot(1, 2, 2);
imshow(result);
title('Transformed Template on Source Image');