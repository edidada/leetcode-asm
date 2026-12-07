#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int longestCommonPrefix(int *arr1, int arr1Size, int *arr2, int arr2Size);

int main(void)
{
    int a1[] = {1, 10, 100};
    int b1[] = {1000};
    CHECK_EQ_INT(longestCommonPrefix(a1, 3, b1, 1), 3);

    int a2[] = {1, 2, 3};
    int b2[] = {4, 4, 4};
    CHECK_EQ_INT(longestCommonPrefix(a2, 3, b2, 3), 0);

    int a3[] = {1, 2, 3, 4, 5};
    int b3[] = {12, 13, 14};
    CHECK_EQ_INT(longestCommonPrefix(a3, 5, b3, 3), 1);

    int a4[] = {100, 200};
    int b4[] = {1000, 2000};
    CHECK_EQ_INT(longestCommonPrefix(a4, 2, b4, 2), 3);

    int a5[] = {12345};
    int b5[] = {123};
    CHECK_EQ_INT(longestCommonPrefix(a5, 1, b5, 1), 3);

    int a6[] = {9};
    int b6[] = {99};
    CHECK_EQ_INT(longestCommonPrefix(a6, 1, b6, 1), 1);

    puts("3043. Find the Length of the Longest Common Prefix: OK");
    return 0;
}
