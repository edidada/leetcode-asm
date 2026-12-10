# 2032. Two Out of Three（GAS 版）

[LeetCode](https://leetcode.com/problems/two-out-of-three/)

## 思路

用三个布尔集合记录各数组出现过的值，再收集至少出现在两个集合中的值。

## GAS 要点

- 值域 1..100，三张 128 字节标记表；第 7 个参数在 56(%rsp) 读取。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n1+n2+n3+100)
- 空间：O(1)
