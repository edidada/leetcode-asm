#include "test_util.h"

char *largestEvenNumber(char *s);

int main(void)
{
    static char a[16];
    static char b[16];
    static char c[16];
    static char d[16];

    strcpy(a, "1112");
    strcpy(b, "221");
    strcpy(c, "1");
    strcpy(d, "1212");

    CHECK_STR_EQ(largestEvenNumber(a), "1112");
    CHECK_STR_EQ(largestEvenNumber(b), "22");
    CHECK_STR_EQ(largestEvenNumber(c), "");
    CHECK_STR_EQ(largestEvenNumber(d), "1212");

    puts("3798. Largest Even Number: OK");
    return 0;
}
