# 1217. Minimum Cost to Move Chips to The Same Position（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-cost-to-move-chips-to-the-same-position/)

## 思路

移动 2 格代价 0，移动 1 格代价 1。因此同奇偶的位置之间可以免费互相搬运，把所有筹码集中到某一个奇偶性上是零成本的；最后只需把另一奇偶性的筹码各花 1 挪过来。

答案就是 `min(奇数位置筹码数, 偶数位置筹码数)`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。