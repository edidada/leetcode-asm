# 2744. Find Maximum Number of String Pairs

[LeetCode](https://leetcode.com/problems/find-maximum-number-of-string-pairs/)

## 思路

每个字符串长度都为 2。枚举所有下标对 `i < j`，若 `words[i][0] == words[j][1]` 且 `words[i][1] == words[j][0]`，说明两者互为反转，配对数加一。每个字符串最多使用一次，枚举时天然满足。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
