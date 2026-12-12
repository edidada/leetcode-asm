# 1169. Invalid Transactions（GAS 版）

[LeetCode](https://leetcode.com/problems/invalid-transactions/)

## 思路

先把每笔交易按逗号拆成 `name / time / amount / city` 四部分存起来，然后逐笔判断是否无效：

1. `amount > 1000`；
2. 存在另一笔交易与它**同名**、时间差 `<= 60`、并且**城市不同**。

满足任意一条就是无效交易，收集原始字符串即可。数据规模很小（n ≤ 1000），直接 O(n²) 双重循环。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n² · L)，L 为字符串长度
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。