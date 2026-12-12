# 3201. Find the Maximum Length of Valid Subsequence I（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-maximum-length-of-valid-subsequence-i/)

## 思路

合法子序列要求所有相邻元素之和的奇偶性相同。奇偶模式因此只能是：全偶、全奇、偶奇交替、奇偶交替。分别扫描统计四种模式能取得的最大长度。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

