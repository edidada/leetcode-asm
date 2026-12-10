# 1630. Arithmetic Subarrays（GAS 版）

[LeetCode](https://leetcode.com/problems/arithmetic-subarrays/)

## 思路

对每个询问复制出区间，插入排序后检查相邻差值是否都相等。

## GAS 要点

- 第 7 个参数 returnSize 在 8(%rsp) 读取；结果按 bool 布局写入静态数组。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(q * m^2)
- 空间：O(m)
