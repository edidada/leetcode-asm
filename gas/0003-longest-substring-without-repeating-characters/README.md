# 3. Longest Substring Without Repeating Characters（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-substring-without-repeating-characters/)

## 思路

滑动窗口：`last[c]` 记录字符 `c` 上次出现的下标，若 `last[c] >= left` 就把左端移到 `last[c] + 1`，每步用 `i - left + 1` 更新答案。

## GAS 要点

- `last[256]` 每次调用在栈上重建：`movq $-1, %rax` + `rep stosq`，避免静态表跨调用残留。
- 寻址统一写成 `(%rsp,%rax,4)` 形式，下标寄存器用 64 位。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（与 NASM 版共用）
