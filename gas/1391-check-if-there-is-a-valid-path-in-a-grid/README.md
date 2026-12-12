# 1391. Check if There is a Valid Path in a Grid（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-there-is-a-valid-path-in-a-grid/)

## 思路

先把 6 种街道转成方向位掩码（bit0 上、bit1 右、bit2 下、bit3 左）：

| 类型 | 可用方向 | 掩码 |
| --- | --- | --- |
| 1 | 左、右 | 10 |
| 2 | 上、下 | 5 |
| 3 | 左、下 | 12 |
| 4 | 右、下 | 6 |
| 5 | 左、上 | 9 |
| 6 | 右、上 | 3 |

从 `(0,0)` 做 DFS：对当前格子的每个可用方向，邻居不仅要越界检查通过，其类型掩码还必须包含**反方向**（`(d+2)%4`），这样双方的街道才能接上。能走到 `(n-1,m-1)` 即合法。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n·m)
- 空间：O(n·m)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
