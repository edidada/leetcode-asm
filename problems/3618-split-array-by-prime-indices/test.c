#include "test_util.h"

long long splitArray(int *nums, int numsSize);

int main(void)
{
    int a[] = {2, 3, 4};
    int b[] = {-1, 5, 7, 0};
    int c[] = {1};

    CHECK(splitArray(a, 3) == 1);
    CHECK(splitArray(b, 4) == 3);
    CHECK(splitArray(c, 1) == 1);

    puts("3618. Split Array by Prime Indices: OK");
    return 0;
}
