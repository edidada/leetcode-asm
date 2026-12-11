# 2833. Furthest Point From Origin（GAS 版）

[LeetCode](https://leetcode.com/problems/furthest-point-from-origin/)

## 思路

`L` 让位置减一，`R` 让位置加一，`_` 可以自由选择方向。先算出 `L - R` 的净值，再把所有下划线都朝净值的方向走，最远距离即 `|L - R| + 下划线数量`。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

