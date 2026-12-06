#include "test_util.h"

int *distributeCandies(int candies, int num_people, int *returnSize);

int main(void)
{
    int size = 0;
    int e1[] = {1, 2, 3, 1};
    int *r = distributeCandies(7, 4, &size);
    CHECK_EQ_INT(size, 4);
    CHECK_INT_ARRAY(r, e1, 4);

    int e2[] = {5, 2, 3};
    r = distributeCandies(10, 3, &size);
    CHECK_EQ_INT(size, 3);
    CHECK_INT_ARRAY(r, e2, 3);

    int e3[] = {1};
    r = distributeCandies(1, 1, &size);
    CHECK_INT_ARRAY(r, e3, 1);

    puts("1103. Distribute Candies to People: OK");
    return 0;
}
