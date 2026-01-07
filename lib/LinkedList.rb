require_relative 'Node'

class LinkedList
  attr_reader :head_node, :tail_node, :size

  def initialize
    @head_node = nil
    @tail_node = nil
    @size = 0
  end

  def head
    return nil if size.zero?

    @head_node.value
  end

  def tail
    return nil if size.zero?

    @tail_node.value
  end

  def append(value)
    node = Node.new(value)
    @tail_node.next_node = node unless tail_node.nil?
    @tail_node = node
    @head_node = node if size.zero?
    @size += 1
  end

  def prepend(value)
    node = Node.new(value)
    node.next_node = head_node unless head_node.nil?
    @head_node = node
    @tail_node = node if size.zero?
    @size += 1
  end

  def at(index)
    return nil if index + 1 > size

    node = head_node
    (0..index).each do
      node = node.next_node
      return nil if node.nil?
    end
    node.value
  end

  def pop
    return nil if size.zero?

    node = head_node
    @head_node = node.next_node
    @size -= 1
    node.value
  end

  def contains?(value)
    return false if size.zero?

    node = head_node
    (0...size).each do
      return true if node.value == value
      return false if node.next_node.nil?

      node = node.next_node
    end
    node.value == value
  end

  def index(value)
    return nil if size.zero?

    node = head_node
    (0...size).each do |index|
      return index if node.value == value

      node = node.next_node
    end
    node.value == value ? size - 1 : nil
  end

  def to_s
    return 'nil' if size.zero?

    list = ''
    node = @head_node
    (0...size).each do
      list += "( #{node.value} ) -> "
      node = node.next_node
    end
    list + 'nil'
  end

  def insert_at(index, *values)
    raise 'IndexError' if index.negative? || index > size

    node = head_node
    (index - 1).times { node = node.next_node }

    values.each do |value|
      new_node = Node.new(value)
      new_node.next_node = node.next_node
      node.next_node = new_node
      node = new_node
      @size += 1
    end
  end

  def remove_at(index)
    raise 'IndexError' if index.negative? || index >= size

    if size == 1
      @head_node = nil
      @tail_node = nil
      @size -= 1
      return
    end
    if index.zero?
      @head_node = @head_node.next_node
      @size -= 1
      return
    end

    node = head_node
    (index - 1).times { node = node.next_node }
    node.next_node = node.next_node.next_node
    @size -= 1
    @tail_node = node if node.next_node.nil?
  end
end
