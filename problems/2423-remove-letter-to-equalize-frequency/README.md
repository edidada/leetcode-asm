# 2423. Remove Letter To Equalize Frequency

[LeetCode](https://leetcode.com/problems/remove-letter-to-equalize-frequency/)

## 思路

先统计 26 个字母的出现次数。枚举每一个出现过的字母，假设删除其中一个，再检查剩余的非零频次是否全部相等。只要有一种删除方式成立就返回 `true`。

## 复杂度

- 时间：O(26 · n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
