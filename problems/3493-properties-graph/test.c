#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numberOfComponents(int **properties, int propertiesSize,
                       int *propertiesColSize, int k);

int main(void)
{
    int p0[] = {1, 2};
    int p1[] = {1, 1};
    int p2[] = {3, 4};
    int p3[] = {4, 5};
    int p4[] = {5, 6};
    int p5[] = {7, 7};
    int *g1[] = {p0, p1, p2, p3, p4, p5};
    int c1[] = {2, 2, 2, 2, 2, 2};
    CHECK_EQ_INT(numberOfComponents(g1, 6, c1, 1), 3);

    int q0[] = {1, 2, 3};
    int q1[] = {2, 3, 4};
    int q2[] = {4, 3, 5};
    int *g2[] = {q0, q1, q2};
    int c2[] = {3, 3, 3};
    CHECK_EQ_INT(numberOfComponents(g2, 3, c2, 2), 1);
    CHECK_EQ_INT(numberOfComponents(g2, 3, c2, 3), 3);

    int r0[] = {1, 1};
    int r1[] = {1, 1};
    int *g3[] = {r0, r1};
    int c3[] = {2, 2};
    CHECK_EQ_INT(numberOfComponents(g3, 2, c3, 2), 2);
    CHECK_EQ_INT(numberOfComponents(g3, 2, c3, 1), 1);

    int s0[] = {5, 8, 8};
    int s1[] = {8, 9};
    int *g4[] = {s0, s1};
    int c4[] = {3, 2};
    CHECK_EQ_INT(numberOfComponents(g4, 2, c4, 1), 1);

    puts("3493. Properties Graph: OK");
    return 0;
}
