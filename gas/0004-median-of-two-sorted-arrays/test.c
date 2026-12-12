#include "test_util.h"
#include <math.h>

double findMedianSortedArrays(int *nums1, int nums1Size, int *nums2, int nums2Size);

static int close_to(double a, double b)
{
    double d = a - b;
    return d < 0 ? -d < 1e-9 : d < 1e-9;
}

static double ref_median(const int *a, int m, const int *b, int n)
{
    int t = m + n;
    int i = 0, j = 0;
    double v1 = 0, v2 = 0;
    for (int k = 0; k <= t / 2; k++) {
        int v;
        if (i < m && (j >= n || a[i] <= b[j])) {
            v = a[i++];
        } else {
            v = b[j++];
        }
        if (k == (t - 1) / 2) {
            v1 = v;
        }
        if (k == t / 2) {
            v2 = v;
        }
    }
    return (v1 + v2) / 2.0;
}

int main(void)
{
    int a1[] = {1, 3};
    int b1[] = {2};
    CHECK(close_to(findMedianSortedArrays(a1, 2, b1, 1), 2.0));

    int a2[] = {1, 2};
    int b2[] = {3, 4};
    CHECK(close_to(findMedianSortedArrays(a2, 2, b2, 2), 2.5));

    int b3[] = {1};
    CHECK(close_to(findMedianSortedArrays(a2, 0, b3, 1), 1.0));

    int a4[] = {2};
    CHECK(close_to(findMedianSortedArrays(a4, 1, b3, 0), 2.0));

    int a5[] = {1, 2, 3};
    int b5[] = {4, 5, 6};
    CHECK(close_to(findMedianSortedArrays(a5, 3, b5, 3), 3.5));

    int a6[] = {0, 0};
    int b6[] = {0, 0};
    CHECK(close_to(findMedianSortedArrays(a6, 2, b6, 2), 0.0));

    int a7[] = {-1000000, 1000000};
    int b7[] = {0};
    CHECK(close_to(findMedianSortedArrays(a7, 2, b7, 1), 0.0));

    unsigned seed = 2026u;
    for (int it = 0; it < 400; it++) {
        seed = seed * 1103515245u + 12345u;
        int m = (int)((seed >> 16) % 8);
        seed = seed * 1103515245u + 12345u;
        int n = (int)((seed >> 16) % 8);
        if (m + n == 0) {
            continue; /* 题面保证至少一个数组非空 */
        }
        int a[8], b[8];
        for (int i = 0; i < m; i++) {
            seed = seed * 1103515245u + 12345u;
            a[i] = (int)((seed >> 16) % 21) - 10;
        }
        for (int i = 0; i < n; i++) {
            seed = seed * 1103515245u + 12345u;
            b[i] = (int)((seed >> 16) % 21) - 10;
        }
        for (int i = 1; i < m; i++) {
            int key = a[i], k = i - 1;
            while (k >= 0 && a[k] > key) {
                a[k + 1] = a[k];
                k--;
            }
            a[k + 1] = key;
        }
        for (int i = 1; i < n; i++) {
            int key = b[i], k = i - 1;
            while (k >= 0 && b[k] > key) {
                b[k + 1] = b[k];
                k--;
            }
            b[k + 1] = key;
        }
        double got = findMedianSortedArrays(a, m, b, n);
        double exp = ref_median(a, m, b, n);
        if (!close_to(got, exp)) {
            fprintf(stderr, "FAIL random it=%d m=%d n=%d: got %.9f expected %.9f\n", it, m,
                    n, got, exp);
            exit(EXIT_FAILURE);
        }
    }

    puts("4. Median of Two Sorted Arrays: OK");
    return 0;
}
