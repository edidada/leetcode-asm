#include "test_util.h"

long long *getDistances(int *arr, int arrSize, int *returnSize);

int main(void)
{
    int a[] = {2, 1, 3, 1, 2, 3, 3};
    int expect_a[] = {4, 2, 7, 2, 4, 4, 5};
    int rs = 0;
    long long *r = getDistances(a, 7, &rs);
    CHECK_EQ_INT(rs, 7);
    for (int i = 0; i < 7; ++i)
        CHECK_EQ_INT(r[i], expect_a[i]);

    int b[] = {10, 5, 10, 10};
    int expect_b[] = {5, 0, 3, 4};
    r = getDistances(b, 4, &rs);
    CHECK_EQ_INT(rs, 4);
    for (int i = 0; i < 4; ++i)
        CHECK_EQ_INT(r[i], expect_b[i]);

    int c[] = {1, 1};
    int expect_c[] = {1, 1};
    r = getDistances(c, 2, &rs);
    for (int i = 0; i < 2; ++i)
        CHECK_EQ_INT(r[i], expect_c[i]);

    puts("2121. Intervals Between Identical Elements: OK");
    return 0;
}
