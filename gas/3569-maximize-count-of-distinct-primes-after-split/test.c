#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *maximumCount(int *nums, int numsSize, int **queries, int queriesSize,
                  int *queriesColSize, int *returnSize);

int main(void)
{
    int n1[] = {2, 1, 3, 1, 2};
    int q1a[] = {1, 2};
    int q1b[] = {3, 3};
    int *q1[] = {q1a, q1b};
    int c1[] = {2, 2};
    int r1n = 0;
    int *r1 = maximumCount(n1, 5, q1, 2, c1, &r1n);
    int e1[] = {3, 4};
    CHECK_EQ_INT(r1n, 2);
    CHECK_INT_ARRAY(r1, e1, 2);

    int n2[] = {2, 1, 4};
    int q2a[] = {0, 1};
    int *q2[] = {q2a};
    int c2[] = {2};
    int r2n = 0;
    int *r2 = maximumCount(n2, 3, q2, 1, c2, &r2n);
    int e2[] = {0};
    CHECK_EQ_INT(r2n, 1);
    CHECK_INT_ARRAY(r2, e2, 1);

    int n3[] = {2, 3, 5};
    int q3a[] = {1, 2};
    int *q3[] = {q3a};
    int c3[] = {2};
    int r3n = 0;
    int *r3 = maximumCount(n3, 3, q3, 1, c3, &r3n);
    int e3[] = {3};
    CHECK_EQ_INT(r3n, 1);
    CHECK_INT_ARRAY(r3, e3, 1);

    int n4[] = {2, 3};
    int q4a[] = {0, 5};
    int *q4[] = {q4a};
    int c4[] = {2};
    int r4n = 0;
    int *r4 = maximumCount(n4, 2, q4, 1, c4, &r4n);
    int e4[] = {2};
    CHECK_EQ_INT(r4n, 1);
    CHECK_INT_ARRAY(r4, e4, 1);

    int n5[] = {4, 6, 8};
    int q5a[] = {0, 2};
    int *q5[] = {q5a};
    int c5[] = {2};
    int r5n = 0;
    int *r5 = maximumCount(n5, 3, q5, 1, c5, &r5n);
    int e5[] = {1};
    CHECK_EQ_INT(r5n, 1);
    CHECK_INT_ARRAY(r5, e5, 1);

    int n6[] = {2, 3, 5, 7};
    int q6a[] = {0, 3};
    int *q6[] = {q6a};
    int c6[] = {2};
    int r6n = 0;
    int *r6 = maximumCount(n6, 4, q6, 1, c6, &r6n);
    int e6[] = {4};
    CHECK_EQ_INT(r6n, 1);
    CHECK_INT_ARRAY(r6, e6, 1);

    int n7[] = {2, 2, 3};
    int q7a[] = {1, 1};
    int *q7[] = {q7a};
    int c7[] = {2};
    int r7n = 0;
    int *r7 = maximumCount(n7, 3, q7, 1, c7, &r7n);
    int e7[] = {2};
    CHECK_EQ_INT(r7n, 1);
    CHECK_INT_ARRAY(r7, e7, 1);

    int n8[] = {2, 2, 3};
    int q8a[] = {0, 1};
    int *q8[] = {q8a};
    int c8[] = {2};
    int r8n = 0;
    int *r8 = maximumCount(n8, 3, q8, 1, c8, &r8n);
    int e8[] = {2};
    CHECK_EQ_INT(r8n, 1);
    CHECK_INT_ARRAY(r8, e8, 1);

    puts("3569. Maximize Count of Distinct Primes After Split: OK");
    return 0;
}
