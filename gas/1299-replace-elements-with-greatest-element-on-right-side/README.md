# 1299. Replace Elements with Greatest Element on Right Side（GAS 版）

[LeetCode](https://leetcode.com/problems/replace-elements-with-greatest-element-on-right-side/)

## 思路

从右往左扫描，先把当前位置改成右侧最大值，再更新最大值。

## GAS 要点

- 直接在原数组上改写，返回值就是入参数组指针。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
