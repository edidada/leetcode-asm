#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minChangesBeautiful(char *s);

int main(void)
{
    char s1[] = "1001";
    CHECK_EQ_INT(minChangesBeautiful(s1), 2);

    char s2[] = "10";
    CHECK_EQ_INT(minChangesBeautiful(s2), 1);

    char s3[] = "0000";
    CHECK_EQ_INT(minChangesBeautiful(s3), 0);

    char s4[] = "1111";
    CHECK_EQ_INT(minChangesBeautiful(s4), 0);

    char s5[] = "1010";
    CHECK_EQ_INT(minChangesBeautiful(s5), 2);

    puts("2914. Minimum Number of Changes to Make Binary String Beautiful: OK");
    return 0;
}
