01.	SYMMETRIC KEY CRYPTOGRAPHY USING ADDITIVE CIPHER ALGORITHM

02.	def encrypt_text(plaintext,n):
03.	    ans = ""
04.	    # iterate over the given text
05.	    for i in range(len(plaintext)):
06.	        ch = plaintext[i]
07.	        
08.	        # check if space is there then simply add space
09.	        if ch==" ":
10.	            ans+=" "
11.	        # check if a character is uppercase then encrypt it accordingly 
12.	        elif (ch.isupper()):
13.	            ans += chr((ord(ch) + n-65) % 26 + 65)
14.	        # check if a character is lowercase then encrypt it accordingly
15.	        
16.	        else:
17.	            ans += chr((ord(ch) + n-97) % 26 + 97)
18.	    
19.	    return ans
20.	
21.	plaintext = "HELLO EVERYONE"
22.	n = 1
23.	print("Plain Text is : " + plaintext)
24.	print("Shift pattern is : " + str(n))
25.	print("Cipher Text is : " + encrypt_text(plaintext,n))

output : 

Plain Text is : HELLO EVERYONE
Shift pattern is : 1
Cipher Text is : IFMMP FWFSZPOF
















02. SYMMETRIC KEY CRYPTOGRAPHY USING RSA ALGORITHM 


import math
 
 
def gcd(a, h):
    temp = 0
    while(1):
        temp = a % h
        if (temp == 0):
            return h
        a = h
        h = temp
 
 
p = 3
q = 7
n = p*q
e = 2
phi = (p-1)*(q-1)
 
while (e < phi):
 
    # e must be co-prime to phi and
    # smaller than phi.
    if(gcd(e, phi) == 1):
        break
    else:
        e = e+1
 
# Private key (d stands for decrypt)
# choosing d such that it satisfies
# d*e = 1 + k * totient
 
k = 2
d = (1 + (k*phi))/e
 
# Message to be encrypted
msg = 12.0
 
print("Message data = ", msg)
 
# Encryption c = (msg ^ e) % n
c = pow(msg, e)
c = math.fmod(c, n)
print("Encrypted data = ", c)
 
# Decryption m = (c ^ d) % n
m = pow(c, d)
m = math.fmod(m, n)
print("Original Message Sent = ", m)

output : Message data =  12.0
Encrypted data =  3.0
Original Message Sent =  12.0






















03. DEVELOP A LEDGER 
import hashlib
import datetime

class Block:
    def __init__(self, index, timestamp, data, previous_hash):
        self.index = index
        self.timestamp = timestamp
        self.data = data
        self.previous_hash = previous_hash
        self.hash = self.calculate_hash()

    def calculate_hash(self):
        data = str(self.index) + str(self.timestamp) + str(self.data) + str(self.previous_hash)
        return hashlib.sha256(data.encode()).hexdigest()

class Blockchain:
    def __init__(self):
        self.chain = [self.create_genesis_block()]

    def create_genesis_block(self):
        return Block(0, datetime.datetime.now(), "Genesis Block", "0")

    def get_latest_block(self):
        return self.chain[-1]

    def add_block(self, new_block):
        new_block.previous_hash = self.get_latest_block().hash
        new_block.hash = new_block.calculate_hash()
        self.chain.append(new_block)

    def is_chain_valid(self):
        for i in range(1, len(self.chain)):
            current_block = self.chain[i]
            previous_block = self.chain[i - 1]

            if current_block.hash != current_block.calculate_hash():
                return False

            if current_block.previous_hash != previous_block.hash:
                return False

        return True

# Create a blockchain instance
ledger = Blockchain()

# Add blocks to the ledger
ledger.add_block(Block(1, datetime.datetime.now(), "Transaction 1", ""))
ledger.add_block(Block(2, datetime.datetime.now(), "Transaction 2", ""))
ledger.add_block(Block(3, datetime.datetime.now(), "Transaction 3", ""))

# Print the ledger
for block in ledger.chain:
    print(f"Block {block.index}")
    print(f"Timestamp: {block.timestamp}")
    print(f"Data: {block.data}")
    print(f"Hash: {block.hash}")
    print(f"Previous Hash: {block.previous_hash}")
    print()


output : Block 0
Timestamp: 2023-05-19 21:24:48.458998
Data: Genesis Block
Hash: c634af934417bdce37438c653dd85a43acb4881b62446542d709b23925e042fe
Previous Hash: 0

Block 1
Timestamp: 2023-05-19 21:24:48.458998
Data: Transaction 1
Hash: afc82d81ae941751f3ae26d613cf88eacdef3d29196a851e43af420f2f5765fb
Previous Hash: c634af934417bdce37438c653dd85a43acb4881b62446542d709b23925e042fe

