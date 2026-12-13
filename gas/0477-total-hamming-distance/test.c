#include "test_util.h"

int totalHammingDistance(int *nums, int numsSize);

int main(void)
{
    {
        int a[] = {4, 14, 2};
        CHECK_EQ_INT(totalHammingDistance(a, 3), 6);
    }
    {
        int a[] = {4, 14, 4};
        CHECK_EQ_INT(totalHammingDistance(a, 3), 4);
    }
    {
        int a[] = {0};
        CHECK_EQ_INT(totalHammingDistance(a, 1), 0);
    }
    {
        int a[] = {0, 0, 0};
        CHECK_EQ_INT(totalHammingDistance(a, 3), 0);
    }

    puts("477. Total Hamming Distance: OK");
    return 0;
}