#include "test_util.h"

int longestMountain(int *arr, int arrSize);

int main(void)
{
    int a1[] = {2,1,4,7,3,2,5};
    CHECK_EQ_INT(longestMountain(a1, 7), 5);
    int a2[] = {2,2,2};
    CHECK_EQ_INT(longestMountain(a2, 3), 0);
    int a3[] = {0,1,2,3,4,5,6,7,8,9};
    CHECK_EQ_INT(longestMountain(a3, 10), 0);
    int a4[] = {0,2,0,2,0};
    CHECK_EQ_INT(longestMountain(a4, 5), 3);
    puts("845. Longest Mountain in Array: OK");
    return 0;
}