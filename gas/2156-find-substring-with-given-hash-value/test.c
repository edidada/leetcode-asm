#include "test_util.h"

char *subStrHash(char *s, int power, int modulo, int k, int hashValue);

int main(void)
{
    CHECK_STR_EQ(subStrHash("leetcode", 7, 20, 2, 0), "ee");
    CHECK_STR_EQ(subStrHash("fbxzaad", 31, 100, 3, 32), "fbx");
    CHECK_STR_EQ(subStrHash("xmmhdakfursinye", 96, 45, 15, 21), "xmmhdakfursinye");
    puts("2156. Find Substring With Given Hash Value: OK");
    return 0;
}
