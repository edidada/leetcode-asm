#include <stdbool.h>
#include "test_util.h"

bool canReach(int *arr, int arrSize, int start);

int main(void)
{
    int a[] = {4, 2, 3, 0, 3, 1, 2};
    CHECK_EQ_INT(canReach(a, 7, 5), 1);
    int b[] = {4, 2, 3, 0, 3, 1, 2};
    CHECK_EQ_INT(canReach(b, 7, 0), 1);
    int c[] = {3, 0, 2, 1, 2};
    CHECK_EQ_INT(canReach(c, 5, 2), 0);
    int d[] = {0};
    CHECK_EQ_INT(canReach(d, 1, 0), 1);
    puts("1306. Jump Game III: OK");
    return 0;
}