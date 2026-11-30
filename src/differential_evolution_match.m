function bestParams = differentialEvolutionMatch( ...
    costFunction, numIterations, populationSize, mutationFactor, crossoverProbability, searchBounds)
%DIFFERENTIAL EVOLUTION MATCH Optimize transformation parameters using DE.
    if nargin < 6 || isempty(searchBounds)
        searchBounds = [0, 360];
    end

    lowerBound = searchBounds(1);
    upperBound = searchBounds(2);
    numParams = 3;

    population = lowerBound + rand(populationSize, numParams) * (upperBound - lowerBound);
    costs = zeros(populationSize, 1);
    for idx = 1:populationSize
        costs(idx) = costFunction(population(idx, :));
    end

    [bestCost, bestIndex] = min(costs);
    bestParams = population(bestIndex, :);

    for iter = 1:numIterations
        newPopulation = zeros(populationSize, numParams);
        newCosts = zeros(populationSize, 1);

        for i = 1:populationSize
            candidates = randperm(populationSize, 3);
            mutant = population(candidates(1), :) + ...
                mutationFactor * (population(candidates(2), :) - population(candidates(3), :));
            mutant = min(max(mutant, lowerBound), upperBound);

            crossoverMask = rand(1, numParams) < crossoverProbability;
            if ~any(crossoverMask)
                crossoverMask(randi(numParams)) = true;
            end

            trialVector = population(i, :);
            trialVector(crossoverMask) = mutant(crossoverMask);
            trialCost = costFunction(trialVector);

            if trialCost < costs(i)
                newPopulation(i, :) = trialVector;
                newCosts(i) = trialCost;
            else
                newPopulation(i, :) = population(i, :);
                newCosts(i) = costs(i);
            end
        end

        population = newPopulation;
        costs = newCosts;

        [iterBestCost, iterBestIndex] = min(costs);
        if iterBestCost < bestCost
            bestCost = iterBestCost;
            bestParams = population(iterBestIndex, :);
        end
    end
end