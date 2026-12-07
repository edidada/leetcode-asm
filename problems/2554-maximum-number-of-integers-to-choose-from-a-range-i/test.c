#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxCount(int *banned, int bannedSize, int n, int maxSum);

int main(void)
{
    int a[] = {1, 6, 5};
    CHECK_EQ_INT(maxCount(a, 3, 5, 6), 2);

    int b[] = {1, 2, 3, 4, 5, 6, 7};
    CHECK_EQ_INT(maxCount(b, 7, 8, 1), 0);

    int c[] = {11};
    CHECK_EQ_INT(maxCount(c, 1, 7, 50), 7);

    int d[] = {0};
    CHECK_EQ_INT(maxCount(d, 1, 10, 20), 5);

    puts("2554. Maximum Number of Integers to Choose From a Range I: OK");
    return 0;
}
