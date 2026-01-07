require_relative 'lib/LinkedList'
list = LinkedList.new

list.append('dog')
list.append('cat')
list.append('parrot')
list.append('hamster')
list.append('snake')
list.append('turtle')
puts list
list.remove_at(2)
puts list
list.remove_at(list.index('snake'))
puts list