Block 2
Timestamp: 2023-05-19 21:24:48.458998
Data: Transaction 2
Hash: d83f175d215d9eecc61b038b1b91d81a04e5cfbca562acb6a8988396c6f9efb7
Previous Hash: afc82d81ae941751f3ae26d613cf88eacdef3d29196a851e43af420f2f5765fb

Block 3
Timestamp: 2023-05-19 21:24:48.458998
Data: Transaction 3
Hash: 4e5b1add284e921c8905ea0541599c64f17951b8c4d450933240bf5a1695d02f
Previous Hash: d83f175d215d9eecc61b038b1b91d81a04e5cfbca562acb6a8988396c6f9efb7

PS C:\Users\Bi Bi Sufiya\OneDrive\Desktop\JUST M.Sc THINGS!\BLOCK CHAIN LAB>



























04. PROGRAM TO DEVELOP A HASH VALUE FOR A BLOCK 

import hashlib
block_data = "Block Data"
previous_block_hash = "00000000000000000000000000000"
block_header = block_data + previous_block_hash
sha256_hash = hashlib.sha256()
block_header_bytes = block_header.encode()
sha256_hash.update(block_header_bytes)
hash_value = sha256_hash.hexdigest()
print("hash value: ", hash_value)

output : hash value:  906d0c13137bbe39e5e68cb3a63a0c65111cee6d5264a6bcea9ed93c9b725dfa




















05. PROGRAM TO DEVELOP MERKLE TREE HASH FOR A BLOCK 
import hashlib

def merkle_hash_tree(transactions):
    if len(transactions) == 1:
        return transactions[0]
    if len(transactions) % 2 == 1:
        transactions.append(transactions[-1])
    hashes = []
    for i in range(0, len(transactions), 2):
        data = f'{transactions[i]}{transactions[i+1]}'.encode()
        hash = hashlib.sha256(data).hexdigest()
        hashes.append(hash)
    return merkle_hash_tree(hashes)

transactions = ['Transaction 1', 'Transaction 2', 'Transaction 3', 'Transaction 4']
root_hash = merkle_hash_tree(transactions)
print(root_hash)

output : 0bc1c5cf4cc8f4915cdf888eca02682416c6be663d7706b9fb0933038ab9981a







import hashlib

def sha256(data):
    return hashlib.sha256(data.encode()).hexdigest()

# Transactions
a = sha256("Transaction 1")
b = sha256("Transaction 2")
c = sha256("Transaction 3")
d = sha256("Transaction 4")

# First level
h1 = sha256(a + b)
h2 = sha256(c + d)

# Merkle Root
root = sha256(h1 + h2)

print("Merkle Root:", root)










06. WRITE A PYTHON PROGRAM TO DEVELOP A NODE/BLOCK IN BLOCK CHAIN.
import hashlib
import datetime

class Block:
    def __init__(self, index, previous_hash, timestamp, sender, receiver, data, hash):
        self.index = index
        self.previous_hash = previous_hash
        self.timestamp = timestamp
        self.sender = sender
        self.receiver = receiver
        self.data = data
        self.hash = hash

def calculate_hash(index, previous_hash, timestamp, sender, receiver, data):
    value = str(index) + str(previous_hash) + str(timestamp) + str(sender) + str(receiver) + str(data)
    return hashlib.sha256(value.encode()).hexdigest()

def create_genesis_block():
    # Manually create the first block in the chain
    return Block(0, "0", datetime.datetime.now(), "Genesis", "Genesis", "Genesis Block", "genesis_hash")

def create_new_block(previous_block, sender, receiver, data):
    index = previous_block.index + 1
    timestamp = datetime.datetime.now()
    hash = calculate_hash(index, previous_block.hash, timestamp, sender, receiver, data)
    return Block(index, previous_block.hash, timestamp, sender, receiver, data, hash)

# Usage example
blockchain = [create_genesis_block()]
previous_block = blockchain[0]

# Add new blocks to the chain
num_blocks_to_add = 5

for i in range(num_blocks_to_add):
    sender = f"Sender {i+1}"
    receiver = f"Receiver {i+1}"
    data = f"Transaction #{i+1}"
    new_block = create_new_block(previous_block, sender, receiver, data)
    blockchain.append(new_block)
    previous_block = new_block

# Print the blockchain
for block in blockchain:
    print(f"Block #{block.index}")
    print(f"Timestamp: {block.timestamp}")
    print(f"Sender: {block.sender}")
    print(f"Receiver: {block.receiver}")
    print(f"Data: {block.data}")
    print(f"Previous Hash: {block.previous_hash}")
    print(f"Hash: {block.hash}")
    print("-----------------------------")

