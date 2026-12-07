# 2546. Apply Bitwise Operations to Make Strings Equal

[LeetCode](https://leetcode.com/problems/apply-bitwise-operations-to-make-strings-equal/)

## 思路

一次操作可以任意选择下标，把两个位置改写为 `(0,0)->(0,0)`、`(1,0)->(1,1)` 等组合。分析后结论是：

- 两个串都含有 `'1'`：总能互相转换；
- 两个串都不含 `'1'`（全 `'0'`）：已经相同；
- 只有一个串含 `'1'`：无法转换。

因此只需扫描两个串，判断是否都含 `'1'` 或都不含 `'1'`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
