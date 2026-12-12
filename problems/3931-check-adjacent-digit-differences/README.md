# 3931. Check Adjacent Digit Differences

[LeetCode](https://leetcode.com/problems/check-adjacent-digit-differences/)

## 思路

顺序扫描，保留前一位数字，计算与当前位的差值绝对值，一旦超过 2 直接返回 false；单字符或空串视为满足。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
