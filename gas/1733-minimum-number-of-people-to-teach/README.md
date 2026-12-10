# 1733. Minimum Number of People to Teach（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-people-to-teach/)

## 思路

找出所有无法交流的人，再尝试教他们每一种语言，取需要教的人数最小值。

## GAS 要点

- 每个人的语言集合用 8 个 64 位字表示（n 不超过 500），bts/bt 做位集合操作；第 7 个参数在 8(%rsp) 读取。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n*l + e*8 + n*k)
- 空间：O(n)
