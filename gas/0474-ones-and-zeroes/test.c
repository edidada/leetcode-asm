#include "test_util.h"

int findMaxForm(char **strs, int strsSize, int m, int n);

int main(void)
{
    {
        char *s[] = {"10", "0001", "111001", "1", "0"};
        CHECK_EQ_INT(findMaxForm(s, 5, 5, 3), 4);
    }
    {
        char *s[] = {"10", "0", "1"};
        CHECK_EQ_INT(findMaxForm(s, 3, 1, 1), 2);
    }
    {
        char *s[] = {"10", "0001", "111001", "1", "0"};
        CHECK_EQ_INT(findMaxForm(s, 5, 3, 3), 3);
    }

    puts("474. Ones and Zeroes: OK");
    return 0;
}