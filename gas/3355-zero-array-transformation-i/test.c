#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool isZeroArray(int *nums, int numsSize, int **queries,
                 int queriesSize, int *queriesColSize);

int main(void)
{
    int a1[] = {1, 0, 1};
    int qa0[] = {0, 2};
    int *q1[] = {qa0};
    int c1 = 2;
    CHECK(isZeroArray(a1, 3, q1, 1, &c1));

    int a2[] = {4, 3, 2, 1};
    int qb0[] = {1, 3};
    int qb1[] = {0, 2};
    int *q2[] = {qb0, qb1};
    int c2 = 2;
    CHECK(!isZeroArray(a2, 4, q2, 2, &c2));

    int a3[] = {1, 2, 3};
    int qc0[] = {0, 0};
    int qc1[] = {0, 1};
    int qc2[] = {1, 1};
    int qc3[] = {1, 2};
    int *q3[] = {qc0, qc1, qc2, qc3};
    int c3 = 2;
    CHECK(!isZeroArray(a3, 3, q3, 4, &c3));

    int a4[] = {2, 1, 0};
    int qd0[] = {0, 2};
    int qd1[] = {0, 1};
    int *q4[] = {qd0, qd1};
    int c4 = 2;
    CHECK(isZeroArray(a4, 3, q4, 2, &c4));

    int a5[] = {0, 0, 0};
    int qe0[] = {0, 2};
    int *q5[] = {qe0};
    int c5 = 2;
    CHECK(isZeroArray(a5, 3, q5, 1, &c5));

    puts("3355. Zero Array Transformation I: OK");
    return 0;
}
