# 2546. Apply Bitwise Operations to Make Strings Equal（GAS 版）

[LeetCode](https://leetcode.com/problems/apply-bitwise-operations-to-make-strings-equal/)

## 思路

一次操作可以任意选择下标，把两个位置改写为 `(0,0)->(0,0)`、`(1,0)->(1,1)` 等组合。分析后结论是：

- 两个串都含有 `'1'`：总能互相转换；
- 两个串都不含 `'1'`（全 `'0'`）：已经相同；
- 只有一个串含 `'1'`：无法转换。

因此只需扫描两个串，判断是否都含 `'1'` 或都不含 `'1'`。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

