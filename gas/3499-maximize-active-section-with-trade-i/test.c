#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxActiveSectionsAfterTrade(char *s);

int main(void)
{
    CHECK_EQ_INT(maxActiveSectionsAfterTrade("01"), 1);
    CHECK_EQ_INT(maxActiveSectionsAfterTrade("0100"), 4);
    CHECK_EQ_INT(maxActiveSectionsAfterTrade("1000100"), 7);
    CHECK_EQ_INT(maxActiveSectionsAfterTrade("01010"), 4);
    CHECK_EQ_INT(maxActiveSectionsAfterTrade("111"), 3);
    CHECK_EQ_INT(maxActiveSectionsAfterTrade("0"), 0);
    CHECK_EQ_INT(maxActiveSectionsAfterTrade("000"), 0);
    CHECK_EQ_INT(maxActiveSectionsAfterTrade("101"), 2);

    puts("3499. Maximize Active Section with Trade I: OK");
    return 0;
}
