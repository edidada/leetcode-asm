#include "test_util.h"

int maxRemoval(int *nums, int numsSize, int **queries, int queriesSize, int *queriesColSize);

int main(void)
{
    int cs1[] = {2};
    int a1[] = {2, 0, 2};
    int *q1[] = {(int[]){0, 2}, (int[]){0, 2}, (int[]){1, 1}};
    CHECK_EQ_INT(maxRemoval(a1, 3, q1, 3, cs1), 1);

    int a2[] = {1, 1, 1, 1};
    int *q2[] = {(int[]){1, 3}, (int[]){0, 2}, (int[]){0, 1}};
    CHECK_EQ_INT(maxRemoval(a2, 4, q2, 3, cs1), 1);

    int a3[] = {0, 0};
    int *q3[] = {(int[]){0, 1}};
    CHECK_EQ_INT(maxRemoval(a3, 2, q3, 1, cs1), 1);

    int a4[] = {2, 0};
    int *q4[] = {(int[]){0, 0}};
    CHECK_EQ_INT(maxRemoval(a4, 2, q4, 1, cs1), -1);

    puts("3362. Zero Array Transformation III: OK");
    return 0;
}
