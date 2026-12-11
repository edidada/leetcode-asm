#include "test_util.h"

int longestString(int x, int y, int z);

int main(void)
{
    CHECK_EQ_INT(longestString(2, 5, 1), 12);
    CHECK_EQ_INT(longestString(3, 2, 2), 14);
    CHECK_EQ_INT(longestString(4, 4, 1), 18);
    CHECK_EQ_INT(longestString(1, 1, 0), 4);

    puts("2745. Construct the Longest New String: OK");
    return 0;
}
