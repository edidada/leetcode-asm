#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {5, 4, 0, 3, 1, 2};
    CHECK_EQ_INT(arrayNesting(a1, 6), 4);

    int a2[] = {0, 1, 2};
    CHECK_EQ_INT(arrayNesting(a2, 3), 1);

    int a3[] = {0, 2, 1};
    CHECK_EQ_INT(arrayNesting(a3, 3), 2);

    int a4[] = {1, 0, 3, 2, 5, 4};
    CHECK_EQ_INT(arrayNesting(a4, 6), 2);

    puts("565. Array Nesting: OK");
    return 0;
}