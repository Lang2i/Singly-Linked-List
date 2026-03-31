import std;

// 链表节点结构体
// Linked list node structure
struct Node{
    int data;        // 节点数据
                    // Node data
    Node* next;     // 指向下一个节点
                    // Pointer to next node
}

Node* head = null;  // 链表头节点
                    // Head node of linked list

// 创建新节点
// Create new node
fn Node* createNode(int value){
    Node* newNode = std::core::mem::alloc(Node);
    newNode.data = value;
    newNode.next = null;
    return newNode;
}

// 尾部添加节点
// Add node at tail
fn void addAtTail(int value){
    Node* newNode = createNode(value);

    // 空链表直接作为头节点
    // Empty list: new node is head
    if(head == null){
        head = newNode;
        return;
    }

    // 遍历到最后一个节点
    // Traverse to last node
    Node* temp = head;
    while(temp.next != null){
        temp = temp.next;
    }
    temp.next = newNode;
}

// 头部添加节点
// Add node at head
fn void addAtHead(int value){
    Node* newNode = createNode(value);
    newNode.next = head;
    head = newNode;
}

// 根据值删除节点
// Delete node by value
fn void deleteByValue(int value){
    if(head == null) return;

    Node* temp = head;
    Node* prev = null;

    // 删除头节点
    // Delete head node
    if(temp != null && temp.data == value){
        head = temp.next;
        std::core::mem::free(temp);
        return;
    }

    // 查找要删除的节点
    // Find node to delete
    while(temp != null && temp.data != value){
        prev = temp;
        temp = temp.next;
    }

    if(temp == null) return;

    // 移除节点
    // Remove node
    prev.next = temp.next;
    std::core::mem::free(temp);
}

// 查找节点
// Search node
fn int search(int value){
    Node* temp = head;
    while(temp != null){
        if(temp.data == value){
            return 1;
        }
        temp = temp.next;
    }
    return 0;
}

// 打印链表
// Print linked list
fn void printList(){
    Node* temp = head;
    io::print("链表内容：Current List: ");
    while(temp != null){
        io::printf("%d -> ", temp.data);
        temp = temp.next;
    }
    io::printn("NULL");
}

// 释放链表内存
// Free linked list memory
fn void freeList(){
    Node* temp = head;
    while(temp != null){
        Node* nextNode = temp.next;
        std::core::mem::free(temp);
        temp = nextNode;
    }
    head = null;
    io::printn("链表内存已全部释放！Memory freed!");
}

// 主函数
// Main function
fn void main()
{
    // 添加节点
    // Add nodes
    addAtTail(10);
    addAtTail(20);
    addAtHead(5);
    addAtTail(30);

    // 打印链表
    // Print list
    printList();

    // 删除节点
    // Delete node
    deleteByValue(20);
    io::print("删除20后：After deleting 20: ");
    printList();

    // 查找节点
    // Search node
    int num = 10;
    if(search(num)){
        io::printf("找到节点：Found node: %d\n", num);
    }else{
        io::printf("未找到节点：Node not found: %d\n", num);
    }

    // 释放内存
    // Free memory
    freeList();
}