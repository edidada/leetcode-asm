#include "test_util.h"

int minFlipsMonoIncr(char *s);

int main(void)
{
    CHECK_EQ_INT(minFlipsMonoIncr("00110"), 1);
    CHECK_EQ_INT(minFlipsMonoIncr("010110"), 2);
    CHECK_EQ_INT(minFlipsMonoIncr("00011000"), 2);
    CHECK_EQ_INT(minFlipsMonoIncr("0"), 0);
    puts("926. Flip String to Monotone Increasing: OK");
    return 0;
}