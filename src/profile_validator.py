
# TypeScript to Python translation:
# - UserProfile type becomes a Python dictionary.
# - id is an integer and username is a string.
# - settings is an optional nested dictionary.
# - notifications is an optional boolean inside settings.
# - isNotified(user) becomes is_notified(user).
# - Python dictionary get() safely handles missing keys.
# - If settings or notifications is missing, return False.


# Test user 1: Notifications are enabled.
steven = {
    "id": 1,
    "username": "steven",
    "settings": {
        "notifications": True
    }
}

# Test user 2: No settings provided.
mary = {
    "id": 2,
    "username": "mary"
}

# Test user 3: Settings exist, but notifications are missing.
john = {
    "id": 3,
    "username": "john",
    "settings": {}
}


# Return the notification setting, or False if missing.
def is_notified(user):
    settings = user.get("settings", {})
    return settings.get("notifications", False)


# Test the function with all three users.
print("Steven:", is_notified(steven))
print("Mary:", is_notified(mary))
print("John:", is_notified(john))
