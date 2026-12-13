#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

static int near(double a, double b) { double d = a - b; if (d < 0) d = -d; return d < 1e-9; }

int main(void) {
    char *e1[][2] = {{"a", "b"}, {"b", "c"}};
    double v1[2] = {2.0, 3.0};
    char **ep1[2] = {e1[0], e1[1]};
    int ec1[2] = {2, 2};
    char *q1[][2] = {{"a", "c"}, {"b", "a"}, {"a", "e"}, {"a", "a"}, {"x", "x"}};
    char **qp1[5] = {q1[0], q1[1], q1[2], q1[3], q1[4]};
    int qc1[5] = {2, 2, 2, 2, 2};
    int n1 = 0;
    double *r1 = calcEquation(ep1, 2, ec1, v1, 2, qp1, 5, qc1, &n1);
    CHECK_EQ_INT(n1, 5);
    CHECK(near(r1[0], 6.0));
    CHECK(near(r1[1], 0.5));
    CHECK(near(r1[2], -1.0));
    CHECK(near(r1[3], 1.0));
    CHECK(near(r1[4], -1.0));

    char *e2[][2] = {{"a", "b"}, {"b", "c"}, {"bc", "cd"}};
    double v2[3] = {1.5, 2.5, 5.0};
    char **ep2[3] = {e2[0], e2[1], e2[2]};
    int ec2[3] = {2, 2, 2};
    char *q2[][2] = {{"a", "c"}, {"c", "b"}, {"bc", "cd"}, {"cd", "bc"}};
    char **qp2[4] = {q2[0], q2[1], q2[2], q2[3]};
    int qc2[4] = {2, 2, 2, 2};
    int n2 = 0;
    double *r2 = calcEquation(ep2, 3, ec2, v2, 3, qp2, 4, qc2, &n2);
    CHECK(near(r2[0], 3.75));
    CHECK(near(r2[1], 0.4));
    CHECK(near(r2[2], 5.0));
    CHECK(near(r2[3], 0.2));
    puts("399. Evaluate Division: OK");
    return 0;
}