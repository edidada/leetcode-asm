# 1422. Maximum Score After Splitting a String（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-score-after-splitting-a-string/)

## 思路

统计全串 1 的总数，从左到右移动分割点，遇 0 左侧零加一、遇 1 右侧一减一，取最大得分。

## GAS 要点

- 只扫描到倒数第二个字符，保证右侧非空。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
