#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *onceTwice(int *nums, int numsSize, int *returnSize);

int main(void)
{
    int a1[] = {1, 1, 2, 2, 2, 3};
    int size1 = 0;
    int *r1 = onceTwice(a1, 6, &size1);
    CHECK_EQ_INT(size1, 2);
    CHECK_EQ_INT(r1[0], 1);
    CHECK_EQ_INT(r1[1], 1);

    int a2[] = {2, 2, 3, 3, 4};
    int size2 = 0;
    int *r2 = onceTwice(a2, 5, &size2);
    CHECK_EQ_INT(size2, 2);
    CHECK_EQ_INT(r2[0], 1);
    CHECK_EQ_INT(r2[1], 2);

    int a3[] = {1, 2, 3};
    int size3 = 0;
    int *r3 = onceTwice(a3, 3, &size3);
    CHECK_EQ_INT(size3, 2);
    CHECK_EQ_INT(r3[0], 3);
    CHECK_EQ_INT(r3[1], 0);

    int a4[] = {1, 1};
    int size4 = 0;
    int *r4 = onceTwice(a4, 2, &size4);
    CHECK_EQ_INT(size4, 2);
    CHECK_EQ_INT(r4[0], 0);
    CHECK_EQ_INT(r4[1], 1);

    puts("3595. Once Twice: OK");
    return 0;
}
