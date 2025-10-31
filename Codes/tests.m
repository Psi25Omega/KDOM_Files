% l1 = 6;
l2 = 35.5;
l3 = 101.6;
% l4 = 7;
e = 25.4;
theta_4 = 30*pi/180;

X = [deg2rad(45); deg2rad(70)]; % theta_2, theta_3

f = [l2*sin(X(1)) + l3*sin(X(2)- pi) - e; ];
J = [-l2*sin(X(1)), -l3*sin(X(2)); l2*cos(X(1)), l3*cos(X(2))];

iter = 0;
min_norm = 10e6;
best_X = X;

while norm(f) > 0.01 && iter < 100
    J = [-l2*sin(X(1)), -l3*sin(X(2)); l2*cos(X(1)),  l3*cos(X(2))];

    f = [l2*cos(X(1)) + l3*cos(X(2)) - l4*cos(theta_4) - l1; l2*sin(X(1)) + l3*sin(X(2)) - l4*sin(theta_4)];

    delta_x = -J\f;
    X = X + delta_x;

    iter = iter + 1;
    % fprintf('Iter %d: X = [%f, %f], |f| = %f\n', iter, X(1), X(2), norm(f));

    if norm(f) < min_norm
        min_norm = norm(f);
        best_X = X;
    end

end

disp(iter)
disp(best_X); disp(min_norm)