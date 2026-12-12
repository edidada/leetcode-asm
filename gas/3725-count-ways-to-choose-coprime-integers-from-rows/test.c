#include "test_util.h"

int countCoprime(int **mat, int matSize, int *matColSize);

int main(void)
{
    int r1a[] = {1, 2};
    int r1b[] = {3, 4};
    int *m1[] = {r1a, r1b};
    int c1[] = {2, 2};
    CHECK_EQ_INT(countCoprime(m1, 2, c1), 3);

    int r2a[] = {2, 2};
    int r2b[] = {2, 2};
    int *m2[] = {r2a, r2b};
    int c2[] = {2, 2};
    CHECK_EQ_INT(countCoprime(m2, 2, c2), 0);

    int r3a[] = {1, 1};
    int r3b[] = {1, 1};
    int *m3[] = {r3a, r3b};
    int c3[] = {2, 2};
    CHECK_EQ_INT(countCoprime(m3, 2, c3), 4);

    int r4a[] = {6, 10};
    int r4b[] = {15, 7};
    int *m4[] = {r4a, r4b};
    int c4[] = {2, 2};
    CHECK_EQ_INT(countCoprime(m4, 2, c4), 2);

    puts("3725. Count Ways to Choose Coprime Integers from Rows: OK");
    return 0;
}
