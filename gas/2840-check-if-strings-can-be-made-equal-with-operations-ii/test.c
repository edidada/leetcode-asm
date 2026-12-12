#include "test_util.h"

int checkStrings(char *s1, char *s2);

int main(void)
{
    CHECK_EQ_INT(checkStrings("abcdba", "cabdab"), 1);
    CHECK_EQ_INT(checkStrings("abe", "bea"), 0);
    CHECK_EQ_INT(checkStrings("a", "a"), 1);

    puts("2840. Check if Strings Can be Made Equal With Operations II: OK");
    return 0;
}
