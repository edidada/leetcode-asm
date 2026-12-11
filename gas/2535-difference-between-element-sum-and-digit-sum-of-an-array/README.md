# 2535. Difference Between Element Sum and Digit Sum of an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/difference-between-element-sum-and-digit-sum-of-an-array/)

## 思路

遍历数组累加得到元素和；对每个元素取绝对值后逐位除以 10，累加余数得到数字和；最后返回两者之差的绝对值。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log m)，m 为元素大小
- 空间：O(1)

