# 1330. Reverse Subarray To Maximize Array Value（GAS 版）

[LeetCode](https://leetcode.com/problems/reverse-subarray-to-maximize-array-value/)

## 思路

记原始相邻差之和为 `base = Σ|a[i]-a[i-1]|`。翻转一段子数组只改变两端的连接关系，所以增量可以 O(1) 求，取最大值即可，分三类：

1. 反转前缀 `[0..i]`（等价于从 `i+1` 处断开）：增量 `|a[0]-a[i+1]| - |a[i]-a[i+1]|`；
2. 反转后缀 `[i..n-1]`：增量 `|a[n-1]-a[i-1]| - |a[i]-a[i-1]|`；
3. 反转内部区间：只与相邻对的 `lo = min(a[i-1],a[i])`、`hi = max(...)` 有关，最大增量为
   `2 * (max(lo) - min(hi))`。

答案 = `base + 最大增量`（增量至少为 0，即不翻转）。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
