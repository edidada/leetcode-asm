# 1124. Longest Well-Performing Interval（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-well-performing-interval/)

## 思路

把每天映射成 `+1`（工作小时 > 8）和 `-1`，问题变成「找最长的子数组，其和为正」。

设前缀和 `pre[0..n]`，要最大化 `j - i` 且 `pre[j] > pre[i]`：

1. 从前向后维护一个「前缀和严格递减」的下标栈（这些位置才有资格做左端点）；
2. 从右向左扫描 `j`，只要 `pre[j] > pre[栈顶]` 就不断弹出栈顶并更新 `ans = max(ans, j - 栈顶)`。

每个下标最多进出栈一次。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。