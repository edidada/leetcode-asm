#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minZeroArray(int *nums, int numsSize, int **queries,
                 int queriesSize, int *queriesColSize);

int main(void)
{
    int a1[] = {2, 0, 2};
    int qa0[] = {0, 2};
    int qa1[] = {0, 2};
    int qa2[] = {1, 1};
    int *q1[] = {qa0, qa1, qa2};
    int c1 = 2;
    CHECK_EQ_INT(minZeroArray(a1, 3, q1, 3, &c1), 2);

    int a2[] = {4, 3, 2, 1};
    int qb0[] = {1, 3};
    int qb1[] = {0, 2};
    int *q2[] = {qb0, qb1};
    int c2 = 2;
    CHECK_EQ_INT(minZeroArray(a2, 4, q2, 2, &c2), -1);

    int a3[] = {1, 1, 1};
    int qc0[] = {0, 2};
    int *q3[] = {qc0};
    int c3 = 2;
    CHECK_EQ_INT(minZeroArray(a3, 3, q3, 1, &c3), 1);

    int a4[] = {2, 2, 2};
    int qd0[] = {0, 1};
    int qd1[] = {1, 2};
    int qd2[] = {0, 2};
    int *q4[] = {qd0, qd1, qd2};
    int c4 = 2;
    CHECK_EQ_INT(minZeroArray(a4, 3, q4, 3, &c4), 3);

    int a5[] = {1, 2, 3, 4};
    int qe0[] = {0, 3};
    int *q5[] = {qe0};
    int c5 = 2;
    CHECK_EQ_INT(minZeroArray(a5, 4, q5, 1, &c5), -1);

    int a6[] = {0, 0, 0};
    int qf0[] = {0, 2};
    int *q6[] = {qf0};
    int c6 = 2;
    CHECK_EQ_INT(minZeroArray(a6, 3, q6, 1, &c6), 0);

    puts("3356. Zero Array Transformation II: OK");
    return 0;
}
