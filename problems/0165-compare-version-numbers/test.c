#include "leetcode.h"
#include "test_util.h"

int compareVersion(char *version1, char *version2);

int main(void)
{
    char a[] = "1.01", b[] = "1.001";
    CHECK_EQ_INT(compareVersion(a, b), 0);

    char c[] = "1.0", d[] = "1.0.0";
    CHECK_EQ_INT(compareVersion(c, d), 0);

    char e[] = "0.1", f[] = "1.1";
    CHECK_EQ_INT(compareVersion(e, f), -1);

    char g[] = "1.0.1", h[] = "1";
    CHECK_EQ_INT(compareVersion(g, h), 1);

    char i[] = "1.2", j[] = "1.10";
    CHECK_EQ_INT(compareVersion(i, j), -1);

    char k[] = "7.5.2.4", l[] = "7.5.3";
    CHECK_EQ_INT(compareVersion(k, l), -1);

    puts("165. Compare Version Numbers: OK");
    return 0;
}