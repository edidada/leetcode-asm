#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int t1[] = {1, 3};
    int t2[] = {2, 3};
    int t3[] = {3, 1};
    int *trust1[] = {t1, t2, t3};
    int c1[] = {2, 2, 2};
    CHECK_EQ_INT(findJudge(3, trust1, 3, c1), 3);

    int u1[] = {1, 3};
    int u2[] = {2, 3};
    int u3[] = {3, 1};
    int u4[] = {3, 2};
    int *trust2[] = {u1, u2, u3, u4};
    int c2[] = {2, 2, 2, 2};
    CHECK_EQ_INT(findJudge(3, trust2, 4, c2), -1);

    int *trust3[] = {NULL};
    int c3[] = {0};
    CHECK_EQ_INT(findJudge(1, trust3, 0, c3), 1);

    int v1[] = {1, 2};
    int *trust4[] = {v1};
    int c4[] = {2};
    CHECK_EQ_INT(findJudge(2, trust4, 1, c4), 2);

    int w1[] = {1, 2};
    int w2[] = {2, 3};
    int *trust5[] = {w1, w2};
    int c5[] = {2, 2};
    CHECK_EQ_INT(findJudge(3, trust5, 2, c5), -1);

    puts("997. Find the Town Judge: OK");
    return 0;
}
