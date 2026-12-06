#include "test_util.h"

char *majorityFrequencyGroup(char *s);

static int sorted_chars(char *s, char *out)
{
    int cnt[26] = {0};
    int i, n = 0;
    for (i = 0; s[i]; i++) {
        cnt[s[i] - 'a']++;
    }
    for (i = 0; i < 26; i++) {
        if (cnt[i]) {
            out[n++] = (char)('a' + i);
        }
    }
    out[n] = 0;
    return n;
}

int main(void)
{
    char buf[32];
    char r[32];
    char w[32];

    sorted_chars(majorityFrequencyGroup((char *)"aaabbbccdddde"), r);
    sorted_chars((char *)"ab", w);
    CHECK_STR_EQ(r, w);

    sorted_chars(majorityFrequencyGroup((char *)"abcd"), r);
    sorted_chars((char *)"abcd", w);
    CHECK_STR_EQ(r, w);

    sorted_chars(majorityFrequencyGroup((char *)"pfpfgi"), r);
    sorted_chars((char *)"fp", w);
    CHECK_STR_EQ(r, w);

    sorted_chars(majorityFrequencyGroup((char *)"zzzzabcd"), r);
    sorted_chars((char *)"abcd", w);
    CHECK_STR_EQ(r, w);

    (void)buf;
    puts("3692. Majority Frequency Characters: OK");
    return 0;
}
