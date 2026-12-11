# 2515. Shortest Distance to Target String in a Circular Array（GAS 版）

[LeetCode](https://leetcode.com/problems/shortest-distance-to-target-string-in-a-circular-array/)

## 思路

遍历所有单词，对每个等于 `target` 的下标 `i`，计算从 `startIndex` 出发的顺时针距离 `(i - start + n) % n` 与逆时针距离 `(start - i + n) % n`，取较小值。所有匹配项中的最小值即答案；若不存在匹配则返回 -1。字符串比较内联实现，无需 libc。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n · L)，L 为单词平均长度
- 空间：O(1)

