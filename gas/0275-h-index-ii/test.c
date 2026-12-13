#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a[] = {0, 1, 3, 5, 6};
    CHECK_EQ_INT(hIndex(a, 5), 3);

    int b[] = {1, 2, 100};
    CHECK_EQ_INT(hIndex(b, 3), 2);

    int c[] = {0};
    CHECK_EQ_INT(hIndex(c, 1), 0);

    int d[] = {100};
    CHECK_EQ_INT(hIndex(d, 1), 1);

    int e[] = {1, 1, 1};
    CHECK_EQ_INT(hIndex(e, 3), 1);

    int f[] = {0, 0, 2};
    CHECK_EQ_INT(hIndex(f, 3), 1);

    puts("275. H-Index II: OK");
    return 0;
}