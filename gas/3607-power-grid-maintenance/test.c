#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *processQueries(int c, int **connections, int connectionsSize,
                    int *connectionsColSize, int **queries, int queriesSize,
                    int *queriesColSize, int *returnSize);

int main(void)
{
    int size = 0;

    int c1a[] = {1, 2};
    int *g1[] = {c1a};
    int cc1[] = {2};

    int q0[] = {1, 1};
    int q1[] = {2, 1};
    int q2[] = {1, 1};
    int q3[] = {1, 2};
    int q4[] = {2, 2};
    int q5[] = {1, 2};
    int *qs1[] = {q0, q1, q2, q3, q4, q5};
    int qc1[] = {2, 2, 2, 2, 2, 2};

    int *r1 = processQueries(3, g1, 1, cc1, qs1, 6, qc1, &size);
    int e1[] = {1, 2, 2, -1};
    CHECK_EQ_INT(size, 4);
    CHECK_INT_ARRAY(r1, e1, 4);

    int c2a[] = {1, 2};
    int c2b[] = {2, 3};
    int c2c[] = {3, 4};
    int c2d[] = {4, 5};
    int *g2[] = {c2a, c2b, c2c, c2d};
    int cc2[] = {2, 2, 2, 2};

    int p0[] = {1, 3};
    int p1[] = {2, 1};
    int p2[] = {1, 1};
    int p3[] = {1, 3};
    int p4[] = {2, 2};
    int p5[] = {1, 2};
    int *qs2[] = {p0, p1, p2, p3, p4, p5};
    int qc2[] = {2, 2, 2, 2, 2, 2};

    int *r2 = processQueries(5, g2, 4, cc2, qs2, 6, qc2, &size);
    int e2[] = {3, 2, 3, 3};
    CHECK_EQ_INT(size, 4);
    CHECK_INT_ARRAY(r2, e2, 4);

    int q3a[] = {1, 1};
    int q3b[] = {2, 1};
    int q3c[] = {1, 1};
    int *qs3[] = {q3a, q3b, q3c};
    int qc3[] = {2, 2, 2};
    int *r3 = processQueries(3, NULL, 0, NULL, qs3, 3, qc3, &size);
    int e3[] = {1, -1};
    CHECK_EQ_INT(size, 2);
    CHECK_INT_ARRAY(r3, e3, 2);

    puts("3607. Power Grid Maintenance: OK");
    return 0;
}
