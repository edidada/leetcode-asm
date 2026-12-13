#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_INT(nextGreaterElement3(12), 21);
    CHECK_EQ_INT(nextGreaterElement3(21), -1);
    CHECK_EQ_INT(nextGreaterElement3(1234), 1243);
    CHECK_EQ_INT(nextGreaterElement3(230241), 230412);
    CHECK_EQ_INT(nextGreaterElement3(1), -1);
    CHECK_EQ_INT(nextGreaterElement3(11), -1);
    CHECK_EQ_INT(nextGreaterElement3(120), 201);
    CHECK_EQ_INT(nextGreaterElement3(2147483647), -1);
    CHECK_EQ_INT(nextGreaterElement3(1999999999), -1);

    puts("556. Next Greater Element III: OK");
    return 0;
}
