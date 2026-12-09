#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int xorAfterQueries(int *nums, int numsSize, int **queries, int queriesSize, int *queriesColSize);

int main(void)
{
    int a1[] = {1, 1, 1};
    int q1[] = {0, 2, 1, 4};
    int *g1[] = {q1};
    int c1[] = {4};
    CHECK_EQ_INT(xorAfterQueries(a1, 3, g1, 1, c1), 4);

    int a2[] = {2, 3, 1, 5, 4};
    int q2[] = {1, 4, 2, 3};
    int q3[] = {0, 2, 1, 2};
    int *g2[] = {q2, q3};
    int c2[] = {4, 4};
    CHECK_EQ_INT(xorAfterQueries(a2, 5, g2, 2, c2), 31);

    int a3[] = {7};
    int q4[] = {0, 0, 1, 3};
    int *g3[] = {q4};
    int c3[] = {4};
    CHECK_EQ_INT(xorAfterQueries(a3, 1, g3, 1, c3), 21);

    puts("3653. XOR After Range Multiplication Queries I: OK");
    return 0;
}