output : 
Data: Transaction #4
Previous Hash: a2a830cfb3a97a6b15f6c22d7b85edacfb60d3a0214b2c92615da627a36c0c25
Hash: 09a7f311b281d84d3aebe0e049e317efbb2892df350e83c9b12aa83f84df7911
-----------------------------
Block #5
Timestamp: 2023-05-19 20:23:39.275319
Sender: Sender 5
Receiver: Receiver 5
Data: Transaction #5
Previous Hash: 09a7f311b281d84d3aebe0e049e317efbb2892df350e83c9b12aa83f84df7911
Hash: b536bdff0363056eec55b03aa9a953427a0d56d8837fdfb69f6e1a45d380d5f5 











07. PROGRAM FOR ADDITION OF NEW NODE IN BLOCKCHAIN 


import hashlib
import datetime

class Block:
    def __init__(self, index, timestamp, data, previous_hash):
        self.index = index
        self.timestamp = timestamp
        self.data = data
        self.previous_hash = previous_hash
        self.hash = self.calculate_hash()

    def calculate_hash(self):
        data = str(self.index) + str(self.timestamp) + str(self.data) + str(self.previous_hash)
        return hashlib.sha256(data.encode()).hexdigest()

class Blockchain:
    def __init__(self):
        self.chain = [self.create_genesis_block()]
        self.nodes = set()

    def create_genesis_block(self):
        return Block(0, datetime.datetime.now(), "Genesis Block", "0")

    def get_latest_block(self):
        return self.chain[-1]

    def add_block(self, new_block):
        new_block.previous_hash = self.get_latest_block().hash
        new_block.hash = new_block.calculate_hash()
        self.chain.append(new_block)

    def is_chain_valid(self):
        for i in range(1, len(self.chain)):
            current_block = self.chain[i]
            previous_block = self.chain[i - 1]

            if current_block.hash != current_block.calculate_hash():
                return False

            if current_block.previous_hash != previous_block.hash:
                return False

        return True

    def add_node(self, node):
        self.nodes.add(node)

    def print_blockchain(self):
        for block in self.chain:
            print(f"Block {block.index}")
            print(f"Timestamp: {block.timestamp}")
            print(f"Data: {block.data}")
            print(f"Hash: {block.hash}")
            print(f"Previous Hash: {block.previous_hash}")
            print()

# Create a blockchain instance
ledger = Blockchain()

# Add blocks to the ledger
ledger.add_block(Block(1, datetime.datetime.now(), "Transaction 1", ""))
ledger.add_block(Block(2, datetime.datetime.now(), "Transaction 2", ""))
ledger.add_block(Block(3, datetime.datetime.now(), "Transaction 3", ""))

# Add a new node
ledger.add_node("Node A")

# Print the ledger
ledger.print_blockchain()


output : 
Block 0
Timestamp: 2023-05-19 21:35:03.509557
Data: Genesis Block
Hash: 710af805ab4e3da33474ebb8e97a1b2d9f3987fc7e4fee65ea2470b0bb2adb3d
Previous Hash: 0

Block 1
Timestamp: 2023-05-19 21:35:03.509557
Data: Transaction 1
Hash: 3ce3b312c65ada4fd45d56735a56d70a3dddcc10eda35c161b8c775c05440791
Previous Hash: 710af805ab4e3da33474ebb8e97a1b2d9f3987fc7e4fee65ea2470b0bb2adb3d

Block 2
Timestamp: 2023-05-19 21:35:03.509557
Data: Transaction 2
Hash: dd5aa5e0dfc7fc01f551158319f70da13c3784b6bf6f3b9658c30d7d0d6c7210
Previous Hash: 3ce3b312c65ada4fd45d56735a56d70a3dddcc10eda35c161b8c775c05440791

Block 3
Timestamp: 2023-05-19 21:35:03.509557
Data: Transaction 3
Hash: a397ee9b3aec6fa7fd042a9836783b4e72160a13dab899b48c57c087f9da209c
Previous Hash: dd5aa5e0dfc7fc01f551158319f70da13c3784b6bf6f3b9658c30d7d0d6c7210

















08. PROGRAM TO DEVELOP PROOF OF STAKE 

import random 
NUM_VALIDATORS = 10 
stakes = [10000 for _ in range(NUM_VALIDATORS)]
random_number = random.randint(1, sum(stakes))
winning_validator = 0
for i in range(NUM_VALIDATORS):
    if stakes[i] >= random_number:
        winning_validator = i 
        break
print("THE WINNING VALIDATOR IS {}".format
     (winning_validator + 1))

Output : THE WINNING VALIDATOR IS 1


















