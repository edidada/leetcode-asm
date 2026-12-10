# 1213. Intersection of Three Sorted Arrays（GAS 版）

[LeetCode](https://leetcode.com/problems/intersection-of-three-sorted-arrays/)

## 思路

三个指针分别扫描有序数组，相等时写入答案并同时前进，否则前进值最小的那个。

## GAS 要点

- 第 7 个参数 returnSize 在 8(%rsp) 处读取；用结束指针代替下标便于比较。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n1+n2+n3)
- 空间：O(1)
