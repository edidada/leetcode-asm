#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool canChoose(int **groups, int groupsSize, int *groupsColSize,
               int *nums, int numsSize);

int main(void)
{
    int g10[] = {1, -1, -1};
    int g11[] = {-1, -1, 1};
    int *groups1[] = {g10, g11};
    int cols1[] = {3, 3};
    int nums1[] = {1, -1, -1, -1, -1, 1};
    CHECK(canChoose(groups1, 2, cols1, nums1, 6));

    int g20[] = {1, 2, 3};
    int g21[] = {3, 4};
    int *groups2[] = {g20, g21};
    int cols2[] = {3, 2};
    int nums2[] = {7, 7, 1, 2, 3, 4, 7, 7};
    CHECK(!canChoose(groups2, 2, cols2, nums2, 8));

    int g30[] = {1, 2, 3};
    int g31[] = {3, 4};
    int *groups3[] = {g30, g31};
    int cols3[] = {3, 2};
    int nums3[] = {7, 7, 1, 2, 4, 3, 7, 7};
    CHECK(!canChoose(groups3, 2, cols3, nums3, 8));

    int g40[] = {1};
    int g41[] = {2};
    int *groups4[] = {g40, g41};
    int cols4[] = {1, 1};
    int nums4[] = {1, 2};
    CHECK(canChoose(groups4, 2, cols4, nums4, 2));

    int g50[] = {1};
    int g51[] = {2};
    int *groups5[] = {g50, g51};
    int cols5[] = {1, 1};
    int nums5[] = {2};
    CHECK(!canChoose(groups5, 2, cols5, nums5, 1));

    puts("1764. Form Array by Concatenating Subarrays of Another Array: OK");
    return 0;
}
