#include "test_util.h"

int maxDiff(int num);

int main(void)
{
    CHECK_EQ_INT(maxDiff(555), 888);
    CHECK_EQ_INT(maxDiff(9), 8);
    CHECK_EQ_INT(maxDiff(123456), 820000);
    CHECK_EQ_INT(maxDiff(10000), 80000);
    CHECK_EQ_INT(maxDiff(9288), 8700);
    puts("1432. Max Difference You Can Get From Changing an Integer: OK");
    return 0;
}
