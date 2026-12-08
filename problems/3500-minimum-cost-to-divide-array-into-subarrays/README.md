# 3500. Minimum Cost to Divide Array Into Subarrays

[LeetCode](https://leetcode.com/problems/minimum-cost-to-divide-array-into-subarrays/)

## 思路

第 `i` 个子数组 `[l, r]` 的成本为

```
(prefixNums[r] + k*i) * (prefixCost[r] - prefixCost[l-1])
```

其中 `i` 是子数组序号。把与序号相关的项展开后，可以用 cost 的后缀和改写，使状态不依赖当前是第几段：

```
dp[i] = min_{j >= i} (
    prefixNums[j+1] * (prefixCost[j+1] - prefixCost[i])
  + k * (prefixCost[n] - prefixCost[i])
  + dp[j+1] )
```

从右往左计算即可。

## 复杂度

- 时间：O(n²)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
