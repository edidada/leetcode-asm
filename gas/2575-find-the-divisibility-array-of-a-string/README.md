# 2575. Find the Divisibility Array of a String（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-divisibility-array-of-a-string/)

## 思路

从左到右维护当前前缀对 `m` 的余数：

```
rem = (rem * 10 + digit) % m
```

若某一位处理完后 `rem == 0`，说明该前缀能被 `m` 整除，答案该位置为 1，否则为 0。

由于 `m` 可达 `1e9`，乘法与取模用 64 位寄存器完成，避免溢出。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 64 位除法用 divq，被除数由 rdx:rax 给出。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)（静态结果缓冲区）

