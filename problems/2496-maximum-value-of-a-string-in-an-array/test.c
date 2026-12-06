#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximumValue(char **strs, int strsSize);

int main(void)
{
    char *a1[] = {"alic3", "bob", "3", "4", "00000"};
    CHECK_EQ_INT(maximumValue(a1, 5), 5);

    char *a2[] = {"1", "01", "001", "0001"};
    CHECK_EQ_INT(maximumValue(a2, 4), 1);

    char *a3[] = {"aaa", "1", "bbb", "2"};
    CHECK_EQ_INT(maximumValue(a3, 4), 3);

    char *a4[] = {"abc123", "abc", "123"};
    CHECK_EQ_INT(maximumValue(a4, 3), 123);

    char *a5[] = {"0"};
    CHECK_EQ_INT(maximumValue(a5, 1), 0);

    char *a6[] = {"10", "0001"};
    CHECK_EQ_INT(maximumValue(a6, 2), 10);

    puts("2496. Maximum Value of a String in an Array: OK");
    return 0;
}
