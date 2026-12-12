# 3653. XOR After Range Multiplication Queries I（GAS 版）

[LeetCode](https://leetcode.com/problems/xor-after-range-multiplication-queries-i/)

## 思路

`n` 和 `q` 都只有 1e3，按题意直接模拟即可：

1. 对每条查询 `[l, r, k, v]`，从 `idx = l` 出发，每次 `idx += k`，把 `nums[idx]` 乘上 `v` 并对 `1e9+7` 取模；
2. 全部查询处理完后，把整个数组异或起来返回。

乘法用 64 位寄存器承载，再用 `div` 取余，避免 32 位溢出。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(q · n / k)，最坏 O(n·q)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
