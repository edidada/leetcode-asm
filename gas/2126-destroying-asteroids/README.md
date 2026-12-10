# 2126. Destroying Asteroids（GAS 版）

[LeetCode](https://leetcode.com/problems/destroying-asteroids/)

## 思路

先把小行星按质量升序排序，然后从小到大依次吸收。若当前质量小于下一颗小行星则无法继续，返回 `false`；全部吸收则返回 `true`。累加后的质量可能超过 32 位，内部用 64 位保存。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

