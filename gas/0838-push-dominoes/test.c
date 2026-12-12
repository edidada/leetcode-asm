#include "test_util.h"

char *pushDominoes(char *dominoes);

int main(void)
{
    char a[] = ".L.R...LR..L..";
    CHECK_STR_EQ(pushDominoes(a), "LL.RR.LLRRLL..");
    char b[] = "RR.L";
    CHECK_STR_EQ(pushDominoes(b), "RR.L");
    char c[] = ".L.R.";
    CHECK_STR_EQ(pushDominoes(c), "LL.RR");
    char d[] = "R...L";
    CHECK_STR_EQ(pushDominoes(d), "RR.LL");
    puts("838. Push Dominoes: OK");
    return 0;
}