#include "test_util.h"

int minimumDistance(char *word);

int main(void)
{
    char a[] = "CAKE";
    CHECK_EQ_INT(minimumDistance(a), 3);
    char b[] = "HAPPY";
    CHECK_EQ_INT(minimumDistance(b), 6);
    char c[] = "NEWS";
    CHECK_EQ_INT(minimumDistance(c), 5);
    char d[] = "A";
    CHECK_EQ_INT(minimumDistance(d), 0);
    char e[] = "AB";
    CHECK_EQ_INT(minimumDistance(e), 0);
    puts("1320. Minimum Distance to Type a Word Using Two Fingers: OK");
    return 0;
}