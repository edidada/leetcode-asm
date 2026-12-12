#include <stdbool.h>
#include "test_util.h"

int minimumSwaps(int *nums, int numsSize);

int main(void)
{
    int a[] = {0, 1, 0, 3, 12};
    CHECK_EQ_INT(minimumSwaps(a, 5), 2);
    int b[] = {1, 2, 3};
    CHECK_EQ_INT(minimumSwaps(b, 3), 0);
    int c[] = {0, 0, 0};
    CHECK_EQ_INT(minimumSwaps(c, 3), 0);
    int d[] = {0, 2};
    CHECK_EQ_INT(minimumSwaps(d, 2), 1);
    int e[] = {1, 0, 0};
    CHECK_EQ_INT(minimumSwaps(e, 3), 0);

    puts("3936. Minimum Swaps to Move Zeros to End: OK");
    return 0;
}