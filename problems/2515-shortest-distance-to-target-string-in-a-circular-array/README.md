# 2515. Shortest Distance to Target String in a Circular Array

[LeetCode](https://leetcode.com/problems/shortest-distance-to-target-string-in-a-circular-array/)

## 思路

遍历所有单词，对每个等于 `target` 的下标 `i`，计算从 `startIndex` 出发的顺时针距离 `(i - start + n) % n` 与逆时针距离 `(start - i + n) % n`，取较小值。所有匹配项中的最小值即答案；若不存在匹配则返回 -1。字符串比较内联实现，无需 libc。

## 复杂度

- 时间：O(n · L)，L 为单词平均长度
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
