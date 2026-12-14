#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a[] = {10, 13, 12, 14, 15};
    CHECK_EQ_INT(oddEvenJumps(a, 5), 2);
    int b[] = {2, 3, 1, 1, 4};
    CHECK_EQ_INT(oddEvenJumps(b, 5), 3);
    int c[] = {5, 1, 3, 2, 4};
    CHECK_EQ_INT(oddEvenJumps(c, 5), 3);
    int d[] = {1};
    CHECK_EQ_INT(oddEvenJumps(d, 1), 1);
    int e[] = {1, 2};
    CHECK_EQ_INT(oddEvenJumps(e, 2), 2);
    puts("975. Odd Even Jump: OK");
    return 0;
}
