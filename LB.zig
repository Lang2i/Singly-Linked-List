// 引入Zig标准库
// Import Zig standard library
const std = @import("std");
// 简化打印函数
// Simplify print function
const print = std.debug.print;

// 定义链表节点结构体
// Define linked list node structure
const Node = struct {
    // 节点存储的数据
    // Data stored in the node
    data: i32,
    // 指向下一个节点的指针，默认为空
    // Pointer to the next node, default is null
    next: ?*Node = null,
};

// 定义链表结构体
// Define linked list structure
const LinkedList = struct {
    // 链表头节点
    // Head node of the linked list
    head: ?*Node = null,
    // 内存分配器
    // Memory allocator
    allocator: std.mem.Allocator,

    // 初始化链表
    // Initialize the linked list
    fn init(allocator: std.mem.Allocator) LinkedList {
        return .{ .allocator = allocator };
    }

    // 创建一个新节点
    // Create a new node
    fn createNode(self: LinkedList, value: i32) !*Node {
        // 分配节点内存
        // Allocate memory for the node
        const new_node = try self.allocator.create(Node);
        new_node.* = .{ .data = value };
        return new_node;
    }

    // 在链表尾部添加节点
    // Add a node at the tail of the list
    fn addAtTail(self: *LinkedList, value: i32) !void {
        const new_node = try self.createNode(value);

        // 如果链表为空，新节点作为头节点
        // If list is empty, new node becomes head
        if (self.head == null) {
            self.head = new_node;
            return;
        }

        // 遍历到链表最后一个节点
        // Traverse to the last node
        var temp = self.head;
        while (temp.?.next != null) {
            temp = temp.?.next;
        }
        // 最后节点指向新节点
        // Last node points to new node
        temp.?.next = new_node;
    }

    // 在链表头部添加节点
    // Add a node at the head of the list
    fn addAtHead(self: *LinkedList, value: i32) !void {
        const new_node = try self.createNode(value);
        new_node.next = self.head;
        self.head = new_node;
    }

    // 根据值删除节点（删除第一个匹配值）
    // Delete node by value (delete first match)
    fn deleteByValue(self: *LinkedList, value: i32) void {
        if (self.head == null) return;

        var temp = self.head;
        var prev: ?*Node = null;

        // 要删除的是头节点
        // The node to delete is head
        if (temp.?.data == value) {
            self.head = temp.?.next;
            self.allocator.destroy(temp.?);
            return;
        }

        // 查找目标节点
        // Find target node
        while (temp != null and temp.?.data != value) {
            prev = temp;
            temp = temp.?.next;
        }

        if (temp == null) return;

        // 移除节点
        // Remove the node
        prev.?.next = temp.?.next;
        self.allocator.destroy(temp.?);
    }

    // 查找节点是否存在
    // Search if node exists
    fn search(self: LinkedList, value: i32) bool {
        var temp = self.head;
        while (temp != null) {
            if (temp.?.data == value) {
                return true;
            }
            temp = temp.?.next;
        }
        return false;
    }

    // 打印整个链表
    // Print the entire linked list
    fn printList(self: LinkedList) void {
        var temp = self.head;
        print("链表内容：Current List: ", .{});
        while (temp != null) {
            print("{} -> ", .{temp.?.data});
            temp = temp.?.next;
        }
        print("NULL\n", .{});
    }

    // 释放链表所有内存
    // Free all memory of the linked list
    fn freeList(self: *LinkedList) void {
        var temp = self.head;
        while (temp != null) {
            const next_node = temp.?.next;
            self.allocator.destroy(temp.?);
            temp = next_node;
        }
        self.head = null;
        print("链表内存已全部释放！Memory freed!\n", .{});
    }
};

// 主函数：程序入口
// Main function: program entry
pub fn main() !void {
    // 定义内存分配器
    // Define memory allocator
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    const allocator = gpa.allocator();

    // 创建链表实例
    // Create linked list instance
    var list = LinkedList.init(allocator);

    // 添加节点
    // Add nodes
    try list.addAtTail(10);
    try list.addAtTail(20);
    try list.addAtHead(5);
    try list.addAtTail(30);

    // 打印链表
    // Print list
    list.printList();

    // 删除节点
    // Delete node
    list.deleteByValue(20);
    print("删除20后：After deleting 20: ", .{});
    list.printList();

    // 查找节点
    // Search node
    const num: i32 = 10;
    if (list.search(num)) {
        print("找到节点：Found node: {}\n", .{num});
    } else {
        print("未找到节点：Node not found: {}\n", .{num});
    }

    // 释放内存
    // Free memory
    list.freeList();
}
