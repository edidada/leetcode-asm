#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

long long *minOperations(int *nums, int numsSize, int *queries, int queriesSize);

int main(void)
{
    int n1[] = {3, 1, 6, 8};
    int q1[] = {1, 5};
    long long *r = minOperations(n1, 4, q1, 2);
    CHECK_EQ_INT(r[0], 14);
    CHECK_EQ_INT(r[1], 10);

    int n2[] = {2, 9, 6, 3};
    int q2[] = {10};
    r = minOperations(n2, 4, q2, 1);
    CHECK_EQ_INT(r[0], 20);

    int n3[] = {5};
    int q3[] = {5, 1, 10};
    r = minOperations(n3, 1, q3, 3);
    CHECK_EQ_INT(r[0], 0);
    CHECK_EQ_INT(r[1], 4);
    CHECK_EQ_INT(r[2], 5);

    int n4[] = {1, 1, 1};
    int q4[] = {0, 1, 2};
    r = minOperations(n4, 3, q4, 3);
    CHECK_EQ_INT(r[0], 3);
    CHECK_EQ_INT(r[1], 0);
    CHECK_EQ_INT(r[2], 3);

    puts("2602. Minimum Operations to Make All Array Elements Equal: OK");
    return 0;
}
