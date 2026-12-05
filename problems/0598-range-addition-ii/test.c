#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int o1[] = {2, 2};
    int o2[] = {3, 3};
    int *ops1[] = {o1, o2};
    int c1[] = {2, 2};
    CHECK_EQ_INT(maxCount(3, 3, ops1, 2, c1), 4);

    int o3[] = {2, 2};
    int o4[] = {3, 3};
    int o5[] = {1, 1};
    int *ops2[] = {o3, o4, o5};
    int c2[] = {2, 2, 2};
    CHECK_EQ_INT(maxCount(3, 3, ops2, 3, c2), 1);

    int *ops3[] = {NULL};
    int c3[] = {0};
    CHECK_EQ_INT(maxCount(3, 3, ops3, 0, c3), 9);

    int o6[] = {1, 5};
    int *ops4[] = {o6};
    int c4[] = {2};
    CHECK_EQ_INT(maxCount(4, 6, ops4, 1, c4), 5);

    puts("598. Range Addition II: OK");
    return 0;
}
