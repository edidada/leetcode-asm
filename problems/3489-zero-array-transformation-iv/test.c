#include "test_util.h"

int minZeroArray(int *nums, int numsSize, int **queries, int queriesSize, int *queriesColSize);

int main(void)
{
    int cs1[] = {3};
    int a1[] = {2, 0, 2};
    int *q1[] = {(int[]){0, 2, 1}, (int[]){0, 2, 1}, (int[]){1, 1, 3}};
    CHECK_EQ_INT(minZeroArray(a1, 3, q1, 3, cs1), 2);

    int a2[] = {4, 3, 2, 1};
    int *q2[] = {(int[]){1, 3, 2}, (int[]){0, 2, 1}};
    CHECK_EQ_INT(minZeroArray(a2, 4, q2, 2, cs1), -1);

    int a3[] = {1, 0, 2};
    int *q3[] = {(int[]){0, 2, 1}};
    CHECK_EQ_INT(minZeroArray(a3, 3, q3, 1, cs1), -1);

    int a4[] = {0, 0};
    int *q4[] = {(int[]){0, 1, 1}};
    CHECK_EQ_INT(minZeroArray(a4, 2, q4, 1, cs1), 0);

    puts("3489. Zero Array Transformation IV: OK");
    return 0;
}
