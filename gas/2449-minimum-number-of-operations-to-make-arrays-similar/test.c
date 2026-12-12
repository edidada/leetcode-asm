#include "test_util.h"

long long makeSimilar(int *nums, int numsSize, int *target, int targetSize);

int main(void)
{
    int a1[] = {8, 12, 6};
    int t1[] = {2, 14, 10};
    CHECK_EQ_INT(makeSimilar(a1, 3, t1, 3), 2);

    int a2[] = {1, 2, 5};
    int t2[] = {4, 1, 3};
    CHECK_EQ_INT(makeSimilar(a2, 3, t2, 3), 1);

    int a3[] = {1, 1, 1, 1, 1};
    int t3[] = {1, 1, 1, 1, 1};
    CHECK_EQ_INT(makeSimilar(a3, 5, t3, 5), 0);

    puts("2449. Minimum Number of Operations to Make Arrays Similar: OK");
    return 0;
}
