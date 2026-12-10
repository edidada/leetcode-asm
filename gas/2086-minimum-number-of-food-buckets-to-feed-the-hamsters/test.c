#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumBuckets(char *hamsters);

int main(void)
{
    char a1[] = "H..H";
    CHECK_EQ_INT(minimumBuckets(a1), 2);

    char a2[] = "H.H";
    CHECK_EQ_INT(minimumBuckets(a2), 1);

    char a3[] = "HH";
    CHECK_EQ_INT(minimumBuckets(a3), -1);

    char a4[] = "H";
    CHECK_EQ_INT(minimumBuckets(a4), -1);

    char a5[] = ".H.";
    CHECK_EQ_INT(minimumBuckets(a5), 1);

    char a6[] = "H.H.H";
    CHECK_EQ_INT(minimumBuckets(a6), 2);

    char a7[] = "..H..";
    CHECK_EQ_INT(minimumBuckets(a7), 1);

    puts("2086. Minimum Number of Food Buckets to Feed the Hamsters: OK");
    return 0;
}
