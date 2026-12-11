# 2748. Number of Beautiful Pairs（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-beautiful-pairs/)

## 思路

对所有 `i < j`，求出 `nums[i]` 的首位数字（反复除以 10 直到小于 10）和 `nums[j]` 的末位数字（对 10 取余），用辗转相除法判断最大公约数是否为 1。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n² log V)
- 空间：O(1)

