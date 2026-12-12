# 3529. Count Cells in Overlapping Horizontal and Vertical Substrings（GAS 版）

[LeetCode](https://leetcode.com/problems/count-cells-in-overlapping-horizontal-and-vertical-substrings/)

## 思路

水平子串按行优先顺序连续读取：到达行末后从下一行行首继续，但不从最后一行绕回第一行。竖直子串按列优先顺序连续读取。

因此可以把问题化为两个一维字符串匹配：

1. 把整个网格按行优先展开，用 KMP 找出 `pattern` 的所有匹配区间，用差分数组标记被覆盖的格子；
2. 把整个网格按列优先展开，同样用 KMP 标记竖直覆盖；
3. 统计同时被两种匹配覆盖的格子数。

匹配区间用差分数组 `+1/-1` 标记后做前缀和，避免重复标记大量格子。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m*n + |pattern|)
- 空间：O(m*n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
