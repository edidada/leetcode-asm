#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int tupleSameProduct(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 3, 4, 6};
    CHECK_EQ_INT(tupleSameProduct(a1, 4), 8);

    int a2[] = {1, 2, 4, 5, 10};
    CHECK_EQ_INT(tupleSameProduct(a2, 5), 16);

    int a3[] = {2, 3, 4, 6, 8, 12};
    CHECK_EQ_INT(tupleSameProduct(a3, 6), 40);

    int a4[] = {1, 2, 3};
    CHECK_EQ_INT(tupleSameProduct(a4, 3), 0);

    int a5[] = {2, 3};
    CHECK_EQ_INT(tupleSameProduct(a5, 2), 0);

    puts("1726. Tuple with Same Product: OK");
    return 0;
}
