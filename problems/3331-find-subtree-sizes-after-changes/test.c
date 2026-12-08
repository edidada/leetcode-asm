#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *findSubtreeSizes(int *parent, int parentSize, char *s, int *returnSize);

static void check_case(int *parent, int n, char *s, const int *expected)
{
    int return_size = -1;
    int *result = findSubtreeSizes(parent, n, s, &return_size);
    CHECK_EQ_INT(return_size, n);
    CHECK_INT_ARRAY(result, expected, n);
}

int main(void)
{
    int p1[] = {-1, 0, 1};
    int e1[] = {3, 2, 1};
    check_case(p1, 3, "aab", e1);

    int p2[] = {-1, 0, 1, 2};
    int e2[] = {4, 2, 1, 1};
    check_case(p2, 4, "abab", e2);

    int p3[] = {-1, 0, 0, 1, 1, 3};
    int e3[] = {6, 4, 1, 2, 1, 1};
    check_case(p3, 6, "abacbd", e3);

    int p4[] = {-1, 0, 0, 0};
    int e4[] = {4, 1, 1, 1};
    check_case(p4, 4, "aaaa", e4);

    int p5[] = {-1};
    int e5[] = {1};
    check_case(p5, 1, "a", e5);

    puts("3331. Find Subtree Sizes After Changes: OK");
    return 0;
}
