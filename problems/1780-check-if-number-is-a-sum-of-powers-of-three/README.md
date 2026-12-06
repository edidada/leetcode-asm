# 1780. Check if Number is a Sum of Powers of Three

[LeetCode](https://leetcode.com/problems/check-if-number-is-a-sum-of-powers-of-three/)

## 思路

每个 3 的幂最多使用一次，等价于 `n` 的三进制表示中每一位只能是 `0` 或 `1`。
不断对 3 取余并除以 3，若某一位余数为 `2` 则返回 `false`，否则循环结束后返回 `true`。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
