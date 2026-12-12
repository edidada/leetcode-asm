# 1224. Maximum Equal Frequency（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-equal-frequency/)

## 思路

统计两类信息：`cnt[v]` 表示值 `v` 的出现次数，`fc[k]` 表示「出现次数恰为 `k` 的值」有多少个，同时维护当前最大出现次数 `maxf`。

对每个前缀 `len`，只有三种可能合法：

1. `maxf == 1`：所有值都只出现一次，删掉任意一个即可；
2. `fc[maxf] * maxf + 1 == len`：只有一个值出现 `maxf` 次，删掉它的一个副本后，其余部分出现次数全相同；
3. `fc[maxf] == 1` 且 `fc[maxf-1] * (maxf-1) + maxf == len`：把那个「次数最大」的值整组删掉，剩下的都出现 `maxf-1` 次。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(V)，V 为值域
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
