if id student1 &>/dev/null; then
    echo "User already exists"
else
    useradd -m student1
    echo "User created"
fi

deluser student1 sudo

echo "sudo access removed" 


