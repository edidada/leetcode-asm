# 3193. Count the Number of Inversions（GAS 版）

[LeetCode](https://leetcode.com/problems/count-the-number-of-inversions/)

## 思路

把要求按 end 存成数组 req[end]=cnt。dp[i][j] 表示前 i 个数形成 j 个逆序对的排列数，插入第 i 个数时它最多贡献 i-1 个新逆序对，于是 dp[i][j] = sum_{t=0..i-1} dp[i-1][j-t]，用滑动窗口降一维。若第 i 个位置有要求，则只保留 j=cnt 的那一格。答案取 dp[n][req[n-1]]。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * maxCnt)
- 空间：O(maxCnt)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.

