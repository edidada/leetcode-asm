#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumOperationsToMakeKPeriodic(char *word, int k);

int main(void)
{
    char a1[] = "leetcodeleet";
    CHECK_EQ_INT(minimumOperationsToMakeKPeriodic(a1, 4), 1);

    char a2[] = "leetcoleet";
    CHECK_EQ_INT(minimumOperationsToMakeKPeriodic(a2, 2), 3);

    char a3[] = "abcabdabc";
    CHECK_EQ_INT(minimumOperationsToMakeKPeriodic(a3, 3), 1);

    char a4[] = "abcdabcdabcd";
    CHECK_EQ_INT(minimumOperationsToMakeKPeriodic(a4, 4), 0);

    char a5[] = "a";
    CHECK_EQ_INT(minimumOperationsToMakeKPeriodic(a5, 1), 0);

    puts("3137. Minimum Number of Operations to Make Word K-Periodic: OK");
    return 0;
}