09. TO DEVELOP ROUND ROBIN CONSENSUS MODEL IN BLOCKCHAIN

import hashlib
import datetime

class Block:
    def __init__(self, index, timestamp, data, previous_hash):
        self.index = index
        self.timestamp = timestamp
        self.data = data
        self.previous_hash = previous_hash
        self.hash = self.calculate_hash()

    def calculate_hash(self):
        data = str(self.index) + str(self.timestamp) + str(self.data) + str(self.previous_hash)
        return hashlib.sha256(data.encode()).hexdigest()

class Blockchain:
    def __init__(self):
        self.chain = [self.create_genesis_block()]
        self.current_transactions = []

    def create_genesis_block(self):
        return Block(0, datetime.datetime.now(), "Genesis Block", "0")

    def get_latest_block(self):
        return self.chain[-1]

    def add_transaction(self, sender, receiver, amount):
        self.current_transactions.append({
            'sender': sender,
            'receiver': receiver,
            'amount': amount
        })

    def mine_block(self, miner):
        previous_hash = self.get_latest_block().hash
        new_block = Block(len(self.chain), datetime.datetime.now(), self.current_transactions, previous_hash)
        self.chain.append(new_block)
        self.current_transactions = []

        print(f"Block mined by {miner}:")
        print(f"Block Hash: {new_block.hash}")
        print(f"Transactions: {new_block.data}")
        print()

# Create a blockchain instance
ledger = Blockchain()

# Add transactions
ledger.add_transaction("Alice", "Bob", 1.5)
ledger.add_transaction("Bob", "Charlie", 2.3)

# Mine a block
ledger.mine_block("Miner A")

# Add more transactions
ledger.add_transaction("Charlie", "Alice", 0.7)
ledger.add_transaction("Bob", "Dave", 1.2)

# Mine another block
ledger.mine_block("Miner B")


output : Block mined by Miner A:
Block Hash: b9883ea130ac083abde6357d9f5a526090dd61df3b45c7a1f43b7afeafe0abfd
Transactions: [{'sender': 'Alice', 'receiver': 'Bob', 'amount': 1.5}, {'sender': 'Bob', 'receiver': 'Charlie', 'amount': 2.3}]

Block mined by Miner B:
Block Hash: ac586704cd5a78e02209070363c5e67f3eb0626c850d04ed3b3774d53e59e4a0
Transactions: [{'sender': 'Charlie', 'receiver': 'Alice', 'amount': 0.7}, {'sender': 'Bob', 'receiver': 'Dave', 'amount': 1.2}]

PS C:\Users\Bi Bi Sufiya\OneDrive\Desktop\JUST M.Sc THINGS!\BLOCK CHAIN LAB>








10. PROGRAM TO DEVELOP DELEGATE PROOF OF STAKE 
class DelegatePoS:
    def __init__(self, delegates):
        self.delegates = delegates
        self.votes = {delegate: 0 for delegate in delegates}

    def vote(self, delegate, votes):
        """
        Casts 'votes' number of votes for the specified delegate
        """
        self.votes[delegate] += votes

    def get_top_delegates(self, num_delegates):
        """
        Returns the top 'num_delegates' delegates based on the number of votes they have received
        """
        sorted_delegates = sorted(self.votes.items(), key=lambda x: x[1], reverse=True)
        top_delegates = [delegate[0] for delegate in sorted_delegates[:num_delegates]]
        return top_delegates

# Create a list of delegates
delegates = ['Alice', 'Bob', 'Charlie', 'David']

# Create a DelegatePoS instance with the list of delegates
dpos = DelegatePoS(delegates)

# Cast some votes for the delegates
dpos.vote('Alice', 10)
dpos.vote('Bob', 15)
dpos.vote('Charlie', 5)
dpos.vote('David', 20)

# Get the top 2 delegates
top_delegates = dpos.get_top_delegates(2)
print(f"Top delegates: {top_delegates}")

output : Top delegates: ['David', 'Bob']




11. PROGRAM TO DEVELOP REWARD OR INCENTIVES FOR MINERS 

import hashlib

def proof_of_work(block, difficulty):
    target = '0' * difficulty
    for nonce in range(100000000):
        data = f'{block}{nonce}'.encode()
        hash = hashlib.sha256(data).hexdigest()
        if hash[:difficulty] == target:
            reward = 10 # reward in cryptocurrency
            return nonce, reward
    return None, None

block = 'Hello World'
difficulty = 4

nonce, reward = proof_of_work(block, difficulty)
if nonce is not None:
    print(f'Nonce: {nonce}, Reward: {reward}')
else:
    print('No solution found')

output : Nonce: 107105, Reward: 10


