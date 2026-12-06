#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countNumberOfTexts(char *pressedKeys);

int main(void)
{
    char s1[] = "22233";
    CHECK_EQ_INT(countNumberOfTexts(s1), 8);

    char s2[] = "222222222222222222222222222222222222";
    CHECK_EQ_INT(countNumberOfTexts(s2), 82876089);

    char s3[] = "7";
    CHECK_EQ_INT(countNumberOfTexts(s3), 1);

    char s4[] = "777";
    CHECK_EQ_INT(countNumberOfTexts(s4), 4);

    char s5[] = "2222";
    CHECK_EQ_INT(countNumberOfTexts(s5), 7);

    char s6[] = "99999";
    CHECK_EQ_INT(countNumberOfTexts(s6), 15);

    puts("2266. Count Number of Texts: OK");
    return 0;
}
