#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool checkDistances(char *s, int *distance, int distanceSize);

int main(void)
{
    int d1[26] = {1, 3, 0, 5};
    CHECK(checkDistances("abaccb", d1, 26) == true);

    int d2[26] = {1, 1};
    CHECK(checkDistances("abab", d2, 26) == true);

    int d3[26] = {1};
    CHECK(checkDistances("aa", d3, 26) == false);

    int d4[26] = {0};
    CHECK(checkDistances("abc", d4, 26) == true);

    int d5[26] = {0};
    CHECK(checkDistances("zz", d5, 26) == true);

    int d6[26] = {0};
    CHECK(checkDistances("aabb", d6, 26) == true);

    int d7[26] = {1};
    CHECK(checkDistances("aba", d7, 26) == true);

    int d8[26] = {0};
    CHECK(checkDistances("abba", d8, 26) == false);

    puts("2399. Check Distances Between Same Letters: OK");
    return 0;
}
