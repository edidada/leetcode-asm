#include "test_util.h"

int minNumberOperations(int *target, int targetSize);

int main(void)
{
    int a[] = {1, 2, 3, 2, 1};
    CHECK_EQ_INT(minNumberOperations(a, 5), 3);
    int b[] = {3, 1, 1, 2};
    CHECK_EQ_INT(minNumberOperations(b, 4), 4);
    int c[] = {3, 1, 5, 4, 2};
    CHECK_EQ_INT(minNumberOperations(c, 5), 7);
    int d[] = {1};
    CHECK_EQ_INT(minNumberOperations(d, 1), 1);
    int e[] = {1, 1, 1};
    CHECK_EQ_INT(minNumberOperations(e, 3), 1);
    puts("1526. Minimum Number of Increments on Subarrays: OK");
    return 0;
}
