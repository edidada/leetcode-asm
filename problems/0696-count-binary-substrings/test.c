#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char a[] = "00110011";
    CHECK_EQ_INT(countBinarySubstrings(a), 6);

    char b[] = "10101";
    CHECK_EQ_INT(countBinarySubstrings(b), 4);

    char c[] = "0";
    CHECK_EQ_INT(countBinarySubstrings(c), 0);

    char d[] = "";
    CHECK_EQ_INT(countBinarySubstrings(d), 0);

    char e[] = "000111000";
    CHECK_EQ_INT(countBinarySubstrings(e), 6);

    puts("696. Count Binary Substrings: OK");
    return 0;
}
