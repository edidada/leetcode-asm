# 696. Count Binary Substrings

[LeetCode](https://leetcode.com/problems/count-binary-substrings/)

## 思路

把字符串切成「连续相同字符段」，记每段长度。合法子串必然跨越相邻两段，且在两段中取相同数量（`k = min(前段, 当前段)`），每个 k 对应一个起点，所以相邻两段贡献 `min` 个。

一遍扫描：维护上一段长度 `prev` 和当前段长度 `cur`，遇到字符变化时把 `min(prev, cur)` 累加进答案并滚动。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
