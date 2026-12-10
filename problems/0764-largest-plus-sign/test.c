#include <stdbool.h>
#include "test_util.h"

int orderOfLargestPlusSign(int n, int **mines, int minesSize, int *minesColSize);

int main(void)
{
    int m0[2] = {4, 2};
    int *m1[1] = {m0};
    int cs[1] = {2};
    CHECK_EQ_INT(orderOfLargestPlusSign(5, m1, 1, cs), 2);

    int p0[2] = {0, 0};
    int *m2[1] = {p0};
    CHECK_EQ_INT(orderOfLargestPlusSign(1, m2, 1, cs), 0);

    int q0[2] = {0, 0};
    int *m3[1] = {q0};
    CHECK_EQ_INT(orderOfLargestPlusSign(3, m3, 1, cs), 2);

    int r0[2] = {0, 1};
    int r1[2] = {1, 0};
    int *m4[2] = {r0, r1};
    CHECK_EQ_INT(orderOfLargestPlusSign(2, m4, 2, cs), 1);

    puts("764. Largest Plus Sign: OK");
    return 0;
}