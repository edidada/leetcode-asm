# 2550. Count Collisions of Monkeys on a Polygon（GAS 版）

[LeetCode](https://leetcode.com/problems/count-collisions-of-monkeys-on-a-polygon/)

## 思路

每只猴子独立选择顺时针或逆时针，共 `2^n` 种走法。只有“全部顺时针”和“全部逆时针”这 2 种情况不会发生碰撞，因此答案为 `2^n - 2`。用快速幂对 `1e9+7` 取模。

## GAS 要点

- 64 位除法用 divq，被除数由 rdx:rax 给出。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

