# 1625. Lexicographically Smallest String After Applying Operations（GAS 版）

[LeetCode](https://leetcode.com/problems/lexicographically-smallest-string-after-applying-operations/)

## 思路

两种操作都可逆、且状态空间很小（位数为 n，数字只有 10 种，可达状态不超过 `n*10`），于是直接 BFS 枚举所有可达字符串：每个状态分别做"右旋 b 位"和"奇数位 +a（模 10）"，新串用线性扫描去重后入队，最后在所有状态里取字典序最小的。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(状态数 × n)
- 空间：O(状态数 × n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
