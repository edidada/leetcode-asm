# 3723. Maximize Sum of Squares of Digits（GAS 版）

[LeetCode](https://leetcode.com/problems/maximize-sum-of-squares-of-digits/)

## 思路

固定位数与数字和，要让平方和最大就把数字尽量“集中”：先尽量多放 9，剩下的余数放一位，其余补 0。要返回最大的那个数，就让 9 全部排在前面、余数紧跟、0 在最后。注意首位不能为 0，以及 sum 超出 9*num 时无解。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(num)
- 空间：O(num)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
