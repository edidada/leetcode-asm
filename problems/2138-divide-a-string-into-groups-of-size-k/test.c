#include <stdbool.h>
#include "test_util.h"

char **divideString(char *s, int k, char fill, int *returnSize);

int main(void)
{
    int rs = 0;
    char **r = divideString("abcdefghi", 3, 'x', &rs);
    CHECK_EQ_INT(rs, 3);
    CHECK_STR_EQ(r[0], "abc");
    CHECK_STR_EQ(r[1], "def");
    CHECK_STR_EQ(r[2], "ghi");

    int rs2 = 0;
    char **r2 = divideString("abcdefghij", 3, 'x', &rs2);
    CHECK_EQ_INT(rs2, 4);
    CHECK_STR_EQ(r2[3], "jxx");

    int rs3 = 0;
    char **r3 = divideString("a", 4, 'z', &rs3);
    CHECK_EQ_INT(rs3, 1);
    CHECK_STR_EQ(r3[0], "azzz");

    int rs4 = 0;
    char **r4 = divideString("", 2, 'y', &rs4);
    CHECK_EQ_INT(rs4, 0);
    (void)r4;

    puts("2138. Divide a String Into Groups of Size k: OK");
    return 0;
}