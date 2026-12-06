# 2165. Smallest Value of the Rearranged Number

[LeetCode](https://leetcode.com/problems/smallest-value-of-the-rearranged-number/)

## 思路

先统计 `0..9` 每个数字出现的次数。

- 正数：希望高位尽量小，但不能以 0 开头。因此把最小的非零数字放在首位，接着放所有 0，最后按升序放剩余数字。
- 负数：绝对值越大数值越小，所以把所有数字按降序排列，再取负。
- `0` 单独处理。

## 复杂度

- 时间：O(数字位数)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
