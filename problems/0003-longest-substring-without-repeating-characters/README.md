# 3. Longest Substring Without Repeating Characters

[LeetCode](https://leetcode.com/problems/longest-substring-without-repeating-characters/)

## 思路

滑动窗口：`last[c]` 记录字符 `c` 上次出现的下标，若 `last[c] >= left` 就把窗口左端移到 `last[c] + 1`，否则左端不动；每步用 `i - left + 1` 更新答案。

`last[]` 每次调用在栈上重建（`rep stosq` 填 -1），避免静态表跨调用残留。

## 复杂度

- 时间：O(n)
- 空间：O(1)（256 项下标表）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动（含 10^5 长度压力用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
