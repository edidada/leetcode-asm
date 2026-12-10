#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char a[] = "Hello, my name is John";
    CHECK_EQ_INT(countSegments(a), 5);

    char b[] = "Hello";
    CHECK_EQ_INT(countSegments(b), 1);

    char c[] = "    ";
    CHECK_EQ_INT(countSegments(c), 0);

    char d[] = "";
    CHECK_EQ_INT(countSegments(d), 0);

    char e[] = "a, b, c";
    CHECK_EQ_INT(countSegments(e), 3);

    char f[] = "  leading and trailing  ";
    CHECK_EQ_INT(countSegments(f), 3);

    puts("434. Number of Segments in a String: OK");
    return 0;
}
