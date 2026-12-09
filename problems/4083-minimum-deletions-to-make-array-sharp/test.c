#include <stdbool.h>
#include "test_util.h"

int minDeletions(int *nums, int numsSize);

int main(void)
{
    int a[] = {1, 1, 2, 2, 3};
    CHECK_EQ_INT(minDeletions(a, 5), 2);
    int b[] = {1, 2, 3};
    CHECK_EQ_INT(minDeletions(b, 3), 0);
    int c[] = {5, 5, 5};
    CHECK_EQ_INT(minDeletions(c, 3), 2);
    int d[] = {1};
    CHECK_EQ_INT(minDeletions(d, 1), 0);

    puts("4083. Minimum Deletions to Make Array Sharp: OK");
    return 0;
}