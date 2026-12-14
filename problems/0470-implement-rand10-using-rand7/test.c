#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

static unsigned int seed = 12345u;
int rand7(void)
{
    seed = seed * 1103515245u + 12345u;
    return (int)((seed >> 16) % 7u) + 1;
}

int main(void)
{
    int cnt[11] = {0};
    for (int i = 0; i < 1000; i++) {
        int v = rand10();
        CHECK(v >= 1 && v <= 10);
        cnt[v]++;
    }
    for (int i = 1; i <= 10; i++) CHECK(cnt[i] > 0);
    puts("470. Implement Rand10() Using Rand7(): OK");
    return 0;
}
