# On utilise une image de base Linux avec les pilotes Nvidia CUDA installés
FROM nvidia/cuda:12.4.1-runtime-ubuntu22.04

# Installation des outils nécessaires (wget pour télécharger le mineur)
RUN apt-get update && apt-get install -y wget && rm -rf /var/lib/apt/lists/*

# Création du dossier de travail
WORKDIR /miner

# Téléchargement de SRBMiner-Multi (version v3.3.4+ compatible Pearl)
RUN wget https://github.com/doctoros/SRBMiner-Multi/releases/download/3.3.4/SRBMiner-Multi-3-3-4-Linux.tar.xz \
    && tar -xf SRBMiner-Multi-3-3-4-Linux.tar.xz --strip-components=1 \
    && rm SRBMiner-Multi-3-3-4-Linux.tar.xz

# La commande magique fournie par Luckypool qui se lancera sur Salad
ENTRYPOINT ["./SRBMiner-MULTI", "--algorithm", "pearlhash", "--pool", "pearl-eu2.luckypool.io:3360", "--wallet", "prl1prddj7femeaz5nt7dww8wa042e0gvc8r4d28nnypxhtzxknu24xsqv56n0n", "--worker", "salad-rig"]
