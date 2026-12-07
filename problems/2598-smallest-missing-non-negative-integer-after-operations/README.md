# 2598. Smallest Missing Non-negative Integer After Operations

[LeetCode](https://leetcode.com/problems/smallest-missing-non-negative-integer-after-operations/)

## 思路

每个数字只能加上或减去 `value` 的整数倍，因此它最终能变成哪些数只取决于它对
`value` 的余数。统计每个余数有多少个数字，然后从 0 开始，每次消耗一个对应
余数，直到某个余数的计数为 0，当前值就是答案。

## 复杂度

- 时间：O(n + answer)
- 空间：O(value)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
