FROM alpine:latest

# Instalar OpenSSH server
RUN apk update && apk add --no-cache openssh \
    && ssh-keygen -A

# Definir senha para root (ou melhor: usuário específico) — apenas para teste
RUN echo "root:senha123" | chpasswd

# Expor porta SSH
EXPOSE 22

# Comando para manter sshd em primeiro plano
CMD ["/usr/sbin/sshd","-D","-p","22"]
