CELL = 'encoder'
# order chosen so that connected cells sit close together
ROW = [('xk1', 'inv',   {'in': 'd1', 'out': 'k1'}),
       ('x6',  'nand2', {'b': 'k1', 'a': 'd0', 'out': 'e1'}),
       ('xk3', 'inv',   {'in': 'd3', 'out': 'k3'}),
       ('x7',  'nand2', {'b': 'k3', 'a': 'd2', 'out': 'e3'}),
       ('x3',  'nand2', {'b': 'k3', 'a': 'd1', 'out': 'n1'}),
       ('x11', 'nand2', {'b': 'e3', 'a': 'e1', 'out': 'o13'}),
       ('x13', 'inv',   {'in': 'o13', 'out': 'o13b'}),
       ('xk5', 'inv',   {'in': 'd5', 'out': 'k5'}),
       ('x4',  'nand2', {'b': 'k5', 'a': 'n1', 'out': 'y1'}),
       ('x9',  'nand2', {'b': 'k5', 'a': 'd4', 'out': 'e5'}),
       ('xk6', 'inv',   {'in': 'd6', 'out': 'k6'}),
       ('x12', 'nand2', {'b': 'k6', 'a': 'e5', 'out': 'o57'}),
       ('x14', 'inv',   {'in': 'o57', 'out': 'o57b'}),
       ('x15', 'nand2', {'b': 'o57b', 'a': 'o13b', 'out': 'y0'}),
       ('x16', 'buffer',{'in': 'd3', 'out': 'y2'})]
PORTS = ['d0', 'd1', 'd2', 'd3', 'd4', 'd5', 'd6', 'y0', 'y1', 'y2']
