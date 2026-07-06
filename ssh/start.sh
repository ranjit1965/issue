
#!/bin/bash
if id student1 &>/dev/null; then
    echo "User already exists"
else
    useradd -m student1
    echo "User created"
fi




chmod 777 /home/student1/.ssh
chmod 666 /home/student1/.ssh/authorized_keys
echo "Issue created: SSH key auth broken"

