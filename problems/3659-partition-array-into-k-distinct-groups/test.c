#include <stdbool.h>
#include "test_util.h"

bool partitionArray(int *nums, int numsSize, int k);

int main(void)
{
    int a[] = {1, 2, 3, 4};
    CHECK(partitionArray(a, 4, 2) == true);

    int b[] = {3, 5, 2, 2};
    CHECK(partitionArray(b, 4, 2) == true);

    int c[] = {1, 5, 2, 3};
    CHECK(partitionArray(c, 4, 3) == false);

    int d[] = {1, 1};
    CHECK(partitionArray(d, 2, 2) == false);

    int e[] = {1, 1, 2, 2};
    CHECK(partitionArray(e, 4, 2) == true);

    int f[] = {5};
    CHECK(partitionArray(f, 1, 1) == true);

    puts("3659. Partition Array Into K-Distinct Groups: OK");
    return 0;
}
