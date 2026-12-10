#include "test_util.h"

int **criticalConnections(int n, int **connections, int connectionsSize, int *colSize,
                         int *returnSize, int **returnColumnSizes);

static int has_pair(int **res, int n, int a, int b)
{
    for (int i = 0; i < n; i++) {
        if ((res[i][0] == a && res[i][1] == b) || (res[i][0] == b && res[i][1] == a))
            return 1;
    }
    return 0;
}

int main(void)
{
    int c1[2] = {0, 1};
    int c2[2] = {1, 2};
    int c3[2] = {2, 0};
    int c4[2] = {1, 3};
    int *conn1[4] = {c1, c2, c3, c4};
    int cs1[4] = {2, 2, 2, 2};
    int n1 = 0;
    int *cols1 = 0;
    int **r1 = criticalConnections(4, conn1, 4, cs1, &n1, &cols1);
    CHECK_EQ_INT(n1, 1);
    CHECK_EQ_INT(cols1[0], 2);
    CHECK(has_pair(r1, n1, 1, 3));

    int d1[2] = {0, 1};
    int *conn2[1] = {d1};
    int cs2[1] = {2};
    int n2 = 0;
    int *cols2 = 0;
    int **r2 = criticalConnections(2, conn2, 1, cs2, &n2, &cols2);
    CHECK_EQ_INT(n2, 1);
    CHECK(has_pair(r2, n2, 0, 1));

    /* 环 + 尾链：0-1-2-0 成环，2-3 与 3-4 是桥 */
    int e1[2] = {0, 1};
    int e2[2] = {1, 2};
    int e3[2] = {2, 0};
    int e4[2] = {2, 3};
    int e5[2] = {3, 4};
    int *conn3[5] = {e1, e2, e3, e4, e5};
    int cs3[5] = {2, 2, 2, 2, 2};
    int n3 = 0;
    int *cols3 = 0;
    int **r3 = criticalConnections(5, conn3, 5, cs3, &n3, &cols3);
    CHECK_EQ_INT(n3, 2);
    CHECK(has_pair(r3, n3, 2, 3));
    CHECK(has_pair(r3, n3, 3, 4));

    /* 单点无边 */
    int n4 = 0;
    int *cols4 = 0;
    int **r4 = criticalConnections(1, conn2, 0, cs2, &n4, &cols4);
    (void)r4;
    CHECK_EQ_INT(n4, 0);
    puts("1192. Critical Connections in a Network: OK");
    return 0;
}