#!/bin/bash
sudo flatpak install app/io.github.pejuko.follamac/x86_64/stable -y
mkdir temp
cd temp
sudo cat <<EOF >> chat
#!/bin/bash
ollama run qwen2.5:1.5b
EOF
cd temp
sudo cp chat /usr/local/bin -r
sudo chmod +x /usr/local/bin/chat
sudo rm temp -rf
cd ~
echo "Obrigado por instalar :) // Thanks for install :)"
./chat

