import random

N = 10000         # number of users (try 1000, 10000, 100000)
random.seed(1)    # same data on every run

first_names = ["Ana", "Maria", "Elena", "Ioana", "Andreea", "Diana", "Irina",
               "Andrei", "Mihai", "Ion", "George", "Stefan", "Vlad", "Radu"]
last_names = ["Popescu", "Ionescu", "Popa", "Radu", "Stan", "Stoica",
              "Matei", "Rusu", "Marin", "Florea", "Dinu", "Tudor"]
cities = ["Bucuresti", "Cluj", "Iasi", "Timisoara", "Constanta",
          "Brasov", "Craiova", "Galati", "Oradea", "Sibiu"]


# ---- 1. Users ----
file = open(f"users_{N}.csv", "w")
file.write("id,name,city,age\n")

for user_id in range(1, N + 1):
    name = random.choice(first_names) + " " + random.choice(last_names)
    city = random.choice(cities)
    age = random.randint(18, 65)
    file.write(f"{user_id},{name},{city},{age}\n")

file.close()


# ---- 2. Friendships ----
# New users prefer people who already have many friends ("influencers").
# "popular" contains each user once per friend, so popular users are picked more often.

friendships = set()   # no duplicates
popular = []

friendships.add((1, 2))
popular.append(1)
popular.append(2)

for user_id in range(3, N + 1):
    for k in range(5):                        # each new user tries to make 5 friends
        friend_id = random.choice(popular)
        if (friend_id, user_id) not in friendships:
            friendships.add((friend_id, user_id))
            popular.append(friend_id)
            popular.append(user_id)

file = open(f"friendships_{N}.csv", "w")
file.write("user_id,friend_id,since,messages,distance\n")

for (user_id, friend_id) in friendships:
    since = random.randint(2010, 2026)
    messages = random.randint(1, 100)
    distance = 101 - messages                 # more messages = closer friends (used by Dijkstra)
    file.write(f"{user_id},{friend_id},{since},{messages},{distance}\n")

file.close()

print("Done!", N, "users and", len(friendships), "friendships")