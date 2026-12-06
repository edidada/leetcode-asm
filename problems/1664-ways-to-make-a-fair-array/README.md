# 1664. Ways to Make a Fair Array

[LeetCode](https://leetcode.com/problems/ways-to-make-a-fair-array/)

## 思路

删除下标 `i` 后，`i` 右侧所有元素的下标奇偶性都会翻转。维护左侧偶数位
和、奇数位和，以及整个数组的偶数位和、奇数位和，就能在 O(1) 时间内算出
删除当前元素后的两部分和。若新的偶数位和等于奇数位和，则该删除方案有效。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
