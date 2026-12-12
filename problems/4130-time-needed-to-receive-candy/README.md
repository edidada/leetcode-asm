# 4130. Time Needed to Receive Candy

[LeetCode](https://leetcode.com/problems/time-needed-to-receive-candy/)

## 思路

每 5 分钟一袋 12 颗：先按 4 颗给成人、8 颗给儿童，某队列人数不足就把余糖全给另一个队列。Bob 排在儿童队列末尾，儿童队列被清空时他必然已经拿到糖，因此按轮模拟到儿童队列为空即可，答案 = 5 * 轮数。

## 复杂度

- 时间：O((numAdults + numChildren) / 12)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
