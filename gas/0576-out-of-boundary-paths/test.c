#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_INT(findPaths(2, 2, 2, 0, 0), 6);
    CHECK_EQ_INT(findPaths(1, 3, 3, 0, 1), 12);
    CHECK_EQ_INT(findPaths(1, 1, 1, 0, 0), 4);
    CHECK_EQ_INT(findPaths(2, 2, 0, 0, 0), 0);
    CHECK_EQ_INT(findPaths(1, 2, 1, 0, 0), 3);

    puts("576. Out of Boundary Paths: OK");
    return 0;
}
