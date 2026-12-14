# 719. Find K-th Smallest Pair Distance

答案具有单调性：距离上界 `d` 越小，距离 `<= d` 的数对越少。因此对 `d` 二分。

`count(d)` 用双指针：数组升序后，枚举右端点 `j`，左端点 `i` 只前进不回退（`nums[j]-nums[i] > d` 时 `i` 右移），累计 `j-i` 即为距离 `<= d` 的对数，`O(n)`。

二分区间 `[0, max-min]`，找最小 `d` 使 `count(d) >= k`，总 `O(n log V + n log n)`。