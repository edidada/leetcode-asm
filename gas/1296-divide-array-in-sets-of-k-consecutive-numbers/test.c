#include "test_util.h"

int isPossibleDivide(int *nums, int numsSize, int k);

int main(void)
{
    int a[] = {1, 2, 3, 3, 4, 4, 5, 6};
    CHECK_EQ_INT(isPossibleDivide(a, 8, 4), 1);
    int b[] = {3, 2, 1, 2, 3, 4, 3, 4, 5, 9, 10, 11};
    CHECK_EQ_INT(isPossibleDivide(b, 12, 3), 1);
    int c[] = {1, 2, 3, 4};
    CHECK_EQ_INT(isPossibleDivide(c, 4, 3), 0);
    int d[] = {15, 16, 17, 18, 19, 16, 17, 18, 19, 20, 6, 7, 8, 9, 10, 3, 4, 5, 6, 7};
    CHECK_EQ_INT(isPossibleDivide(d, 20, 5), 1);
    int e[] = {5, 5, 5};
    CHECK_EQ_INT(isPossibleDivide(e, 3, 1), 1);
    int f[] = {1, 1, 2, 2, 3, 3};
    CHECK_EQ_INT(isPossibleDivide(f, 6, 3), 1);
    puts("1296. Divide Array in Sets of K Consecutive Numbers: OK");
    return 0;
}