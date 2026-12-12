#include "test_util.h"

int threeSumMulti(int *arr, int arrSize, int target);

int main(void)
{
    int a[] = {1, 1, 2, 2, 3, 3, 4, 4, 5, 5};
    CHECK_EQ_INT(threeSumMulti(a, 10, 8), 20);
    int b[] = {1, 1, 2, 2, 2, 2};
    CHECK_EQ_INT(threeSumMulti(b, 6, 5), 12);
    int c[] = {2, 1, 3};
    CHECK_EQ_INT(threeSumMulti(c, 3, 6), 1);
    puts("923. 3Sum With Multiplicity: OK");
    return 0;
}