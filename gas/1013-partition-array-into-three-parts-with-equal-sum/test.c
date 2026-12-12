#include "test_util.h"
#include <stdbool.h>

bool canThreePartsEqualSum(int *arr, int arrSize);

int main(void)
{
    int a[11] = {0, 2, 1, -6, 6, -7, 9, 1, 2, 0, 1};
    CHECK(canThreePartsEqualSum(a, 11) == true);
    int b[11] = {0, 2, 1, -6, 6, 7, 9, -1, 2, 0, 1};
    CHECK(canThreePartsEqualSum(b, 11) == false);
    int c[10] = {3, 3, 6, 5, -2, 2, 5, 1, -9, 4};
    CHECK(canThreePartsEqualSum(c, 10) == true);
    int d[4] = {1, -1, 1, -1};
    CHECK(canThreePartsEqualSum(d, 4) == false);
    int e[3] = {1, 1, 1};
    CHECK(canThreePartsEqualSum(e, 3) == true);
    puts("1013. Partition Array Into Three Parts With Equal Sum: OK");
    return 0;
}