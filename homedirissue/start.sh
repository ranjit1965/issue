if id student1 &>/dev/null; then
    echo "User already exists"
else
    useradd -m student1
    echo "User created"
fi

chmod 500 /home/student1

echo "Home directory permissions changed" :

