# 967. Numbers With Same Consecutive Differences

[LeetCode](https://leetcode.com/problems/numbers-with-same-consecutive-differences/)

## 思路

按位 BFS：从 1..9 出发，每一位尝试在末位数字上加/减 k（k = 0 时只生成一次），把合法的新数字放进下一层，逐层扩展 n-1 次。

## 复杂度

- 时间：O(答案数量)
- 空间：O(答案数量)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
