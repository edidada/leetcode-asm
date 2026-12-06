#include "test_util.h"

int *answerQueries(int *nums, int numsSize, int *queries, int queriesSize, int *returnSize);

int main(void)
{
    int a1[] = {4, 5, 2, 1};
    int q1[] = {3, 10, 21};
    int size = 0;
    int e1[] = {2, 3, 4};
    int *r = answerQueries(a1, 4, q1, 3, &size);
    CHECK_EQ_INT(size, 3);
    CHECK_INT_ARRAY(r, e1, 3);

    int a2[] = {2, 3, 4, 5};
    int q2[] = {1};
    int e2[] = {0};
    r = answerQueries(a2, 4, q2, 1, &size);
    CHECK_EQ_INT(size, 1);
    CHECK_INT_ARRAY(r, e2, 1);

    puts("2389. Longest Subsequence With Limited Sum: OK");
    return 0;
}
