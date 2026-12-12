# 1007. Minimum Domino Rotations For Equal Row（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-domino-rotations-for-equal-row/)

## 思路

若存在合法方案，最终统一的值只能来自第一块骨牌的两个面，因此枚举 1..6。对每个候选值扫一遍：某行两块都不是该值就可判定失败；否则分别统计「把上排凑全」和「把下排凑全」需要的交换次数，取较小者，再对所有候选取最小。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(6n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。