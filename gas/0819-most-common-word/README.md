# 819. Most Common Word（GAS 版）

[LeetCode](https://leetcode.com/problems/most-common-word/)

## 思路

扫描段落，按"连续字母"切词并在拷贝时转小写，得到小写词表；随后排除禁用词，统计每个候选词的出现次数，取次数最多的那个。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(W^2 * L)
- 空间：O(W * L)

