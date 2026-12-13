#include "leetcode.h"
#include "test_util.h"

int findContentChildren(int *g, int gSize, int *s, int sSize);

int main(void)
{
    int g1[] = {1, 2, 3};
    int s1[] = {1, 1};
    CHECK_EQ_INT(findContentChildren(g1, 3, s1, 2), 1);

    int g2[] = {1, 2};
    int s2[] = {1, 2, 3};
    CHECK_EQ_INT(findContentChildren(g2, 2, s2, 3), 2);

    int g3[] = {10, 9, 8, 7};
    int s3[] = {5, 6, 7, 8};
    CHECK_EQ_INT(findContentChildren(g3, 4, s3, 4), 2);

    int s4[] = {1};
    CHECK_EQ_INT(findContentChildren(NULL, 0, s4, 1), 0);

    puts("455. Assign Cookies: OK");
    return 0;
}
