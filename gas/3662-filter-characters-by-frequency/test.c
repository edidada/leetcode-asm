#include "test_util.h"

char *filterCharacters(char *s, int k);

int main(void)
{
    static char s1[32];
    static char s2[32];
    static char s3[32];

    strcpy(s1, "aadbbcccca");
    strcpy(s2, "xyz");
    strcpy(s3, "aaaa");

    CHECK_STR_EQ(filterCharacters(s1, 3), "dbb");
    CHECK_STR_EQ(filterCharacters(s2, 2), "xyz");
    CHECK_STR_EQ(filterCharacters(s3, 2), "");

    puts("3662. Filter Characters by Frequency: OK");
    return 0;
}
