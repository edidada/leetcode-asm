#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *findDifferentBinaryString(char **nums, int numsSize);

int main(void)
{
    char *a1[] = {"01", "10"};
    CHECK_STR_EQ(findDifferentBinaryString(a1, 2), "11");

    char *a2[] = {"00", "01"};
    CHECK_STR_EQ(findDifferentBinaryString(a2, 2), "10");

    char *a3[] = {"111", "011", "001"};
    CHECK_STR_EQ(findDifferentBinaryString(a3, 3), "000");

    char *a4[] = {"0"};
    CHECK_STR_EQ(findDifferentBinaryString(a4, 1), "1");

    puts("1980. Find Unique Binary String: OK");
    return 0;
}
