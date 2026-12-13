#include "leetcode.h"
#include "test_util.h"

int countSegments(char *s);

int main(void)
{
    char a[] = "Hello, my name is John";
    CHECK_EQ_INT(countSegments(a), 5);

    char b[] = "";
    CHECK_EQ_INT(countSegments(b), 0);

    char c[] = "   ";
    CHECK_EQ_INT(countSegments(c), 0);

    char d[] = "a b  c";
    CHECK_EQ_INT(countSegments(d), 3);

    char e[] = "love live! mu'sic forever";
    CHECK_EQ_INT(countSegments(e), 4);

    puts("434. Number of Segments in a String: OK");
    return 0;
}
