# 738. Monotone Increasing Digits

[LeetCode](https://leetcode.com/problems/monotone-increasing-digits/)

## 思路

把十进制各位按低位到高位存进数组，从左（低位）向右（高位）扫描：一旦发现「高位 > 低位」，就把高位减一并记下位置；最后把记下位置以下的位全部置 9，再拼回十进制数。

## 复杂度

- 时间 O(log n)，空间 O(log n)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
