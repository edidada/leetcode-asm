#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int addRungs(int *rungs, int rungsSize, int dist);

int main(void)
{
    int a1[] = {1, 3, 5, 10};
    CHECK_EQ_INT(addRungs(a1, 4, 2), 2);

    int a2[] = {3, 6, 8, 10};
    CHECK_EQ_INT(addRungs(a2, 4, 3), 0);

    int a3[] = {3, 4, 6, 7};
    CHECK_EQ_INT(addRungs(a3, 4, 2), 1);

    int a4[] = {3};
    CHECK_EQ_INT(addRungs(a4, 1, 1), 2);

    int a5[] = {1};
    CHECK_EQ_INT(addRungs(a5, 1, 1), 0);

    int a6[] = {7};
    CHECK_EQ_INT(addRungs(a6, 1, 3), 2);

    puts("1936. Add Minimum Number of Rungs: OK");
    return 0;
}
