#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int *assignElements(int *groups, int groupsSize, int *elements,
                    int elementsSize, int *returnSize);

static void check(int *groups, int gn, int *elements, int en,
                  const int *expect)
{
    int size = 0;
    int *r = assignElements(groups, gn, elements, en, &size);
    CHECK_EQ_INT(size, gn);
    CHECK_INT_ARRAY(r, expect, gn);
}

int main(void)
{
    int g1[] = {8, 4, 3, 2, 1};
    int e1[] = {2, 3, 4, 5};
    int x1[] = {0, 0, 1, 0, -1};
    check(g1, 5, e1, 4, x1);

    int g2[] = {2, 4, 6};
    int e2[] = {2};
    int x2[] = {0, 0, 0};
    check(g2, 3, e2, 1, x2);

    int g3[] = {5, 7};
    int e3[] = {2, 3, 4};
    int x3[] = {-1, -1};
    check(g3, 2, e3, 3, x3);

    int g4[] = {36};
    int e4[] = {1, 2, 3};
    int x4[] = {0};
    check(g4, 1, e4, 3, x4);

    int g5[] = {10, 4};
    int e5[] = {4, 2, 5};
    int x5[] = {1, 0};
    check(g5, 2, e5, 3, x5);

    puts("3447. Assign Elements to Groups with Constraints: OK");
    return 0;
}
