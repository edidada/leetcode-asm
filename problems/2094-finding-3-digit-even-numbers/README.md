# 2094. Finding 3-Digit Even Numbers

[LeetCode](https://leetcode.com/problems/finding-3-digit-even-numbers/)

## 思路

先统计 `digits` 中 0..9 各数字的出现次数。然后枚举 100..999 中的偶数，把百位、十位、个位依次在计数数组中临时扣减；若某一位计数为 0 说明无法组成该数，若三位都能扣减成功就写入结果，最后把计数恢复。

## 复杂度

- 时间：O(900 × 3)，与输入规模无关，视为 O(1)
- 空间：O(1)（10 个计数器 + 静态结果缓冲区）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
