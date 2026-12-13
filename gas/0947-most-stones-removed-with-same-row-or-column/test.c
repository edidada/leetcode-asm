#include "leetcode.h"
#include "test_util.h"

int removeStones(int **stones, int stonesSize, int *stonesColSize);

int main(void)
{
    int a1[] = {0, 0}, a2[] = {0, 1}, a3[] = {1, 0}, a4[] = {1, 2};
    int a5[] = {2, 1}, a6[] = {2, 2};
    int *s1[] = {a1, a2, a3, a4, a5, a6};
    int c1[] = {2, 2, 2, 2, 2, 2};
    CHECK_EQ_INT(removeStones(s1, 6, c1), 5);

    int b1[] = {0, 0}, b2[] = {0, 2}, b3[] = {1, 1}, b4[] = {2, 0}, b5[] = {2, 2};
    int *s2[] = {b1, b2, b3, b4, b5};
    int c2[] = {2, 2, 2, 2, 2};
    CHECK_EQ_INT(removeStones(s2, 5, c2), 3);

    int d1[] = {0, 0};
    int *s3[] = {d1};
    int c3[] = {2};
    CHECK_EQ_INT(removeStones(s3, 1, c3), 0);

    puts("947. Most Stones Removed with Same Row or Column: OK");
    return 0;
}