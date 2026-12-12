#include "test_util.h"

int numTilePossibilities(char *tiles);

int main(void)
{
    char a[] = "AAB";
    CHECK_EQ_INT(numTilePossibilities(a), 8);
    char b[] = "AAABBC";
    CHECK_EQ_INT(numTilePossibilities(b), 188);
    char c[] = "V";
    CHECK_EQ_INT(numTilePossibilities(c), 1);
    puts("1079. Letter Tile Possibilities: OK");
    return 0;
}