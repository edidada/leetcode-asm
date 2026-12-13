#include "leetcode.h"
#include "test_util.h"

static void run(int **iv, int n, const int *exp, int en)
{
    int cs[8] = {2, 2, 2, 2, 2, 2, 2, 2};
    int rs = -1;
    int *r = findRightInterval(iv, n, cs, &rs);
    CHECK_EQ_INT(rs, en);
    CHECK_INT_ARRAY(r, exp, en);
}

int main(void)
{
    int a1[] = {1, 2};
    int *a[] = {a1};
    int ea[] = {-1};
    run(a, 1, ea, 1);

    int b1[] = {3, 4}, b2[] = {2, 3}, b3[] = {1, 2};
    int *b[] = {b1, b2, b3};
    int eb[] = {-1, 0, 1};
    run(b, 3, eb, 3);

    int c1[] = {1, 4}, c2[] = {2, 3}, c3[] = {3, 4};
    int *c[] = {c1, c2, c3};
    int ec[] = {-1, 2, -1};
    run(c, 3, ec, 3);

    int d1[] = {1, 1}, d2[] = {3, 4};
    int *d[] = {d1, d2};
    int ed[] = {0, -1};
    run(d, 2, ed, 2);

    puts("436. Find Right Interval: OK");
    return 0;
}
