# 3747. Count Distinct Integers After Removing Zeros（GAS 版）

[LeetCode](https://leetcode.com/problems/count-distinct-integers-after-removing-zeros/)

## 思路

去掉 0 之后得到的数本身不含 0，而任何不含 0 的 v 都能由 x = v 得到（v <= n 即可），所以问题等价于统计 [1, n] 里十进制不含 0 的整数个数。按位统计：更短位数的都全取，同位数则逐位枚举比当前位小的非零数字，后面任意填 1..9。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(log n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
