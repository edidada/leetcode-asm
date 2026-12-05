# 3591. Check if Any Element Has Prime Frequency

[LeetCode](https://leetcode.com/problems/check-if-any-element-has-prime-frequency/)

## 思路

统计每个值出现的次数，然后逐一判断频率是否为素数。判断素数时用试除法，只需枚举到 `d × d > frequency` 为止。

## 复杂度

- 时间：O(n + V√n)，V 为值的范围
- 空间：O(V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
