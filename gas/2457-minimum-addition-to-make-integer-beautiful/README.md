# 2457. Minimum Addition to Make Integer Beautiful（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-addition-to-make-integer-beautiful/)

## 思路

依次尝试把 `n` 向上取整到 `10`、`100`、`1000`……的倍数。对每个候选值计算数位和，第一个满足数位和不超过 `target` 的候选值减去 `n` 就是最小增量。因为最终取整到比 `n` 高一位的 `10` 的幂时数位和必然为 1，所以循环一定会结束。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 64 位除法用 divq，被除数由 rdx:rax 给出。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log^2 n)
- 空间：O(1)

