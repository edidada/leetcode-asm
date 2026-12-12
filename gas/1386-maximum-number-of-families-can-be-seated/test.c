#include "test_util.h"

int maxNumberOfFamilies(int n, int **reservedSeats, int reservedSeatsSize,
                        int *reservedSeatsColSize);
#define S2(a, b) (int[2]){a, b}

int main(void)
{
    int *s1[] = {S2(1, 2), S2(1, 3), S2(1, 8), S2(2, 6), S2(3, 1), S2(3, 10)};
    int c1[6] = {2, 2, 2, 2, 2, 2};
    CHECK_EQ_INT(maxNumberOfFamilies(3, s1, 6, c1), 4);

    int *s2[] = {S2(2, 1), S2(1, 8), S2(2, 6)};
    int c2[3] = {2, 2, 2};
    CHECK_EQ_INT(maxNumberOfFamilies(2, s2, 3, c2), 2);

    int *s3[] = {S2(4, 3), S2(1, 4), S2(4, 6), S2(1, 7)};
    int c3[4] = {2, 2, 2, 2};
    CHECK_EQ_INT(maxNumberOfFamilies(4, s3, 4, c3), 4);

    int *s4[] = {S2(1, 4), S2(1, 5)};
    int c4[2] = {2, 2};
    CHECK_EQ_INT(maxNumberOfFamilies(1, s4, 2, c4), 1);

    int *s5[] = {S2(1, 1), S2(1, 10)};
    int c5[2] = {2, 2};
    CHECK_EQ_INT(maxNumberOfFamilies(1, s5, 2, c5), 2);
    puts("1386. Maximum Number of Families That Can Be Seated: OK");
    return 0;
}
