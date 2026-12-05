#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countSeniors(char **details, int detailsSize);

int main(void)
{
    char *d1[] = {
        "7868190130M7522",
        "5303914400F9211",
        "9273338290F4010",
    };
    CHECK_EQ_INT(countSeniors(d1, 3), 2);

    char *d2[] = {
        "1313579440F2036",
        "2921520880F0674",
        "5000000000M7512",
    };
    CHECK_EQ_INT(countSeniors(d2, 3), 2);

    char *d3[] = {"0000000000M6000", "1111111111F6111"};
    CHECK_EQ_INT(countSeniors(d3, 2), 1);

    char *d4[] = {"0000000000M6000", "1111111111F6000"};
    CHECK_EQ_INT(countSeniors(d4, 2), 0);

    char *d5[] = {"0000000000M9912"};
    CHECK_EQ_INT(countSeniors(d5, 1), 1);

    puts("2678. Number of Senior Citizens: OK");
    return 0;
}
