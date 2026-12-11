#include "test_util.h"

int maximumGood(int **statements, int statementsSize, int *statementsColSize);

static int run(int n, int st[][3])
{
    int *p[3] = {st[0], st[1], st[2]};
    int c = 3;
    return maximumGood(p, n, &c);
}

int main(void)
{
    int a[3][3] = {{2, 1, 2}, {1, 2, 2}, {2, 0, 2}};
    CHECK_EQ_INT(run(3, a), 2);

    int b[3][3] = {{2, 0, 2}, {0, 2, 2}, {2, 2, 2}};
    CHECK_EQ_INT(run(3, b), 2);

    int c[2][3] = {{2, 1, 0}, {1, 2, 0}};
    int *p2[2] = {c[0], c[1]};
    int cc = 3;
    CHECK_EQ_INT(maximumGood(p2, 2, &cc), 2);

    puts("2151. Maximum Good People Based on Statements: OK");
    return 0;
}
