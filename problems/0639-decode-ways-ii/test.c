#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_INT(numDecodings((char *)"*"), 9);
    CHECK_EQ_INT(numDecodings((char *)"1*"), 18);
    CHECK_EQ_INT(numDecodings((char *)"2*"), 15);
    CHECK_EQ_INT(numDecodings((char *)"**"), 96);
    CHECK_EQ_INT(numDecodings((char *)"*1"), 11);
    CHECK_EQ_INT(numDecodings((char *)"12"), 2);
    CHECK_EQ_INT(numDecodings((char *)"10"), 1);
    CHECK_EQ_INT(numDecodings((char *)"100"), 0);
    CHECK_EQ_INT(numDecodings((char *)"123"), 3);
    CHECK_EQ_INT(numDecodings((char *)"0"), 0);
    CHECK_EQ_INT(numDecodings((char *)"1*2"), 20);
    puts("639. Decode Ways II: OK");
    return 0;
}
