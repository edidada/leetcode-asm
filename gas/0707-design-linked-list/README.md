# 707. Design Linked List

结构体 `{ int *buf; int cap; int size; }`：用可扩容的 int 数组模拟链表。

- `Get`：越界返回 -1；
- `AddAtHead`/`AddAtIndex`：必要时 `realloc` 翻倍扩容，再整体右移腾位；`AddAtIndex` 在 index > size 时忽略、index < 0 按 0 处理；
- `AddAtTail`：尾部追加；
- `DeleteAtIndex`：左移覆盖并 size--。

复杂度：单个操作 O(n)。
