#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_INT(magicalString(1), 1);
    CHECK_EQ_INT(magicalString(4), 2);
    CHECK_EQ_INT(magicalString(6), 3);
    CHECK_EQ_INT(magicalString(10), 5);
    CHECK_EQ_INT(magicalString(20), 10);

    puts("481. Magical String: OK");
    return 0;
}