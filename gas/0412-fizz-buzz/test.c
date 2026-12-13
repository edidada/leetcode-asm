#include "leetcode.h"
#include "test_util.h"

char **fizzBuzz(int n, int *returnSize);

int main(void)
{
    int n = 0;
    char **r = fizzBuzz(15, &n);
    CHECK_EQ_INT(n, 15);
    CHECK_STR_EQ(r[0], "1");
    CHECK_STR_EQ(r[2], "Fizz");
    CHECK_STR_EQ(r[4], "Buzz");
    CHECK_STR_EQ(r[14], "FizzBuzz");
    CHECK_STR_EQ(r[10], "11");
    CHECK_STR_EQ(r[11], "Fizz");

    int n2 = 0;
    char **r2 = fizzBuzz(3, &n2);
    CHECK_EQ_INT(n2, 3);
    CHECK_STR_EQ(r2[0], "1");
    CHECK_STR_EQ(r2[2], "Fizz");

    puts("412. Fizz Buzz: OK");
    return 0;
}
