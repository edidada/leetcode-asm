# 1861. Rotating the Box（GAS 版）

[LeetCode](https://leetcode.com/problems/rotating-the-box/)

## 思路

石头只会竖直下落，遇到 `*` 停住。因此逐列从下往上模拟：维护"下一块石头能落到的行"指针，遇到 `#` 就放到该行并上移，遇到 `*` 就固定它并把指针移到它上面一行。

下落完成后顺时针旋转 90 度：原第 `c` 列变成新第 `c` 行，原第 `r` 行变成新第 `m-1-r` 列。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m·n)
- 空间：O(m·n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
