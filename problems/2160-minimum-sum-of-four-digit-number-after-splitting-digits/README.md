# 2160. Minimum Sum of Four Digit Number After Splitting Digits

[LeetCode](https://leetcode.com/problems/minimum-sum-of-four-digit-number-after-splitting-digits/)

## 思路

把四位数的四个数字取出后升序排序。要组成两个数使和最小，应把最小的两个数字放在十位、较大的两个放在个位，即 `10 * (a + b) + c + d`（`a ≤ b ≤ c ≤ d`）。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
