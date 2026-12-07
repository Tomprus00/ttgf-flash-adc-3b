CELL = 'sr_latch'
# nand2 pins: b, a, out   (netlist order vdd b a out vss)
ROW = [('x1', 'nand2',  {'b': 'qb', 'a': 's',    'out': 'qint'}),
       ('x2', 'nand2',  {'b': 'r',  'a': 'qint', 'out': 'qb'}),
       ('x3', 'buffer', {'in': 'qint', 'out': 'q'})]
PORTS = ['s', 'r', 'q', 'qb']
