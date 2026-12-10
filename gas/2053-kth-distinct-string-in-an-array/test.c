#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *kthDistinct(char **arr, int arrSize, int k);

int main(void)
{
    char *a1[] = {"d", "b", "c", "b", "c", "a"};
    CHECK_STR_EQ(kthDistinct(a1, 6, 2), "a");

    char *a2[] = {"aaa", "aa", "a"};
    CHECK_STR_EQ(kthDistinct(a2, 3, 1), "aaa");

    char *a3[] = {"a", "b", "a"};
    CHECK_STR_EQ(kthDistinct(a3, 3, 3), "");

    char *a4[] = {"x", "y", "z"};
    CHECK_STR_EQ(kthDistinct(a4, 3, 3), "z");

    puts("2053. Kth Distinct String in an Array: OK");
    return 0;
}
