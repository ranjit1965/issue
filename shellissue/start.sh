if id student1 &>/dev/null; then
    echo "User already exists"
else
    useradd -m student1
    echo "User created"
fi

usermod -s /sbin/nologin student1

echo "Login shell changed"

