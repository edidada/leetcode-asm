#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_INT(findKthNumber(1, 1), 1);
    CHECK_EQ_INT(findKthNumber(13, 2), 10);
    CHECK_EQ_INT(findKthNumber(13, 13), 9);
    CHECK_EQ_INT(findKthNumber(100, 10), 17);
    CHECK_EQ_INT(findKthNumber(1000, 1000), 999);
    CHECK_EQ_INT(findKthNumber(2, 2), 2);

    puts("440. K-th Smallest in Lexicographical Order: OK");
    return 0;
}