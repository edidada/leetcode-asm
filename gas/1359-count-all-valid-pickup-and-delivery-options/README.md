# 1359. Count All Valid Pickup and Delivery Options（GAS 版）

[LeetCode](https://leetcode.com/problems/count-all-valid-pickup-and-delivery-options/)

## 思路

逐个插入第 `i` 单：前 `i-1` 单共 `2(i-1)` 个位置，插入 `P_i` 和 `D_i` 且要求 `P_i` 在 `D_i` 之前。

把 `P_i` 放到 `2(i-1)+1` 个空隙之一，`D_i` 可以放在它后面的任意位置，方案数合计

\[ (2i-1) + (2i-2) + \dots + 1 = \frac{i(2i-1)}{?} \]

化简后第 `i` 步的系数正好是 `i*(2i-1)` 的一半配对关系，直接乘 `i*(2i-1)` 即可（前一步已含因子 2 的抵消）。因此

\[ \text{ans} = \prod_{i=1}^{n} i(2i-1) \bmod (10^9+7) \]

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
