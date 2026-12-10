# 1394. Find Lucky Integer in an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/find-lucky-integer-in-an-array/)

## 思路

统计 1..500 每个值出现的次数，找出次数等于值的最大者，否则返回 -1。

## GAS 要点

- 倒序扫描 1..500 即可直接得到最大值；越界值直接跳过。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + 500)
- 空间：O(1)
