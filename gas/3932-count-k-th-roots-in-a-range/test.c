#include <stdbool.h>
#include "test_util.h"

int countKthRoots(int l, int r, int k);

int main(void)
{
    CHECK_EQ_INT(countKthRoots(1, 9, 3), 2);
    CHECK_EQ_INT(countKthRoots(8, 30, 2), 3);
    CHECK_EQ_INT(countKthRoots(1, 5, 1), 5);
    CHECK_EQ_INT(countKthRoots(2, 3, 2), 0);
    CHECK_EQ_INT(countKthRoots(1, 1, 5), 1);

    puts("3932. Count K-th Roots in a Range: OK");
    return 0;
}