# 3598. Longest Common Prefix Between Adjacent Strings After Removals（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-common-prefix-between-adjacent-strings-after-removals/)

## 思路

先线性扫描求出原数组中每一对相邻字符串的最长公共前缀 `lcp[i]`，并预处理其前缀最大值与后缀最大值。

删除下标 `i` 后，数组中剩余相邻对的公共前缀最大值只会来自：

- 下标 `i` 左侧原有的相邻对，即 `max(lcp[0..i-2])`；
- 下标 `i` 右侧原有的相邻对，即 `max(lcp[i+1..n-2])`；
- 新形成的相邻对 `(i-1, i+1)` 的公共前缀。

三者取最大值写入静态结果数组并返回。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(总字符数 + n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
