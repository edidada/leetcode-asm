#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *addSpaces(char *s, int *spaces, int spacesSize);

int main(void)
{
    char a1[] = "EnjoyYourCoffee";
    int s1[] = {5, 9};
    CHECK_STR_EQ(addSpaces(a1, s1, 2), "Enjoy Your Coffee");

    char a2[] = "LeetcodeHelpsMeLearn";
    int s2[] = {8, 13, 15};
    CHECK_STR_EQ(addSpaces(a2, s2, 3), "Leetcode Helps Me Learn");

    char a3[] = "spacing";
    int s3[] = {0, 1, 2, 3, 4, 5, 6};
    CHECK_STR_EQ(addSpaces(a3, s3, 7), " s p a c i n g");

    char a4[] = "abc";
    CHECK_STR_EQ(addSpaces(a4, NULL, 0), "abc");

    char a5[] = "ab";
    int s5[] = {1};
    CHECK_STR_EQ(addSpaces(a5, s5, 1), "a b");

    puts("2109. Adding Spaces to a String: OK");
    return 0;
}
