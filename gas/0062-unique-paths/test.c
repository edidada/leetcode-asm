#include "test_util.h"

int uniquePaths(int m, int n);

int main(void)
{
    CHECK_EQ_INT(uniquePaths(3, 7), 28);
    CHECK_EQ_INT(uniquePaths(3, 2), 3);
    CHECK_EQ_INT(uniquePaths(1, 1), 1);
    CHECK_EQ_INT(uniquePaths(7, 3), 28);

    puts("62. Unique Paths: OK");
    return 0;
}
