#include "test_util.h"

int maximalSquare(char **matrix, int rows, int cols);

int main(void)
{
    char r0[] = {'1', '0', '1', '0', '0'};
    char r1[] = {'1', '0', '1', '1', '1'};
    char r2[] = {'1', '1', '1', '1', '1'};
    char r3[] = {'1', '0', '0', '1', '0'};
    char *m1[] = {r0, r1, r2, r3};
    CHECK_EQ_INT(maximalSquare(m1, 4, 5), 4);

    char s0[] = {'0', '1'};
    char s1[] = {'1', '0'};
    char *m2[] = {s0, s1};
    CHECK_EQ_INT(maximalSquare(m2, 2, 2), 1);

    char t0[] = {'0'};
    char *m3[] = {t0};
    CHECK_EQ_INT(maximalSquare(m3, 1, 1), 0);

    char u0[] = {'1', '1'};
    char u1[] = {'1', '1'};
    char *m4[] = {u0, u1};
    CHECK_EQ_INT(maximalSquare(m4, 2, 2), 4);

    puts("221. Maximal Square: OK");
    return 0;
}
