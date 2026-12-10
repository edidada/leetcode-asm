# 1920. Build Array from Permutation（GAS 版）

[LeetCode](https://leetcode.com/problems/build-array-from-permutation/)

## 思路

result[i] = nums[nums[i]]，直接两重索引写入静态缓冲区。

## GAS 要点

- 返回长度等于输入长度；缓冲区预分配 1000 项。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
