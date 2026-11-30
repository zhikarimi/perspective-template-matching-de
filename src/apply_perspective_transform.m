function result = applyPerspectiveTransform(template, params, source)
%APPLY PERSPECTIVE TRANSFORM Apply translation and rotation to template.
    if numel(params) < 3
        error('params must contain at least 3 elements: [tx, ty, theta].');
    end

    tx = params(1);
    ty = params(2);
    theta = mod(params(3) + 360, 360);

    transformMatrix = [
        cosd(theta), -sind(theta), 0;
        sind(theta),  cosd(theta), 0;
        tx,           ty,          1
    ];
    tform = affine2d(transformMatrix);
    outputView = imref2d(size(source));
    result = imwarp(template, tform, 'OutputView', outputView);
end