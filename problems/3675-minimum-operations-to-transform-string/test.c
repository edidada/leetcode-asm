#include <stdbool.h>
#include "test_util.h"

int minOperations(char *s);

int main(void)
{
    char a[] = "yz";
    CHECK_EQ_INT(minOperations(a), 2);
    char b[] = "a";
    CHECK_EQ_INT(minOperations(b), 0);
    char c[] = "b";
    CHECK_EQ_INT(minOperations(c), 25);
    char d[] = "z";
    CHECK_EQ_INT(minOperations(d), 1);
    char e[] = "aaa";
    CHECK_EQ_INT(minOperations(e), 0);
    char f[] = "ba";
    CHECK_EQ_INT(minOperations(f), 25);

    puts("3675. Minimum Operations to Transform String: OK");
    return 0;
}
