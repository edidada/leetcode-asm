# 761. Special Binary String（GAS 版）

[LeetCode](https://leetcode.com/problems/special-binary-string/)

## 思路

特殊串的递归结构很固定：每个特殊串都能拆成若干连续特殊子串，且形如 `1 + 内部特殊串 + 0`。对内部递归求解后，把同一层所有块按字典序降序拼接（'1' > '0'，所以直接字符串比较即可），就是字典序最大的结果。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n² log n)（块数少，实际很小）
- 空间：O(n²) 递归缓冲

