#include "leetcode.h"
#include "test_util.h"

int orderOfLargestPlusSign(int n, int **mines, int minesSize, int *minesColSize);

int main(void)
{
    int cols[] = {2};
    int **no = NULL;
    CHECK_EQ_INT(orderOfLargestPlusSign(1, no, 0, cols), 1);
    CHECK_EQ_INT(orderOfLargestPlusSign(2, no, 0, cols), 1);
    CHECK_EQ_INT(orderOfLargestPlusSign(3, no, 0, cols), 2);
    CHECK_EQ_INT(orderOfLargestPlusSign(5, no, 0, cols), 3);

    int c0[] = {1, 1};
    int *mc[] = {c0};
    int cols1[] = {2};
    CHECK_EQ_INT(orderOfLargestPlusSign(3, mc, 1, cols1), 1);

    int k0[] = {4, 2};
    int *mines3[] = {k0};
    int cols3[] = {2};
    CHECK_EQ_INT(orderOfLargestPlusSign(5, mines3, 1, cols3), 2);

    puts("764. Largest Plus Sign: OK");
    return 0;
}
