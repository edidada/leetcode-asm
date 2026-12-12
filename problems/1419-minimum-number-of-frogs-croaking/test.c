#include "test_util.h"

int minNumberOfFrogs(char *croakOfFrogs);

int main(void)
{
    char a[] = "croakcroak";
    CHECK_EQ_INT(minNumberOfFrogs(a), 1);
    char b[] = "crcoakroak";
    CHECK_EQ_INT(minNumberOfFrogs(b), 2);
    char c[] = "croakcrook";
    CHECK_EQ_INT(minNumberOfFrogs(c), -1);
    char d[] = "croakcroa";
    CHECK_EQ_INT(minNumberOfFrogs(d), -1);
    char e[] = "c";
    CHECK_EQ_INT(minNumberOfFrogs(e), -1);
    char f[] = "croakcroakcroak";
    CHECK_EQ_INT(minNumberOfFrogs(f), 1);
    puts("1419. Minimum Number of Frogs Croaking: OK");
    return 0;
}
