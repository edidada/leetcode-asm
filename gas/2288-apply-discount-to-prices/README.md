# 2288. Apply Discount to Prices（GAS 版）

[LeetCode](https://leetcode.com/problems/apply-discount-to-prices/)

## 思路

按空格切分句子，逐个判断单词是否为价格：必须以 `$` 开头，且 `$` 后面全是数字。

对于价格，先解析出整数金额 `value`。折后金额为：

```text
value * (100 - discount) / 100
```

因为 `value` 和 `discount` 都是整数，可以把它换算成美分：

```text
cents = value * (100 - discount)
```

然后输出 `美元部分.美分两位`，例如 `$0.50`、`$75.00`。非价格单词原样复制。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 64 位除法用 divq，被除数由 rdx:rax 给出。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

