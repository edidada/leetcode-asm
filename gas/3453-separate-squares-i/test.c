#include "test_util.h"

double separateSquares(int **squares, int squaresSize, int *squaresColSize);

int main(void)
{
    int cs1[] = {3};
    int *s1[] = {(int[]){0, 0, 1}, (int[]){2, 2, 1}};
    CHECK(separateSquares(s1, 2, cs1) > 0.999 && separateSquares(s1, 2, cs1) < 1.001);

    int *s2[] = {(int[]){0, 0, 2}, (int[]){1, 1, 1}};
    CHECK(separateSquares(s2, 2, cs1) > 1.1665 && separateSquares(s2, 2, cs1) < 1.1668);

    int *s3[] = {(int[]){0, 0, 4}, (int[]){0, 0, 4}};
    CHECK(separateSquares(s3, 2, cs1) > 1.999 && separateSquares(s3, 2, cs1) < 2.001);

    puts("3453. Separate Squares I: OK");
    return 0;
}
