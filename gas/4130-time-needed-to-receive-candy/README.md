# 4130. Time Needed to Receive Candy（GAS 版）

[LeetCode](https://leetcode.com/problems/time-needed-to-receive-candy/)

## 思路

每 5 分钟一袋 12 颗：先按 4 颗给成人、8 颗给儿童，某队列人数不足就把余糖全给另一个队列。Bob 排在儿童队列末尾，儿童队列被清空时他必然已经拿到糖，因此按轮模拟到儿童队列为空即可，答案 = 5 * 轮数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 `.section .note.GNU-stack,",@progbits` 标记栈不可执行。
- 纯寄存器模拟，`cmpl $4`/`cmpl $8` 配合 `jle` 求 min；分支顺序与 NASM 版一致，便于对照阅读。

## 复杂度

- 时间：O((numAdults + numChildren) / 12)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
