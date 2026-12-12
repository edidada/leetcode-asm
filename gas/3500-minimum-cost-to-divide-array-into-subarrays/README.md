# 3500. Minimum Cost to Divide Array Into Subarrays（GAS 版）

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

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
