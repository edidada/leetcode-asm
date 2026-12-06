#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool winnerOfGame(char *colors);

int main(void)
{
    char s1[] = "AAABABB";
    CHECK(winnerOfGame(s1) == true);

    char s2[] = "AA";
    CHECK(winnerOfGame(s2) == false);

    char s3[] = "ABBBBBBBAAA";
    CHECK(winnerOfGame(s3) == false);

    char s4[] = "AAAAAAAAAB";
    CHECK(winnerOfGame(s4) == true);

    char s5[] = "AAAABBBB";
    CHECK(winnerOfGame(s5) == false);

    char s6[] = "A";
    CHECK(winnerOfGame(s6) == false);

    puts("2038. Remove Colored Pieces if Both Neighbors are the Same Color: OK");
    return 0;
}
