# 2248. Intersection of Multiple Arrays

[LeetCode](https://leetcode.com/problems/intersection-of-multiple-arrays/)

## 思路

由于每个数组内部元素互不相同，可以用计数数组统计 1..1000 中每个值出现在多少个数组里。出现次数等于 `numsSize` 的值就属于所有数组的交集，按 1..1000 的顺序扫描即可得到升序结果。

## 复杂度

- 时间：O(元素总数 + 1000)
- 空间：O(1000)（静态计数与结果缓冲区）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
