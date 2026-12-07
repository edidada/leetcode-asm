#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumPushes(char *word);

int main(void)
{
    char w1[] = "abcde";
    CHECK_EQ_INT(minimumPushes(w1), 5);

    char w2[] = "aabbccddeeffgghhiijj";
    CHECK_EQ_INT(minimumPushes(w2), 24);

    char w3[] = "aaaaa";
    CHECK_EQ_INT(minimumPushes(w3), 5);

    char w4[] = "zzzzzzzzzzzzzzzzzzzz";
    CHECK_EQ_INT(minimumPushes(w4), 20);

    puts("3016. Minimum Number of Pushes to Type Word II: OK");
    return 0;
}
