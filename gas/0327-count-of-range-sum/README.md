# 327. Count of Range Sum

前缀和 + 归并分治统计区间和落在 `[lower, upper]` 内的个数。

1. `pref327[0]=0`，`pref327[i+1]=pref327[i]+nums[i]`（64 位，避免溢出）；问题等价于统计 `i<j` 且 `lower <= pref[j]-pref[i] <= upper` 的对数。
2. `cdq327(lo,hi)`：递归左右两半，跨区间用双指针——对左半每个 `i`，推进 `k1` 到首个 `pref[k1] >= pref[i]+lower`、`k2` 到首个 `pref[k2] > pref[i]+upper`，贡献 `k2-k1`；随后归并两半保持有序。
3. 结果用 `rax` 逐层累加成 64 位整数返回。