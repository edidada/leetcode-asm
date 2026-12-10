# 1909. Remove One Element to Make the Array Strictly Increasing（GAS 版）

[LeetCode](https://leetcode.com/problems/remove-one-element-to-make-the-array-strictly-increasing/)

## 思路

维护最后保留的两个值，遇到不递增时优先删除前一个（若当前值大于倒数第二个），否则删除当前值。

## GAS 要点

- 删除次数超过 1 立即返回假；最多只需一次回溯判断。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
