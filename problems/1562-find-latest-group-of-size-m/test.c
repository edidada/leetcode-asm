#include "test_util.h"

int findLatestStep(int *arr, int arrSize, int m);

int main(void)
{
    int a[] = {3, 5, 1, 2, 4};
    CHECK_EQ_INT(findLatestStep(a, 5, 1), 4);
    int b[] = {3, 1, 5, 4, 2};
    CHECK_EQ_INT(findLatestStep(b, 5, 2), -1);
    int c[] = {1};
    CHECK_EQ_INT(findLatestStep(c, 1, 1), 1);
    int d[] = {2, 1};
    CHECK_EQ_INT(findLatestStep(d, 2, 2), 2);
    int e[] = {1, 2, 3};
    CHECK_EQ_INT(findLatestStep(e, 3, 3), 3);
    puts("1562. Find Latest Group of Size M: OK");
    return 0;
}
