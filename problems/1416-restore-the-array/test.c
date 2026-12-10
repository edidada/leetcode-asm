#include "test_util.h"

int numberOfArrays(char *s, int k);

int main(void)
{
    char a[] = "1000";
    CHECK_EQ_INT(numberOfArrays(a, 10000), 1);
    CHECK_EQ_INT(numberOfArrays(a, 10), 0);

    char b[] = "1317";
    CHECK_EQ_INT(numberOfArrays(b, 2000), 8);

    char c[] = "2020";
    CHECK_EQ_INT(numberOfArrays(c, 30), 1);

    char d[] = "1234567890";
    CHECK_EQ_INT(numberOfArrays(d, 90), 34);

    char e[] = "327";
    CHECK_EQ_INT(numberOfArrays(e, 26), 1);
    puts("1416. Restore The Array: OK");
    return 0;
}
