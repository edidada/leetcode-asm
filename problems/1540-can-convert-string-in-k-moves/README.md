# 1540. Can Convert String in K Moves

[LeetCode](https://leetcode.com/problems/can-convert-string-in-k-moves/)

## 思路

每个位置需要右移 `d = (t[i] - s[i] + 26) % 26` 位。同一个 d 的第 c 次使用
需要 `d + 26*(c-1)` 步，因此统计每个 d 的使用次数，检查最大需求是否不超过 k。

## 复杂度

- 时间：O(n)
- 空间：O(1)（26 个计数器）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
