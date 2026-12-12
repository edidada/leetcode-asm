#include <stdbool.h>
#include "test_util.h"

bool uniformArray(int *nums1, int nums1Size);

int main(void)
{
    int a[] = {2, 3};
    CHECK(uniformArray(a, 2) == true);

    int b[] = {4, 6};
    CHECK(uniformArray(b, 2) == true);

    int c[] = {1};
    CHECK(uniformArray(c, 1) == true);

    int d[] = {2, 4, 7};
    CHECK(uniformArray(d, 3) == true);

    puts("3875. Construct Uniform Parity Array I: OK");
    return 0;
}