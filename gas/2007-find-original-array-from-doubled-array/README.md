# 2007. Find Original Array From Doubled Array（GAS 版）

[LeetCode](https://leetcode.com/problems/find-original-array-from-doubled-array/)

## 思路

排序后从小到大把 x 与 2x 配对，配对成功即写入答案；任一元素缺失则返回空数组。

## GAS 要点

- 长度为奇数直接返回空；0 需要成对处理，单独按计数减半生成。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n + V)
- 空间：O(n + V)
