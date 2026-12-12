#include "test_util.h"

int *shortestAlternatingPaths(int n, int **red, int rn, int *rc, int **blue, int bn, int *bc, int *rs);

int main(void)
{
    int e1[2] = {0, 1};
    int e2[2] = {1, 2};
    int *red1[2] = {e1, e2};
    int rc1[2] = {2, 2};
    int e3[2] = {1, 2};
    int *blue1[1] = {e3};
    int bc1[1] = {2};
    int n1 = 0;
    int *r1 = shortestAlternatingPaths(3, red1, 2, rc1, blue1, 1, bc1, &n1);
    CHECK_EQ_INT(n1, 3);
    CHECK_EQ_INT(r1[0], 0);
    CHECK_EQ_INT(r1[1], 1);
    CHECK_EQ_INT(r1[2], 2);

    int f1[2] = {0, 1};
    int f2[2] = {1, 4};
    int *red2[2] = {f1, f2};
    int rc2[2] = {2, 2};
    int f3[2] = {1, 2};
    int f4[2] = {2, 3};
    int f5[2] = {3, 4};
    int *blue2[3] = {f3, f4, f5};
    int bc2[3] = {2, 2, 2};
    int n2 = 0;
    int *r2 = shortestAlternatingPaths(5, red2, 2, rc2, blue2, 3, bc2, &n2);
    CHECK_EQ_INT(n2, 5);
    CHECK_EQ_INT(r2[0], 0);
    CHECK_EQ_INT(r2[1], 1);
    CHECK_EQ_INT(r2[2], 2);
    CHECK_EQ_INT(r2[3], -1);
    CHECK_EQ_INT(r2[4], -1);

    int n3 = 0;
    int *r3 = shortestAlternatingPaths(2, red2, 1, rc2, blue2, 0, bc2, &n3);
    CHECK_EQ_INT(n3, 2);
    CHECK_EQ_INT(r3[0], 0);
    CHECK_EQ_INT(r3[1], 1);
    puts("1129. Shortest Path with Alternating Colors: OK");
    return 0;
}