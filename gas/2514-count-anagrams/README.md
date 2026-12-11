# 2514. Count Anagrams（GAS 版）

[LeetCode](https://leetcode.com/problems/count-anagrams/)

## 思路

把字符串按空格拆成单词。长度为 `L` 的单词含各字母频次 `c1, c2, ...` 时，
其不同排列数为

```
L! / (c1! * c2! * ...)
```

所有单词的排列数相乘即为答案。先预处理阶乘与逆阶乘，逆阶乘由费马小定理
`inv(x) = x^(MOD-2)` 和快速幂得到；逐词统计频次并累乘。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + MOD 的对数)
- 空间：O(n)

