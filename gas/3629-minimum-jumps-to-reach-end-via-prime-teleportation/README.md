# 3629. Minimum Jumps to Reach End via Prime Teleportation（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-jumps-to-reach-end-via-prime-teleportation/)

## 思路

从下标 `i` 可以：

- 走到 `i-1` 或 `i+1`；
- 若 `nums[i] = p` 是素数，传送到任意满足 `nums[j] % p == 0` 的下标 `j`。

先对每个 `nums[j]` 做质因数分解，把下标 `j` 挂到每个不同素因子的桶中。由于桶里正好是所有能被该素数整除的下标，从值为素数 `p` 的位置出发时，直接遍历桶 `p` 即可。

用 BFS 求最短路。每个素数桶只展开一次，展开后清空，避免重复扫描。相邻下标与传送都按 BFS 层次推进，第一次到达终点的距离即答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n · √A + n)（质因数分解 + BFS）
- 空间：O(n + A)，`A = max(nums)`

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
