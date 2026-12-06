#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *decodeMessage(char *key, char *message);

int main(void)
{
    char k1[] = "the quick brown fox jumps over the lazy dog";
    char m1[] = "vkbs bs t suepuv";
    CHECK_STR_EQ(decodeMessage(k1, m1), "this is a secret");

    char k2[] = "eljuxhpwnyrdgtqkviszcfmabo";
    char m2[] = "zwx hnfx lqantp mnoeius ycgk vcnhgtmkms";
    CHECK_STR_EQ(decodeMessage(k2, m2), "the five boxing wizards jump quickly");

    char k3[] = "abcdefghijklmnopqrstuvwxyz";
    char m3[] = "hello world";
    CHECK_STR_EQ(decodeMessage(k3, m3), "hello world");

    puts("2325. Decode the Message: OK");
    return 0;
}
