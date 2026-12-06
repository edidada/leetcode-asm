#include "test_util.h"

int smallestMissingMultiple(int *nums, int numsSize, int k);

int main(void)
{
    int a[] = {8, 2, 3, 4, 6};
    int b[] = {1, 4, 7, 10, 15};
    int c[] = {2, 4, 6};

    CHECK_EQ_INT(smallestMissingMultiple(a, 5, 2), 10);
    CHECK_EQ_INT(smallestMissingMultiple(b, 5, 5), 5);
    CHECK_EQ_INT(smallestMissingMultiple(c, 3, 2), 2);

    puts("3718. Smallest Missing Multiple of K: OK");
    return 0;
}
