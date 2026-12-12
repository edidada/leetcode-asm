#include <stdbool.h>
#include "test_util.h"

bool canTransform(char *start, char *result);

int main(void)
{
    char s1[10] = "RXXLRXRXL";
    char t1[10] = "XRLXXRRLX";
    CHECK_EQ_INT(canTransform(s1, t1) ? 1 : 0, 1);

    char s2[2] = "X";
    char t2[2] = "L";
    CHECK_EQ_INT(canTransform(s2, t2) ? 1 : 0, 0);

    char s3[2] = "L";
    char t3[2] = "X";
    CHECK_EQ_INT(canTransform(s3, t3) ? 1 : 0, 0);

    char s4[4] = "XLL";
    char t4[4] = "LLX";
    CHECK_EQ_INT(canTransform(s4, t4) ? 1 : 0, 1);

    char s5[4] = "RXL";
    char t5[4] = "XLR";
    CHECK_EQ_INT(canTransform(s5, t5) ? 1 : 0, 0);

    puts("777. Swap Adjacent in LR String: OK");
    return 0;
}