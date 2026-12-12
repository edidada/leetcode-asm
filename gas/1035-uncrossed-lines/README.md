# 1035. Uncrossed Lines（GAS 版）

[LeetCode](https://leetcode.com/problems/uncrossed-lines/)

## 思路

两条线不交叉，等价于在两数组里选出一对公共子序列并按下标顺序配对，所以答案就是两个数组的最长公共子序列长度。标准 LCS 递推：

- `nums1[i-1] == nums2[j-1]` → `dp[i][j] = dp[i-1][j-1] + 1`
- 否则 → `dp[i][j] = max(dp[i-1][j], dp[i][j-1])`

只有相邻两行参与计算，用两个静态数组滚动复用。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n · m)
- 空间：O(m)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。