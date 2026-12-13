# 696. Count Binary Substrings

[LeetCode](https://leetcode.com/problems/count-binary-substrings/)

## 思路

把字符串按连续相同字符分组，每次进入新组时把上一组长度记为 prev，答案累加 `min(prev, cur)`。

## 复杂度

- 时间 O(n)，空间 O(1)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
