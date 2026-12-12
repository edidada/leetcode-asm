# 1386. Maximum Number of Families That Can Be Seated（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-number-of-families-can-be-seated/)

## 思路

只有被预定过的行才需要具体分析，其余每一行都能坐满 2 个家庭。

1. 用哈希表把行号映射到一个 10 位掩码，第 `i` 位表示第 `i+1` 号座位被预定；
2. 先给答案加上 `2 * (n - 被预定过的行数)`；
3. 对每个被预定过的行，看三个 4 连座区块是否被占：
   - 左（2-5 号，掩码 `0x01E`）、中（4-7 号，`0x078`）、右（6-9 号，`0x1E0`）；
   - 左、右都空 → 2 个家庭；否则只要任意一个区块空 → 1 个；全被占 → 0 个。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m + 表大小)
- 空间：O(表大小)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
