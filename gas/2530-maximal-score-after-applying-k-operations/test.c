#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long maxKelements(int *nums, int numsSize, int k);

int main(void)
{
    int a[] = {10, 10, 10, 10, 10};
    CHECK_EQ_INT(maxKelements(a, 5, 5), 50);

    int b[] = {1, 10, 3, 3, 3};
    CHECK_EQ_INT(maxKelements(b, 5, 3), 17);

    int c[] = {5};
    CHECK_EQ_INT(maxKelements(c, 1, 1), 5);

    int d[] = {1};
    CHECK_EQ_INT(maxKelements(d, 1, 7), 7);

    int e[] = {1000000000};
    CHECK_EQ_INT(maxKelements(e, 1, 2), 1333333334);

    puts("2530. Maximal Score After Applying K Operations: OK");
    return 0;
}
