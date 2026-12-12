#include "test_util.h"

int minimumWhiteTiles(char *floor, int numCarpets, int carpetLen);

int main(void)
{
    CHECK_EQ_INT(minimumWhiteTiles("10110101", 2, 2), 2);
    CHECK_EQ_INT(minimumWhiteTiles("11111", 2, 3), 0);
    CHECK_EQ_INT(minimumWhiteTiles("0", 0, 1), 0);
    CHECK_EQ_INT(minimumWhiteTiles("1010", 1, 1), 1);
    puts("2209. Minimum White Tiles After Covering With Carpets: OK");
    return 0;
}
