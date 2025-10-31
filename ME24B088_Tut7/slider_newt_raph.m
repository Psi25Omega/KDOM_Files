% l1 = 6;
l2 = 35.5;
l3 = 101.6;
% l4 = 7;
e = 25.4;
theta_4 = 90*pi/180;
theta_2 = 45*pi/180;

X = [deg2rad(180); 100]; % theta_3, d

f = [l2*sin(theta_2) + l3*sin(X(1)-pi) - e; l2*cos(theta_2) + l3*cos(X(1) - pi) + e*cos(pi - theta_4) - X(2)];
J = [l3*cos(X(1)-pi), 0; -l3*sin(X(1) - pi), -1];

iter = 0;
min_norm = 10e6;
best_X = X;
tolerance = 10e-6;

while norm(f) > tolerance && iter < 100
    f = [l2*sin(theta_2) + l3*sin(X(1)-pi) - e; l2*cos(theta_2) + l3*cos(X(1) - pi) + e*cos(pi - theta_4) - X(2)];
    J = [l3*cos(X(1)-pi), 0; -l3*sin(X(1) - pi), -1];

    delta_x = -J\f;
    X = X + delta_x;

    iter = iter + 1;
    % fprintf('Iter %d: X = [%f, %f], |f| = %f\n', iter, X(1), X(2), norm(f));

    if norm(f) < min_norm
        min_norm = norm(f);
        best_X = X;
    end

end

fprintf('Iter %d: theta_3 = %f, d = %f, |f| = %f', iter, rad2deg(best_X(1)), best_X(2))
disp(min_norm)