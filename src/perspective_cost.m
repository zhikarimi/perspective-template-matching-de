function cost = perspectiveCost(params, sourceGray, templateGray)
%PERSPECTIVE COST Compute squared difference cost between warped template and source.
    if numel(params) ~= 3
        cost = inf;
        return;
    end

    transformedTemplate = applyPerspectiveTransform(templateGray, params, sourceGray);
    if ~isequal(size(transformedTemplate), size(sourceGray))
        cost = inf;
        return;
    end

    diff = double(sourceGray) - double(transformedTemplate);
    cost = sum(diff(:).^2);
end