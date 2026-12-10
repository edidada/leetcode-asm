# 1346. Check If N and Its Double Exist（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-n-and-its-double-exist/)

## 思路

双重循环枚举下标 i、j（i 不等于 j），检查 arr[i] == 2*arr[j]。

## GAS 要点

- shll $1 求两倍值，命中立即返回 1。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)
